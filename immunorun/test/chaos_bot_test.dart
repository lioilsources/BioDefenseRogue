// Robot „chaotik“: hraje skutečnou hru bez obrazu a v nejhorší chvíli dává
// pauzu, restart a návrat do menu. Po každém snímku kontroluje, co musí platit
// vždy (_Session._check). Popis a dlouhý běh: docs/prikazy.md.
//
//   GAME_BOT_RUNS=2000 flutter test test/chaos_bot_test.dart   # dlouhý běh
//   GAME_BOT_SEED=17   flutter test test/chaos_bot_test.dart   # jedno semínko
//
// Semínko určuje všechno: postavu, biom, bota, chvíli, zásah i náhodu ve hře.

import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/config/balance.dart';
import 'package:immunorun/domain/biome.dart';
import 'package:immunorun/domain/hero.dart';
import 'package:immunorun/game/components/enemies/enemy.dart';
import 'package:immunorun/game/components/enemies/mini_boss.dart';
import 'package:immunorun/game/components/pickup.dart';
import 'package:immunorun/game/immuno_game.dart';
import 'package:immunorun/game/systems/wave_controller.dart';
import 'package:immunorun/ui/hud/hud_overlay.dart' show feverProvider;

import '../tool/sim_bot.dart';

/// Chvíle, do které robot zasáhne.
enum _Moment {
  waveStart, // snímek, ve kterém se rodí vlna
  fight,     // uprostřed boje
  kill,      // snímek, ve kterém umírá nepřítel
  fadeOut,   // přechod, než se místnost přehodí
  fadeIn,    // přechod, hned po přehození
  boss,      // souboj s bossem
}

/// Co udělá v pauze.
enum _Act { resume, restart, menu }

const _defaultRuns   = 36; // dvakrát každá dvojice chvíle × zásah
const _maxRunSeconds = 420.0;
const _gateSeconds   = 90.0; // otevřenou bránou se do té doby musí projít

class _Violation implements Exception {
  _Violation(this.kind, this.detail);
  final String kind;
  final String detail;
  @override
  String toString() => '$kind: $detail';
}

/// Čím robot prošel (součet přes všechna semínka).
class _Coverage {
  final Map<String, int> _hits = {};
  void hit(String what) => _hits[what] = (_hits[what] ?? 0) + 1;
  int operator [](String what) => _hits[what] ?? 0;
  Map<String, int> get sorted =>
      {for (final k in _hits.keys.toList()..sort()) k: _hits[k]!};
}

/// Chyby z časovačů a mikroúloh: spadly by mimo semínko, které je způsobilo.
final List<Object> _asyncErrors = [];

ZoneSpecification _zone(SimClock clock) => ZoneSpecification.from(
      clock.zone,
      handleUncaughtError: (_, _, _, error, _) => _asyncErrors.add(error),
    );

/// Jedno semínko: run se zásahem ve zvolené chvíli, po restartu nebo menu
/// další run až do výsledku, otálení na obrazovce konce a nový run.
class _Session {
  _Session(this.seed, this.clock, this.coverage)
      : moment = _Moment.values[(seed ~/ _Act.values.length) % _Moment.values.length],
        act    = _Act.values[seed % _Act.values.length],
        bot    = simBots[(seed ~/ 2) % simBots.length],
        _rng   = Random(seed) {
    final combo = (seed + seed ~/ _plans) % (HeroId.values.length * BiomeId.values.length);
    hero  = HeroId.values[combo % HeroId.values.length];
    biome = BiomeId.values[combo ~/ HeroId.values.length];
  }

  static final _plans = _Moment.values.length * _Act.values.length;

  final int       seed;
  final SimClock  clock;
  final _Coverage coverage;
  final _Moment   moment;
  final _Act      act;
  final Bot       bot;
  final Random    _rng;
  late final HeroId  hero;
  late final BiomeId biome;

  late final ImmunoGame      g;
  late final BotPilot        pilot;
  late final WaveController  waves;
  late final CameraComponent camera;

  /// Vstupy robota se snímkem, kdy přišly.
  final List<String> log = [];
  int _frame = 0;

  // Stav právě hraného runu
  int     _runsBefore    = 0; // meta.totalRuns na začátku runu
  int     _winsBefore    = 0;
  int     _transitions   = 0; // kolik přechodů run začal
  bool    _inTransition  = false;
  String? _result;            // 'gameOver' | 'runWon'
  bool    _choiceAtResult = false;
  double  _runSeconds    = 0;
  double  _gateOpenFor   = 0;
  double  _noExitFor     = 0;
  double  _emptyWaveFor  = 0;

  bool      _momentDone = false;
  int       _momentSkip = 0; // kolik vhodných snímků ještě vynechat
  WavePhase _lastPhase  = WavePhase.countdown;

  String get plan => '${hero.name}/${biome.name}/${bot.name}/${moment.name}/${act.name}';

  void _note(String what) => log.add('$_frame $what');

  Never _fail(String kind, String detail) => throw _Violation(kind, detail);

  void _require(bool ok, String kind, String detail) {
    if (!ok) _fail(kind, detail);
  }

  bool _on(String overlay) => g.overlays.isActive(overlay);

  Future<void> play() async {
    _asyncErrors.clear();
    clock
      ..reset()
      ..instant = true; // načítání nečeká
    g = await createSimGame(hero: hero, biome: biome, rng: Random(seed + 1));
    clock.instant = false;
    pilot  = BotPilot(g, bot, _rng);
    waves  = g.descendants().whereType<WaveController>().single;
    camera = g.descendants().whereType<CameraComponent>().first;
    _momentSkip = switch (moment) {
      _Moment.waveStart => _rng.nextInt(4),
      _Moment.fight     => _rng.nextInt(150),
      _Moment.kill      => _rng.nextInt(12),
      _Moment.fadeOut || _Moment.fadeIn => _rng.nextInt(12),
      _Moment.boss      => _rng.nextInt(200),
    };
    try {
      await _play();
    } finally {
      g.pauseEngine();
      await Future<void>.delayed(Duration.zero); // dobíhající zápisy do HUD
      g.providerContainer.dispose();
    }
  }

  Future<void> _play() async {
    coverage
      ..hit('postava ${hero.name}')
      ..hit('biom ${biome.name}');
    // Do zvolené chvíle hráč neumírá, ať se k ní robot opravdu dostane.
    g.debugImmortal = true;
    _newRun();
    g.startRun();
    _note('startRun');

    while (_result == null && _runSeconds < _maxRunSeconds) {
      if (!_momentDone && _isMoment()) await _strike();
      await _choose();
      await _step();
      _runSeconds += simDt;
    }
    if (_result == null) {
      coverage.hit('run bez konce (čas robota)');
      _note('čas');
      return;
    }
    await _afterResult();
  }

  // ─── Hraní ────────────────────────────────────────────────────────────────

  /// Snímek hry; v pauze běží dál jen skutečný čas (časovače).
  Future<void> _step({bool steer = true}) async {
    _frame++;
    _lastPhase = waves.phase;
    if (!g.paused) {
      if (steer) {
        pilot.steer(simDt);
      } else {
        g.playerController.driftDelta = Vector2.zero(); // overlay kryje gesta
      }
      g.update(simDt);
    }
    clock.advance(simDt);
    await Future<void>.delayed(Duration.zero); // načtení nepřátel, zápis do HUD
    _check();
  }

  Future<void> _idle(int frames) async {
    for (var i = 0; i < frames; i++) {
      await _step(steer: false);
    }
  }

  /// Karty a dveře; pauza přes ně nesmí projít.
  Future<void> _choose() async {
    for (final overlay in const ['upgradeChoice', 'roomChoice']) {
      if (!_on(overlay)) continue;
      g.pauseGame();
      _require(!_on('pause'), 'pauza přes volbu', overlay);
      await _idle(_rng.nextInt(3));
      coverage.hit(overlay);
    }
    pilot.choose();
  }

  bool _isMoment() {
    final transition = _on('transition');
    final now = switch (moment) {
      _Moment.waveStart => _lastPhase == WavePhase.countdown &&
          waves.phase == WavePhase.active,
      _Moment.fight   => pilot.enemies.isNotEmpty,
      _Moment.kill    => pilot.world.children.whereType<Enemy>().any((e) => e.isDead),
      _Moment.fadeOut => transition && g.debugRoomNumber < _transitions,
      _Moment.fadeIn  => transition && g.debugRoomNumber == _transitions,
      _Moment.boss    => pilot.bossAlive,
    };
    return now && _momentSkip-- <= 0;
  }

  /// Pauza ve zvolené chvíli a v ní pokračování, restart, nebo menu.
  Future<void> _strike() async {
    _momentDone = true;
    g.debugImmortal = false;
    coverage.hit('${moment.name} → ${act.name}');
    _note('pauza (${moment.name})');
    g.pauseGame();
    _require(_on('pause') && g.paused, 'pauza nejde', moment.name);
    // Zásah do přechodu musí přijít dřív, než přechod doběhne.
    final fading = _on('transition');
    await _idle(_rng.nextInt(fading ? 3 : 30));
    if (!fading && _rng.nextInt(3) == 0) await _readBook();
    _require(_on('pause') && g.paused, 'pauza sama skončila', moment.name);

    _note(act.name);
    switch (act) {
      case _Act.resume:
        g.resumeGame();
        _require(!g.paused && !_on('pause'), 'hra po pauze neběží', '');
      case _Act.restart:
        await _leaveRun(g.restartRun);
      case _Act.menu:
        await _leaveRun(g.returnToMenu);
    }
  }

  Future<void> _readBook() async {
    _note('kniha');
    g.openBook();
    await _idle(2);
    g.closeBook();
    coverage.hit('kniha');
  }

  /// Otálení na obrazovce konce (hra pod ní běží dál) a nový run.
  Future<void> _afterResult() async {
    final result = _result!;
    coverage.hit(result);
    _note(result);
    g.pauseGame();
    _require(!_on('pause'), 'pauza po konci runu', result);
    await _idle(_rng.nextInt((25 / simDt).round()));
    if (_rng.nextInt(3) == 0) await _readBook();
    await _idle(1);

    final again = _rng.nextBool();
    _note(again ? 'playAgain' : 'menu');
    coverage.hit('$result → ${again ? 'znovu' : 'menu'}');
    await _leaveRun(again ? g.playAgain : g.returnToMenu);
    await _idle((2 / simDt).round());
  }

  /// Opustí run akcí [leave], ověří čistý stav a je zase ve hře.
  Future<void> _leaveRun(void Function() leave) async {
    final old = pilot.world.children
        .where((c) => c is Enemy || c is BossProjectile || c is AtpPickup)
        .toSet();
    leave();
    _newRun();
    _requireFresh();
    if (_on('mainMenu')) {
      _require(g.paused, 'menu neběží v pauze', '');
      await _idle(_rng.nextInt(45));
      _requireFresh(); // ani za chvíli v menu se nic nesmí posunout
      _note('startRun');
      g.startRun();
    }
    _require(!g.paused, 'nový run stojí', '');
    await _step(steer: false);
    final left = pilot.world.children.where((c) => c.isMounted).toSet();
    final kept = left.intersection(old);
    _require(kept.isEmpty, 'zbytky minulého runu', '$kept');
    // Co přibylo ve světě teprve posledním snímkem minulého runu, čekalo ve
    // frontě Flame; resetGame ji má dojet, než uklidí.
    for (final c in left) {
      _require(c is! Enemy && c is! BossProjectile && c is! AtpPickup,
          'zbytky minulého runu', 'z fronty ${c.runtimeType}');
    }
    final temp = g.providerContainer.read(feverProvider).tempC;
    _require(temp < Balance.feverMin + 0.1, 'horečka po restartu', '$temp');
  }

  // ─── Pravidla ─────────────────────────────────────────────────────────────

  void _newRun() {
    _runsBefore     = g.meta.totalRuns;
    _winsBefore     = g.meta.wins;
    _transitions    = 0;
    _inTransition   = false;
    _result         = null;
    _choiceAtResult = false;
    _runSeconds     = 0;
    _gateOpenFor    = 0;
    _noExitFor      = 0;
    _emptyWaveFor   = 0;
  }

  /// Run je na úplném začátku a nic nezbylo z minulého.
  void _requireFresh() {
    final p = pilot.player;
    void same(String what, Object? actual, Object? expected) => _require(
        actual == expected, 'nečistý restart', '$what = $actual, má být $expected');
    same('místnost', g.debugRoomNumber, 0);
    same('vyčištěné vlny', g.wavesCleared, 0);
    same('vlna', waves.wave, 0);
    same('fáze', waves.phase, WavePhase.countdown);
    same('nepřipojení nepřátelé', waves.pendingCount, 0);
    same('zdraví', p.hp, p.maxHp);
    same('ATP', p.atp, Balance.atpMax);
    same('karty', g.upgrades.owned.length, 0);
    same('nabídka karet', g.pendingUpgrades.length, 0);
    same('nabídka dveří', g.pendingChoices.length, 0);
    same('poloha', p.position, Vector2(Balance.arenaWidth / 2, Balance.arenaHeight / 2));
    for (final o in const ['pause', 'gameOver', 'runWon', 'roomChoice',
        'upgradeChoice', 'transition', 'bookToast', 'book']) {
      same('overlay $o', _on(o), false);
    }
  }

  void _check() {
    _require(_asyncErrors.isEmpty, 'výjimka', _asyncErrors.join('; '));
    _checkNumbers();
    _checkResult();
    _checkRooms();

    final modal = const ['pause', 'upgradeChoice', 'roomChoice', 'mainMenu', 'book']
        .where(_on).toList();
    _require(g.paused == modal.isNotEmpty, 'pauza a obrazovka nesedí',
        'paused=${g.paused}, overlaye ${g.overlays.activeOverlays}');
  }

  void _checkNumbers() {
    final p = pilot.player;
    _require(p.hp >= 0 && p.hp <= p.maxHp, 'zdraví mimo meze', '${p.hp}/${p.maxHp}');
    _require(p.atp >= 0 && p.atp <= Balance.atpMax, 'ATP mimo meze', '${p.atp}');
    _require(
        p.position.x >= 0 && p.position.x <= Balance.arenaWidth &&
            p.position.y >= 0 && p.position.y <= Balance.arenaHeight,
        'hráč mimo arénu', '${p.position}');
    for (final c in pilot.world.children.whereType<PositionComponent>()) {
      _require(
          c.position.x.isFinite && c.position.y.isFinite && c.angle.isFinite &&
              c.scale.x.isFinite && c.scale.y.isFinite,
          'nekonečné číslo', '${c.runtimeType} ${c.position} ${c.scale}');
    }
    final v = camera.viewfinder;
    _require(
        v.position.x.isFinite && v.position.y.isFinite && v.angle.isFinite &&
            v.zoom.isFinite && v.zoom > 0,
        'nekonečné číslo', 'kamera ${v.position} ${v.zoom}');
    final temp = g.providerContainer.read(feverProvider).tempC;
    _require(temp >= Balance.feverMin && temp <= Balance.feverMax,
        'horečka mimo meze', '$temp');
  }

  /// Nejvýš jeden výsledek na run a nad ním už žádná volba. Počítá se z mety:
  /// GameObserver druhý výsledek nehlásí, takže by ho zakryl.
  void _checkResult() {
    final dead  = _on('gameOver');
    final won   = _on('runWon');
    final runs  = g.meta.totalRuns - _runsBefore;
    final wins  = g.meta.wins - _winsBefore;
    _require(!(dead && won), 'dva výsledky', 'smrt i výhra');
    _require(runs == (dead || won ? 1 : 0), 'počet výsledků',
        'započteno $runs, obrazovka konce: ${dead || won}');
    _require(wins == (won ? 1 : 0), 'počet výher', '$wins');

    final choice = _on('upgradeChoice') || _on('roomChoice');
    if (_result == null) {
      if (!dead && !won) return;
      _result = dead ? 'gameOver' : 'runWon';
      // Horečka může zabít v témže snímku, kdy se místnost vyčistí.
      _choiceAtResult = choice;
      if (choice) coverage.hit('NÁLEZ: konec ve snímku s volbou');
    }
    _require(_on(_result!), 'výsledek zmizel', _result!);
    _require(!choice || _choiceAtResult, 'volba po konci runu',
        '${g.overlays.activeOverlays}');
  }

  /// Místnosti jdou po jedné a z každé vede cesta ven.
  void _checkRooms() {
    final transition = _on('transition');
    if (transition && !_inTransition) _transitions++;
    _inTransition = transition;
    final room = g.debugRoomNumber;
    _require(room == _transitions || transition && room == _transitions - 1,
        'místnost bez přechodu', 'místnost $room po $_transitions přechodech');

    if (g.paused || transition || _result != null) return;
    final cleared = waves.phase == WavePhase.cleared;
    _gateOpenFor = g.debugGateOpen ? _gateOpenFor + simDt : 0;
    _noExitFor   = cleared && !g.debugGateOpen ? _noExitFor + simDt : 0;
    _emptyWaveFor = waves.phase == WavePhase.active &&
            pilot.world.children.whereType<Enemy>().isEmpty
        ? _emptyWaveFor + simDt
        : 0;
    _require(_noExitFor < 1, 'místnost bez východu', 'čistá, brána zavřená');
    _require(_emptyWaveFor < 1, 'místnost bez východu', 'vlna bez nepřátel neskončí');
    _require(_gateOpenFor < _gateSeconds, 'místnost bez východu', 'brána nepouští');
  }
}

typedef _Outcome = ({_Session session, String? kind, String detail, StackTrace? stack});

Future<_Outcome> _run(int seed, SimClock clock, _Coverage coverage) async {
  final s = _Session(seed, clock, coverage);
  try {
    await s.play();
    return (session: s, kind: null, detail: '', stack: null);
  } on _Violation catch (e, st) {
    return (session: s, kind: e.kind, detail: e.detail, stack: st);
  } catch (e, st) {
    return (session: s, kind: 'výjimka', detail: '$e', stack: st);
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.macOS);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  final env     = Platform.environment;
  final only    = int.tryParse(env['GAME_BOT_SEED'] ?? '');
  final runs    = int.tryParse(env['GAME_BOT_RUNS'] ?? '') ?? _defaultRuns;
  final seeds   = only != null ? [only] : List.generate(runs, (i) => i);
  final version = RegExp(r'^version:\s*(\S+)', multiLine: true)
      .firstMatch(File('pubspec.yaml').readAsStringSync())!
      .group(1)!;

  // Chyba z vlastní zóny se ven nedostane a test by jen visel: zóna proto
  // nález vrací a selže se až za ní.
  test('chaotik: pauza, restart a menu v nejhorší chvíli', () async {
    final clock = SimClock();
    final problem = await runZoned(() async {
      final coverage = _Coverage();
      final findings = <String>[];
      for (final seed in seeds) {
        final r = await _run(seed, clock, coverage);
        if (r.kind == null) continue;
        // Nález platí, když se zopakuje; pokrytí opakování nepočítá.
        var repeats = 1;
        for (var i = 0; i < 2; i++) {
          final again = await _run(seed, clock, _Coverage());
          if (again.kind == r.kind && again.detail == r.detail) repeats++;
        }
        debugPrint('GAME_BOT ${jsonEncode({
          'game':    'Imunio',
          'version': version,
          'bot':     'chaotik',
          'seed':    seed,
          'kind':    r.kind,
          'detail':  r.detail,
          'plan':    r.session.plan,
          'frame':   r.session._frame,
          'repeats': '$repeats/3',
          'inputs':  r.session.log,
        })}');
        findings.add('$version semínko $seed (${r.session.plan}), '
            'snímek ${r.session._frame}, zopakováno $repeats/3\n'
            '  ${r.kind}: ${r.detail}\n'
            '  vstupy: ${r.session.log.join(', ')}\n'
            '  znovu: GAME_BOT_SEED=$seed flutter test test/chaos_bot_test.dart\n'
            '${r.kind == 'výjimka' ? r.stack : ''}');
      }
      debugPrint('GAME_BOT ${jsonEncode({
        'game':     'Imunio',
        'version':  version,
        'bot':      'chaotik',
        'seeds':    seeds.length,
        'findings': findings.length,
        'coverage': coverage.sorted,
      })}');
      if (findings.isNotEmpty) return findings.join('\n');

      // Čistý výsledek neznamená nic, když se robot nikam nedostal.
      if (only == null && runs >= _defaultRuns) {
        for (final what in ['gameOver', 'fadeOut → restart', 'fadeOut → menu']) {
          if (coverage[what] == 0) return 'robot neprošel: $what';
        }
      }
      return null;
    }, zoneSpecification: _zone(clock));
    if (problem != null) fail(problem);
  }, timeout: Timeout(Duration(minutes: max(10, runs ~/ 10))));

  test('stejné semínko hraje stejně', () async {
    final clock = SimClock();
    final (a, b) = await runZoned(() async => (
          await _run(3, clock, _Coverage()),
          await _run(3, clock, _Coverage()),
        ), zoneSpecification: _zone(clock));
    expect(b.session.log, a.session.log);
    expect(b.session._frame, a.session._frame);
  }, timeout: const Timeout(Duration(minutes: 5)));
}
