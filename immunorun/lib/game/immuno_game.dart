import 'dart:async' as async;
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../config/balance.dart';
import '../domain/biome.dart';
import '../domain/enemy_archetype.dart';
import '../domain/hero.dart';
import '../domain/lore.dart';
import '../domain/meta_progress.dart';
import '../domain/upgrade.dart';
import '../ui/hud/hud_overlay.dart' 
    show feverProvider, playerHpProvider, waveProvider, atpProvider, tutorialProvider;
import '../ui/unlocks.dart';
import 'components/enemies/enemy.dart';
import 'components/enemies/flu_boss.dart';
import 'components/enemies/mini_boss.dart';
import 'components/enemies/swarmer.dart';
import 'components/enemies/virus.dart';
import 'components/fever_overlay.dart';
import 'components/fx_sprite.dart';
import 'components/microscope_overlay.dart';
import 'components/movement_trail.dart';
import 'components/pickup.dart';
import 'components/player/gate_pointer.dart';
import 'components/player/player.dart';
import 'components/player/player_controller.dart';
import 'components/swim_sprite.dart';
import 'game_observer.dart';
import 'rooms/room_graph.dart';
import 'systems/audio_controller.dart';
import 'systems/fever_controller.dart';
import 'systems/haptics.dart';
import 'systems/lore_encounters.dart';
import 'systems/object_pool.dart';
import 'systems/swarmer_pool.dart';
import 'systems/swim_controller.dart';
import 'systems/tutorial_controller.dart';
import 'systems/upgrade_controller.dart';
import 'systems/wave_controller.dart';
import 'world/arena.dart';
import 'world/background.dart';

class ImmunoGame extends FlameGame
    with HasCollisionDetection, KeyboardEvents {
  ImmunoGame({
    required this.providerContainer,
    this.initialMeta = MetaProgress.empty,
    this.onMetaChanged,
    Random? random,
  })  : meta = initialMeta,
        _rng = random ?? Random();

  final ProviderContainer providerContainer;

  /// Meta-progrese — načtená při startu, aktualizovaná po konci runu.
  final MetaProgress initialMeta;
  MetaProgress meta;

  /// Voláno při každé změně mety (konec runu, nastavení knihy) — uložení.
  final void Function(MetaProgress meta)? onMetaChanged;

  /// Setkání s pojmy → razítka v knize (06-sync S3). Žije celou session.
  late final LoreEncounters encounters =
      LoreEncounters(seen: initialMeta.seenLore);

  /// Text toastu „Nová stránka v knize" (overlay 'bookToast').
  /// Nově potkané pojmy pro toast (text skládá overlay podle jazyka UI).
  List<String> bookToastFresh = const [];
  async.Timer? _bookToastTimer;
  async.Timer? _transitionTimer;

  /// Buňky získané v posledním dohraném runu (pro game-over/run-won UI).
  int lastRunCellsEarned = 0;

  late final Player           _player;
  late final PlayerController _controller;
  late final MovementTrail    _trail;
  late final FeverController  _fever;
  late final BackgroundLayer  _background;
  late final World            _activeWorld;
  late final ArenaComponent   _arena;
  late final WaveController        _waves;
  late final SwarmerPool           _swarmerPool;
  late final FeverOverlayComponent _feverOverlay;
  late final MicroscopeOverlayComponent _microscopeOverlay;
  late final CameraComponent  _cam;
  late final SwimController   _swim;
  late final double           _camBaseZoom;

  PlayerController get playerController => _controller;

  /// Háčky pro vrstvu appky (anonymní statistiky). Hra z nich nic nečte.
  GameObserver? observer;
  GameScreen?   _screen;
  bool          _runActive = false;

  bool   _gameOver      = false;
  bool   _runWon        = false;
  bool   _transitioning = false;
  double _hitStopTimer  = 0;
  int    _wavesCleared  = 0;
  int    _roomsCleared  = 0;
  String _lastDamageSource = 'swarmer'; // poslední zdroj zásahu hráče

  // Room/run state
  late RoomGraph   _roomGraph;
  RoomNode?        _currentNode;
  int              _roomNumber = 0;
  List<RoomNode>   _pendingChoices = [];

  List<RoomNode> get pendingChoices => _pendingChoices;

  // Upgrady (receptory/cytokiny)
  final UpgradeController upgrades = UpgradeController();
  final Random _rng; // semínko dávají jen roboti (tool/sim_bot.dart)
  List<UpgradeDef> _pendingUpgrades = [];
  bool             _upgradePending  = false;

  List<UpgradeDef> get pendingUpgrades => _pendingUpgrades;

  // Pool na ATP pickupy
  final ObjectPool<AtpPickup> _pickupPool =
      ObjectPool<AtpPickup>(factory: AtpPickup.new, initialSize: 16);

  // Audio (SFX)
  final AudioController audio = AudioController();
  final Haptics _haptics = const Haptics();

  /// Návod gest v první místnosti; na klávesnici se neukazuje.
  late final TutorialController _tutorial =
      TutorialController(done: !_usesGestures || meta.tutorialDone);

  @override
  Color backgroundColor() => const Color(0xFF0D1F0D);

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    _activeWorld = World();
    await add(_activeWorld);

    _cam = CameraComponent.withFixedResolution(
      width:  size.x,
      height: size.y,
    );
    _cam.world = _activeWorld;
    await add(_cam);
    _camBaseZoom = _cam.viewfinder.zoom;
    _swim = SwimController();

    _background = BackgroundLayer();
    _arena      = ArenaComponent();
    await _activeWorld.add(_background);
    await _activeWorld.add(_arena);

    _controller = PlayerController();
    _player     = Player(controller: _controller);
    _player.position = Vector2(Balance.arenaWidth / 2, Balance.arenaHeight / 2);
    _trail = MovementTrail(positionGetter: () => _player.position);
    await _activeWorld.add(_controller);
    await _activeWorld.add(_trail);  // pod hráče (dřív v pořadí renderu)
    await _activeWorld.add(_player);

    _cam.follow(_player);
    _fever = FeverController();

    _player.onAbilityUsed = () {
      _fever.onAbility();
      _haptics.nova();
      _tutorial.onNova();
    };
    _player.feverGetter   = () => _fever.snapshot;
    _player.upgrades      = upgrades;
    _player.onFeverRise   = _fever.riseBy;
    _player.onDash        = () {
      audio.play(Sfx.dash);
      _haptics.dash();
      _tutorial.onDash();
    };
    _player.onChargeDash  = _tutorial.onCharge;
    _player.onFlickBack   = _tutorial.onFlickBack;
    await _player.add(GatePointer(
      playerPosition: () => _player.position,
      active:         () => _gateOpen,
      center:         _player.size / 2,
    ));

    _swarmerPool =
        SwarmerPool(onPlayerContact: () => _onEnemyHitPlayerFrom(EnemyType.swarmer));
    _swarmerPool.prewarm(Balance.maxActiveEnemies, _player);

    _waves = WaveController(
      player:          _player,
      world:           _activeWorld,
      onPlayerContact: _onEnemyHitPlayerFrom,
      swarmerPool:     _swarmerPool,
      random:          _rng,
    );
    _waves.onWaveStart   = _onWaveStart;
    _waves.onWaveCleared = _onWaveCleared;
    _waves.onRoomCleared = _onRoomCleared;

    await _activeWorld.add(_waves);
    _activeWorld.children.register<Enemy>();

    // Meta bonusy (paměťové buňky → max HP, vakcinace) na start runu
    _applyMeta();
    _player.reset();

    // Inicializuj první run
    _roomGraph   = RoomGraph.generateRun();
    _currentNode = _roomGraph.start;
    _setupRoom(_currentNode!);

    _microscopeOverlay = MicroscopeOverlayComponent();
    await add(_microscopeOverlay);

    _feverOverlay = FeverOverlayComponent();
    await add(_feverOverlay);

    await _tryLoadFluidShader();
    await _tryLoadFeverShader();
    await _tryLoadMicroscopeShader();
    await audio.preload();
    await images.loadAll(GameIcons.all.map(GameIcons.path).toList());
    await FxImages.load(images);
    for (final id in BiomeId.values) {
      _arena.applyTexture(id, FxImages.of(FxImages.arenaOf(id))!);
    }

    // Boot do hlavního menu — run startuje až startRun()
    overlays.add('mainMenu');
    pauseEngine();
    _notifyScreen();
  }

  // ─── Háčky pro appku (game_observer.dart) ─────────────────────────────────

  /// Obrazovka, jak ji vidí hráč (podle aktivních overlayů).
  GameScreen get screen {
    if (isBookOpen) return GameScreen.book;
    if (overlays.isActive('mainMenu')) return GameScreen.menu;
    if (overlays.isActive('gameOver') || overlays.isActive('runWon')) {
      return GameScreen.result;
    }
    if (overlays.isActive('pause')) return GameScreen.pause;
    if (overlays.isActive('upgradeChoice')) return GameScreen.upgrade;
    if (overlays.isActive('roomChoice')) return GameScreen.roomChoice;
    return GameScreen.play;
  }

  void _notifyScreen() {
    final o = observer;
    if (o == null) return;
    final now = screen;
    if (now == _screen) return;
    _screen = now;
    o.screenChanged(now);
  }

  RunStats _runStats({int cellsEarned = 0, String? killedBy}) => RunStats(
        hero:         _player.hero.id,
        biome:        _waves.biome.id,
        level:        _roomNumber + 1,
        room:         _currentNode?.type ?? RoomType.combat,
        roomsCleared: _roomsCleared,
        upgrades:     upgrades.owned.length,
        cellsEarned:  cellsEarned,
        killedBy:     killedBy,
      );

  void _runStarted(RunFrom from) {
    _runActive = true;
    final o = observer;
    if (o == null) return;
    o.runStarted(
      from,
      vaccinated: _player.vaccinatedVs != null,
      live:       _runStats,
    );
  }

  void _runEnded(RunEnd end, {int cellsEarned = 0, String? killedBy}) {
    if (!_runActive) return;
    _runActive = false;
    final o = observer;
    if (o == null) return;
    o.runEnded(end, _runStats(cellsEarned: cellsEarned, killedBy: killedBy));
  }

  // ─── Menu / pauza ─────────────────────────────────────────────────────────

  /// Postava, za kterou se opravdu hraje: vybraná, a když (už) není
  /// odemčená, makrofág.
  HeroId get activeHero =>
      providerContainer.read(heroUnlocksProvider).contains(meta.hero)
          ? meta.hero
          : HeroId.macrophage;

  /// Biom, ve kterém se opravdu hraje; zamčený nahradí kůže.
  BiomeId get activeBiome =>
      providerContainer.read(biomeUnlocksProvider).contains(meta.biome)
          ? meta.biome
          : BiomeId.epithelium;

  /// Volba biomu v menu; platí od příštího runu.
  void selectBiome(BiomeId id) {
    if (id == meta.biome) return;
    meta = meta.copyWith(biome: id);
    onMetaChanged?.call(meta);
  }

  /// Volba postavy v menu; platí od příštího runu.
  void selectHero(HeroId id) {
    if (id == meta.hero) return;
    meta = meta.copyWith(hero: id);
    onMetaChanged?.call(meta);
  }

  /// Start runu z hlavního menu.
  void startRun() {
    _applyMeta(); // v menu se mohla změnit postava i biom
    _player.reset();
    overlays.remove('mainMenu');
    // Gesta až po inicializaci controlleru (ochrana před LateInitializationError)
    if (_usesGestures) overlays.add('gesture');
    overlays.add('hud');
    resumeEngine();
    _runStarted(RunFrom.menu);
    _notifyScreen();
  }

  void pauseGame() {
    if (_gameOver || _runWon) return;
    if (overlays.isActive('pause') || overlays.isActive('mainMenu')) return;
    if (isBookOpen) return;
    if (_upgradePending || _pendingChoices.isNotEmpty) return; // probíhá volba
    overlays.add('pause');
    pauseEngine();
    _notifyScreen();
  }

  void resumeGame() {
    overlays.remove('pause');
    resumeEngine();
    _notifyScreen();
  }

  /// Restart runu z pauzy.
  void restartRun() {
    _runEnded(RunEnd.restart);
    overlays.remove('pause');
    resetGame();
    _runStarted(RunFrom.pause);
    _notifyScreen();
  }

  /// Nový run z obrazovky konce runu (game over / run won).
  void playAgain() {
    resetGame();
    _runStarted(RunFrom.result);
    _notifyScreen();
  }

  /// Návrat do hlavního menu (z pauzy nebo game over/run won).
  void returnToMenu() {
    _runEnded(RunEnd.menu);
    overlays.remove('pause');
    resetGame();
    overlays.remove('hud');
    overlays.remove('gesture');
    overlays.add('mainMenu');
    pauseEngine();
    _notifyScreen();
  }

  // ─── Ovládání ─────────────────────────────────────────────────────────────

  /// Přehled gest jen tam, kde se hraje prstem.
  bool get hasControlsGuide => _usesGestures;

  /// Nad menu nebo pauzou; hra pod ním už stojí.
  void openControls()  => overlays.add('controls');
  void closeControls() => overlays.remove('controls');

  // ─── Kniha (Lexikon zdraví) ───────────────────────────────────────────────

  /// Kapitola, kterou má kniha otevřít (null = seznam kapitol).
  String? bookChapterRequest;
  String? bookAnchorRequest;
  bool    _bookPausedEngine = false;

  bool get isBookOpen => overlays.isActive('book');

  /// Otevře knihu nad aktuální obrazovkou (menu, pauza, game over). Když hra
  /// běží, pauzne ji a po zavření ji zase pustí (vzor modální volby f217798).
  /// Pod knihou zůstává předchozí overlay, zavření se vrátí na něj.
  void openBook({String? chapterId, String? anchor}) {
    if (isBookOpen) return;
    bookChapterRequest = chapterId;
    bookAnchorRequest  = anchor;
    _bookPausedEngine  = !paused;
    pauseEngine();
    overlays.add('book');
    audio.play(Sfx.bookOpen);
    audio.startAmbient();
    observer?.bookOpened(fromHint: chapterId != null);
    _notifyScreen();
  }

  /// Deep-link na pojem registru (kapitola + kotva).
  void openBookAt(LoreEntry entry) =>
      openBook(chapterId: entry.chapter, anchor: entry.anchor);

  void closeBook() {
    if (!isBookOpen) return;
    overlays.remove('book');
    audio.play(Sfx.bookClose);
    audio.stopAmbient();
    if (_bookPausedEngine) resumeEngine();
    _bookPausedEngine = false;
    _notifyScreen();
  }

  /// Uloží potkané pojmy; při vyčištění místnosti ukáže toast (max 1× za
  /// místnost, mimo boj, nejde na něj kliknout).
  void _flushEncounters({required bool toast}) {
    final fresh = encounters.takeFresh();
    if (fresh.isEmpty) return;
    meta = meta.copyWith(seenLore: encounters.seen);
    onMetaChanged?.call(meta);
    if (!toast) return;
    bookToastFresh = fresh.toList();
    overlays.add('bookToast');
    _bookToastTimer?.cancel();
    _bookToastTimer = async.Timer(
      Duration(milliseconds: (Balance.bookToastSeconds * 1000).round()),
      () => overlays.remove('bookToast'),
    );
  }

  /// Poslední otevřená kapitola (kniha se příště otevře na ní).
  void setLastChapter(String chapterId) {
    if (meta.lastChapter == chapterId) return;
    meta = meta.copyWith(lastChapter: chapterId);
    onMetaChanged?.call(meta);
  }

  /// Dokončený kvíz kapitoly → razítko. Žádný vliv na hru (ADR 0002).
  void markQuizDone(String chapterId) {
    observer?.quizDone();
    if (meta.quizDone.contains(chapterId)) return;
    meta = meta.copyWith(quizDone: {...meta.quizDone, chapterId});
    onMetaChanged?.call(meta);
  }

  /// Velikost písma knihy se ukládá do mety (přežije restart appky).
  void setBookFontStep(int step) {
    observer?.bookFontChanged();
    meta = meta.copyWith(bookFontStep: step);
    onMetaChanged?.call(meta);
  }

  @override
  KeyEventResult onKeyEvent(
    KeyEvent event,
    Set<LogicalKeyboardKey> keysPressed,
  ) {
    if (event is KeyDownEvent &&
        event.logicalKey == LogicalKeyboardKey.escape) {
      if (overlays.isActive('controls')) {
        closeControls();
      } else if (isBookOpen) {
        closeBook();
      } else if (overlays.isActive('pause')) {
        resumeGame();
      } else {
        pauseGame();
      }
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  static bool get _usesGestures => !kIsWeb && !_isDesktop;

  static bool get _isDesktop =>
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.linux;

  // ─── Room management ─────────────────────────────────────────────────────

  void _setupRoom(RoomNode node) {
    encounters.reportRef(node.type);
    _waves.setRoom(node.type, difficulty: _roomNumber);
  }

  /// Stabilní callback — žádné obalování při přechodech (jinak roste řetěz closures)
  void _onWaveStart(int wave) {
    _fever.setRoomClear(false);
    if (_currentNode?.type == RoomType.boss) _spawnBoss();
  }

  void _onWaveCleared(int wave) {
    // Léčebná místnost je bez boje, do počtu vln nepatří.
    if (_currentNode?.type != RoomType.treasure) _wavesCleared++;
    _player.heal(upgrades.healPerWave);
  }

  void _onRoomCleared() {
    // Po smrti hra pod obrazovkou konce běží dál a hráč místnost ještě může
    // dočistit; výsledek runu už se tím nemění.
    if (_gameOver) return;
    _roomsCleared++;
    _fever.setRoomClear(true);
    _flushEncounters(toast: true);

    if (_currentNode?.type == RoomType.treasure) {
      _player.heal(Balance.treasureHealAmount);
    }
    if (_currentNode?.children.isEmpty ?? false) {
      _triggerRunWon();
      return;
    }
    _offerUpgrades();
  }

  /// Po vyčištění místnosti nabídni výběr upgradu (1 z N).
  void _offerUpgrades() {
    if (!debugOfferCards) return;
    final offer = upgrades.rollOffer(_rng, Balance.upgradeChoicesOffered);
    if (offer.isEmpty) return; // všechno už vlastníme
    _pendingUpgrades = offer;
    _upgradePending  = true;
    overlays.add('upgradeChoice');
    pauseEngine();
    _notifyScreen();
  }

  void chooseUpgrade(UpgradeDef def) {
    _haptics.pick();
    upgrades.acquire(def.id);
    encounters.reportRef(def.id);
    _pendingUpgrades = [];
    _upgradePending  = false;
    overlays.remove('upgradeChoice');
    resumeEngine();
    observer?.upgradePicked(def.id, _roomNumber + 1);
    _notifyScreen();
  }

  /// Místnost je čistá, nic se nevybírá (i upgrade) a hráč může odejít bránou.
  bool get _gateOpen =>
      _waves.phase == WavePhase.cleared &&
      !_transitioning &&
      _pendingChoices.isEmpty &&
      !_upgradePending &&
      !_runWon &&
      !_gameOver;

  void _checkGateEntry() {
    if (!_gateOpen || !_isPlayerAtGate()) return;

    final node = _currentNode!;
    if (node.children.isEmpty) {
      _triggerRunWon();
      return;
    }

    if (node.children.length == 1) {
      _beginTransition(node.children.first);
    } else {
      _pendingChoices = node.children;
      overlays.add('roomChoice');
      pauseEngine();
      _notifyScreen();
    }
  }

  bool _isPlayerAtGate() {
    final px = _player.position.x;
    final py = _player.position.y;
    final w  = Balance.arenaWidth;
    final h  = Balance.arenaHeight;
    final g  = Balance.gateSize;
    final t  = Balance.gateDetectDepth;

    if (py < t && px >= w / 2 - g / 2 && px <= w / 2 + g / 2) return true;
    if (py > h - t && px >= w / 2 - g / 2 && px <= w / 2 + g / 2) return true;
    if (px < t && py >= h / 2 - g / 2 && py <= h / 2 + g / 2) return true;
    if (px > w - t && py >= h / 2 - g / 2 && py <= h / 2 + g / 2) return true;

    return false;
  }

  void chooseDoor(RoomNode node) {
    _pendingChoices = [];
    overlays.remove('roomChoice');
    resumeEngine();
    // Volba dveří vede do místnosti o jedno dál.
    observer?.roomChosen(node.type, _roomNumber + 2);
    _notifyScreen();
    _beginTransition(node);
  }

  void _beginTransition(RoomNode next) {
    _transitioning = true;
    overlays.add('transition');

    // Timer běží i v pauze; restart a návrat do menu ho ruší (resetGame).
    final fade = Duration(
        milliseconds: (Balance.transitionFadeDuration * 1000).round());
    _transitionTimer?.cancel();
    _transitionTimer = async.Timer(fade, () {
      _doRoomReset(next);
      _transitionTimer = async.Timer(fade, () {
        overlays.remove('transition');
        _transitioning = false;
      });
    });
  }

  /// Vrať poolované komponenty a odstraň zbytek (boss, projektily, částice).
  void _clearRoomEntities() {
    _swarmerPool.releaseAll(_activeWorld);
    for (final p in _activeWorld.children.whereType<AtpPickup>().toList()) {
      p.removeFromParent();
      _pickupPool.release(p);
    }
    _activeWorld.children
        .where((c) =>
            c is! Player &&
            c is! PlayerController &&
            c is! MovementTrail &&
            c is! ArenaComponent &&
            c is! BackgroundLayer &&
            c is! WaveController &&
            c is! Swarmer)
        .toList()
        .forEach((c) => c.removeFromParent());
  }

  void _doRoomReset(RoomNode next) {
    _currentNode = next;
    _roomNumber++;
    if (_tutorial.onRoomLeft() && !meta.tutorialDone) {
      meta = meta.copyWith(tutorialDone: true);
      onMetaChanged?.call(meta);
    }

    _clearRoomEntities();

    _player.position = Vector2(Balance.arenaWidth / 2, Balance.arenaHeight / 2);
    _trail.clear(); // ať teleport na střed nenakreslí pruh přes arénu
    _fever.setRoomClear(false);

    _setupRoom(next);
    _waves.reset();
  }

  static final _bossSpawn = Vector2(
    Balance.arenaWidth / 2 + Balance.bossOrbitRadius,
    Balance.arenaHeight / 2,
  );

  void _spawnBoss() {
    if (_waves.biome.boss == EnemyType.fluBoss) {
      _spawnFluBoss();
      return;
    }
    _waves.spawn(
      (MiniBoss(
        player:          _player,
        feverGetter:     () => _fever.snapshot,
        onPlayerContact: () => _onEnemyHitPlayerFrom(EnemyType.shooter),
      )..onPhaseShift = () {
          audio.play(Sfx.bossPhase);
          _haptics.bossRage();
          encounters.report('enemy.boss.phase2');
        })
        ..position = _bossSpawn.clone(),
    );
  }

  void _spawnFluBoss() {
    _waves.spawn(
      FluBoss(
        player:          _player,
        onPlayerContact: () => _onEnemyHitPlayerFrom(EnemyType.fluBoss),
        onBud: (pos) {
          final viruses = _activeWorld.children.whereType<Virus>().length;
          if (viruses < Balance.fluMaxViruses) _waves.spawnVirus(pos);
        },
      )
        ..onPhaseShift = () {
          audio.play(Sfx.bossPhase);
          _haptics.bossRage();
        }
        ..position = _bossSpawn.clone(),
    );
  }

  // ─── Game events ─────────────────────────────────────────────────────────

  void _onEnemyHitPlayer() {
    _fever.onHit();
    triggerHitStop();
    audio.play(Sfx.playerHurt);
    _haptics.hurt();
  }

  /// Zásah hráče se zdrojem — kvůli vakcinaci (meta) víme, kdo zabil.
  void _onEnemyHitPlayerFrom(EnemyType source) {
    _lastDamageSource = killedByKey(source);
    _onEnemyHitPlayer();
  }

  /// Aplikuj meta bonusy na začátku runu (paměťové buňky, vakcinace).
  void _applyMeta() {
    _player.hero         = heroDef(activeHero);
    final biome          = biomeDef(activeBiome);
    _arena.biome         = biome;
    _waves.biome         = biome;
    _player.maxHp        = _player.hero.maxHp + meta.bonusStartHp;
    _player.vaccinatedVs = vaccinationTarget(meta.lastKilledByType);
    if (_player.vaccinatedVs != null) encounters.report('meta.vaccination');
  }

  /// Konec runu — připiš paměťové buňky, zaznamenej zabijáka, ulož.
  void _finishRun({required bool won, String? killedBy}) {
    lastRunCellsEarned = _roomsCleared * Balance.memoryCellsPerRoom +
        (won ? Balance.memoryCellsWinBonus : 0);
    if (!won) encounters.reportKilledBy(killedBy);
    if (lastRunCellsEarned > 0) encounters.report('meta.memoryCells');
    encounters.takeFresh(); // na konci runu bez toastu, jen uložit
    meta = meta.copyWith(
      memoryCells:       meta.memoryCells + lastRunCellsEarned,
      totalRuns:         meta.totalRuns + 1,
      wins:              meta.wins + (won ? 1 : 0),
      lastKilledByType:  killedBy,
      clearLastKilledBy: killedBy == null,
      seenLore:          encounters.seen,
    );
    onMetaChanged?.call(meta);
  }

  /// Drop ATP pickupu na místě smrti nepřítele.
  void _spawnAtpDrop(Vector2 pos, EnemyArchetype archetype) {
    if (archetype.atpDrop <= 0) return;
    final pickup = _pickupPool.acquire();
    pickup.resetForPool(
      pos,
      archetype.atpDrop,
      _player,
      (p) {
        p.removeFromParent();
        _pickupPool.release(p);
      },
      onCollected: () => audio.play(Sfx.pickup),
    );
    _activeWorld.add(pickup);
  }

  void triggerHitStop() => _hitStopTimer = Balance.hitStopDuration;

  void _triggerGameOver() {
    if (_gameOver || _debugImmortal) return;
    _gameOver = true;
    _haptics.runEnd();
    final killedBy = _fever.isDead ? 'fever' : _lastDamageSource;
    _finishRun(won: false, killedBy: killedBy);
    _runEnded(RunEnd.death,
        cellsEarned: lastRunCellsEarned, killedBy: killedBy);
    overlays.add('gameOver');
    _notifyScreen();
  }

  void _triggerRunWon() {
    if (_runWon || _gameOver) return;
    _runWon = true;
    _haptics.runEnd();
    _finishRun(won: true, killedBy: null);
    _runEnded(RunEnd.won, cellsEarned: lastRunCellsEarned);
    overlays.add('runWon');
    _notifyScreen();
  }

  // ─── Shader ──────────────────────────────────────────────────────────────

  Future<void> _tryLoadFluidShader() async {
    try {
      final program =
          await ui.FragmentProgram.fromAsset('assets/shaders/fluid.frag');
      _background.applyShader(program);
    } catch (e) {
      debugPrint('ImmunoGame: fluid shader nedostupný: $e');
    }
  }

  Future<void> _tryLoadFeverShader() async {
    try {
      final program =
          await ui.FragmentProgram.fromAsset('assets/shaders/fever.frag');
      _feverOverlay.applyShader(program);
    } catch (e) {
      debugPrint('ImmunoGame: fever shader nedostupný: $e');
    }
  }

  Future<void> _tryLoadMicroscopeShader() async {
    try {
      final program =
          await ui.FragmentProgram.fromAsset('assets/shaders/microscope.frag');
      _microscopeOverlay.applyShader(program);
    } catch (e) {
      debugPrint('ImmunoGame: microscope shader nedostupný: $e');
    }
  }

  // ─── Update loop ─────────────────────────────────────────────────────────

  @override
  void update(double dt) {
    if (_hitStopTimer > 0) {
      _hitStopTimer -= dt;
      return;
    }

    _tutorial.update(dt, moving: _controller.driftDelta.length2 > 0);
    _waves.hold = _tutorial.holdsWave;

    super.update(dt);

    // Plavání v roztoku — follow už snapnul viewfinder na hráče,
    // drift se přičítá až po něm a příští frame ho follow zase přepíše.
    _swim.update(dt);
    final swim = _swim.snapshot;
    _cam.viewfinder.position += Vector2(swim.offsetX, swim.offsetY);
    _cam.viewfinder.angle = swim.angleRad;
    _cam.viewfinder.zoom  = _camBaseZoom * swim.zoomScale;

    if (_gameOver || _runWon) return;

    _wireNewEnemies();

    _arena.phase = _waves.phase;

    final activeEnemies = _activeWorld.children.whereType<Enemy>().length;
    _fever.update(
      dt,
      activeEnemies: activeEnemies,
      extraDecay:    upgrades.feverDecayBonus,
    );
    encounters.reportFeverZone(_fever.snapshot.zone);

    if (_player.drainHp(_fever.takeHpDrain())) _lastDamageSource = 'fever';

    if (_player.isDead || _fever.isDead) _triggerGameOver();

    _checkGateEntry();

    final snap   = _fever.snapshot;
    final hpNorm = _player.hp / _player.maxHp;
    final waveSn = _waves.snapshot;
    final hint   = _tutorial.hint(roomCleared: _gateOpen);

    _feverOverlay.setFever(snap.normalized);

    Future.microtask(() {
      providerContainer.read(feverProvider.notifier).setSnapshot(snap);
      providerContainer.read(playerHpProvider.notifier).set(hpNorm);
      providerContainer.read(waveProvider.notifier).set(waveSn);
      providerContainer.read(atpProvider.notifier).set(_player.atpNorm);
      providerContainer.read(tutorialProvider.notifier).set(hint);
    });
  }

  void _wireNewEnemies() {
    for (final e in _activeWorld.children.query<Enemy>()) {
      if (e.onHitCallback == null) encounters.reportRef(e.archetype.type);
      e.onStatusApplied ??= encounters.reportRef;
      e.onHitCallback ??= _onEnemyDamaged;
      e.onDrop        ??= _onEnemyDied;
    }
  }

  void _onEnemyDamaged() {
    triggerHitStop();
    audio.play(Sfx.hit);
  }

  void _onEnemyDied(Vector2 pos, EnemyArchetype archetype) {
    audio.play(Sfx.death);
    _spawnAtpDrop(pos, archetype);
  }

  // ─── Scény pro screenshoty obchodů ────────────────────────────────────────
  // Jen pro integration_test/store_screenshots_test.dart: navodí stav, ke
  // kterému se hráč dostane až po vyčištění místností.

  bool _debugImmortal = false;

  /// Hráč neumírá (poškození ani horečka): focení scén trvá na Androidu déle
  /// a první vlna by hrdinu mezitím zabila.
  @visibleForTesting
  set debugImmortal(bool value) {
    _debugImmortal        = value;
    _player.debugImmortal = value;
  }

  /// Pro roboty (tool/sim_bot.dart): stav místnosti a run bez karet.
  @visibleForTesting
  bool get debugGateOpen => _gateOpen;
  @visibleForTesting
  int get debugRoomNumber => _roomNumber;
  @visibleForTesting
  bool debugOfferCards = true;

  /// Nabídka upgradu hned, bez čištění místnosti.
  @visibleForTesting
  void debugOfferUpgrades() => _offerUpgrades();

  /// Volba dveří ze startovní místnosti (start má vždy víc potomků).
  @visibleForTesting
  void debugOfferDoors() {
    _pendingChoices = _roomGraph.start.children;
    overlays.add('roomChoice');
    pauseEngine();
  }

  /// Zavře volbu dveří bez přechodu do další místnosti.
  @visibleForTesting
  void debugDismissDoors() {
    _pendingChoices = [];
    overlays.remove('roomChoice');
    resumeEngine();
  }

  /// Výhra po celém runu: start → větev → léčení → boss.
  @visibleForTesting
  void debugWinRun({int rooms = 4}) {
    // Mezitím mohla padnout vlna a otevřít nabídku upgradu — nad výhrou ne.
    _pendingUpgrades = [];
    _upgradePending  = false;
    overlays.remove('upgradeChoice');
    _roomsCleared = rooms;
    _wavesCleared = rooms;
    _triggerRunWon();
  }

  // ─── Public state ─────────────────────────────────────────────────────────

  int get wavesCleared => _wavesCleared;

  // ─── Reset ────────────────────────────────────────────────────────────────

  void resetGame() {
    _transitionTimer?.cancel(); // starý přechod nesmí posunout nový run
    _gameOver      = false;
    _runWon        = false;
    _transitioning = false;
    _hitStopTimer  = 0;
    _wavesCleared  = 0;
    _roomsCleared  = 0;
    _roomNumber    = 0;
    _pendingChoices  = [];
    _pendingUpgrades = [];
    _upgradePending  = false;
    upgrades.reset();
    _applyMeta(); // nová meta (vakcinace z minulé smrti) platí od teď

    overlays.remove('gameOver');
    overlays.remove('runWon');
    overlays.remove('transition');
    overlays.remove('roomChoice');
    overlays.remove('upgradeChoice');
    overlays.remove('pause');
    overlays.remove('bookToast');
    _bookToastTimer?.cancel();
    resumeEngine(); // game over mohl přijít během pauzy

    // Co se přidalo posledním snímkem, čeká ve frontě a přešlo by do nového runu.
    processLifecycleEvents();
    _clearRoomEntities();

    _player.position = Vector2(Balance.arenaWidth / 2, Balance.arenaHeight / 2);
    _player.reset();
    _trail.clear();
    _fever.reset();
    _swim.reset();

    _roomGraph   = RoomGraph.generateRun();
    _currentNode = _roomGraph.start;
    _setupRoom(_currentNode!);
    _waves.reset();
  }
}
