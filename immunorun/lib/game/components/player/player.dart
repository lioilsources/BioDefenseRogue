import 'dart:math';

import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../config/balance.dart';
import '../../../domain/damage.dart';
import '../../../domain/enemy_archetype.dart';
import '../../../domain/hero.dart';
import '../../../domain/status_effects.dart';
import '../../systems/combat_resolver.dart';
import '../../systems/fever_controller.dart';
import '../../systems/upgrade_controller.dart';
import '../enemies/enemy.dart';
import '../net_zone.dart';
import '../projectile.dart';
import '../pulse_ring.dart';
import '../swim_sprite.dart';
import 'player_controller.dart';

// Callback volaný při použití zánětlivé schopnosti (pro FeverController)
typedef AbilityCallback = void Function();

class Player extends CircleComponent with CollisionCallbacks {
  Player({required this.controller})
      : super(
          radius: Balance.playerRadius,
          anchor: Anchor.center,
          paint:  Paint()..color = const Color(0x00000000),
        );

  final PlayerController controller;

  /// Za koho se hraje; mění se jen mezi runy (ImmunoGame._applyMeta).
  HeroDef get hero => _hero;
  HeroDef     _hero = macrophageHero;
  SwimSprite? _sprite;

  set hero(HeroDef value) {
    if (value.id == _hero.id) return;
    _hero = value;
    if (_sprite != null) _loadSprite();
  }

  // HP — maxHp je instanční (meta-progrese: paměťové buňky přidávají HP)
  int maxHp = Balance.playerMaxHp;
  int _hp   = Balance.playerMaxHp;
  int get hp => _hp;
  bool get isDead => _hp <= 0;

  /// Vakcinace: proti tomuto typu platí dmg bonus (meta z minulého runu)
  EnemyType? vaccinatedVs;

  double _vsBonus(Enemy e) => vaccinatedVs == e.archetype.type
      ? Balance.vaccinationDamageBonus
      : 1.0;

  // i-frames (dash + hit)
  double _invulnerableTimer = 0;
  bool get isInvulnerable => _invulnerableTimer > 0;

  // ── Dash (nábojový systém) ──────────────────────────────────────────────
  double  _dashCharges = Balance.dashMaxCharges.toDouble();
  double  _dashLockout = 0;         // minimální rozestup dvou dashů
  bool    _dashing     = false;
  double  _dashTimer   = 0;
  double  _dashSpeed   = 0;
  Vector2 _dashDir     = Vector2.zero();
  // Průjezdový damage (charge dash) — 0 = běžný dash bez dmg
  double  _dashDamage    = 0;
  double  _dashHitRadius = 0;
  final Set<Enemy> _dashHits = {}; // aby charge dash nezasáhl týž cíl vícekrát
  bool    _spaceWasDown = false;

  // ATP / special ability
  double _atp        = Balance.atpMax;
  bool   _eWasDown   = false;
  double get atp     => _atp;
  double get atpNorm => _atp / Balance.atpMax;

  /// Voláno při použití zánětlivé schopnosti — FeverController.onAbility()
  AbilityCallback? onAbilityUsed;

  // Auto-aim / primary weapon
  double _fireCooldown  = 0;
  double _burstCooldown = 0; // vzplanutí neutrofila

  // Veškerý outgoing damage jde přes resolver — horečka buffuje dmg i kadenci
  final CombatResolver _resolver = CombatResolver();

  /// Aktuální stav horečky — nastavuje ImmunoGame v onLoad
  FeverSnapshot Function()? feverGetter;

  /// In-run upgrady (receptory/cytokiny) — nastavuje ImmunoGame v onLoad
  UpgradeController? upgrades;

  /// Přímé zvýšení horečky (pyrogen za výstřel) — FeverController.riseBy
  void Function(double amount)? onFeverRise;

  /// Voláno při startu dashe (SFX)
  void Function()? onDash;

  /// Dvojitý švih a švih tam a zpět, když se opravdu provedly (návod).
  void Function()? onChargeDash;
  void Function()? onFlickBack;

  /// Dosah, ze kterého k hráči připlouvá ATP.
  double get pickupMagnetRadius =>
      Balance.pickupMagnetRadius * (upgrades?.pickupMagnetMulti ?? 1.0);

  int get _maxDashCharges =>
      Balance.dashMaxCharges + (upgrades?.extraDashCharges ?? 0);

  static const _neutralFever = FeverSnapshot(
    tempC:         Balance.feverMin,
    normalized:    0.0,
    zone:          FeverZone.normal,
    atkSpeedMulti: Balance.feverAtkSpeedMin,
  );

  FeverSnapshot get _fever => feverGetter?.call() ?? _neutralFever;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(CircleHitbox(radius: Balance.playerRadius, position: size / 2, anchor: Anchor.center));
    await _loadSprite();
    _publishCharges();
  }

  Future<void> _loadSprite() async {
    final id     = _hero.id;
    final sprite = await SwimSprite.icon(
      GameIcons.hero(id),
      height: switch (id) {
        HeroId.macrophage => Balance.playerSpriteHeight,
        HeroId.neutrophil => Balance.neutrophilSpriteHeight,
      },
      center: size / 2,
    );
    if (id != _hero.id) return _loadSprite(); // mezitím se postava změnila
    _sprite?.removeFromParent();
    add(_sprite = sprite);
  }

  @override
  void update(double dt) {
    super.update(dt);

    _updateTimers(dt);
    _processActions();     // gesta + klávesnicové edge-triggery → dash/combos
    _updateDashMotion(dt); // posun probíhajícího dashe (+ průjezdový dmg)

    if (!_dashing) {
      final move = _movementVector();
      if (move.length2 > 0) position += move * dt;
    }

    _tryFire(dt);
    _clampToArena();
  }

  // ─── Pohyb ────────────────────────────────────────────────────────────────

  /// Klávesnice (plný pohyb) má přednost, jinak drift (pomalé doladění, mobil).
  Vector2 _movementVector() {
    final kb = controller.keyboardVector;
    if (kb.length2 > 0) {
      return kb.normalized() * (Balance.playerSpeed * _hero.speedMulti);
    }

    final drift = controller.driftDelta;
    if (drift.length2 > 0) {
      final mag = drift.length.clamp(0.0, 1.0);
      return drift.normalized() * (Balance.driftSpeed * _hero.speedMulti * mag);
    }
    return Vector2.zero();
  }

  // ─── Akce (dash / combos) ──────────────────────────────────────────────────

  void _processActions() {
    // Gesta z overlaye
    for (final a in controller.drainActions()) {
      switch (a.kind) {
        case PlayerActionKind.dash:
          _tryDash(a.dir ?? controller.aimDirection);
        case PlayerActionKind.chargeDash:
          _tryChargeDash(a.dir ?? controller.aimDirection);
        case PlayerActionKind.juke:
          _tryFlickBack();
        case PlayerActionKind.aoe:
          _tryCircle();
      }
    }

    // Desktop klávesnice: Space = dash, E = AoE nova
    final keys = HardwareKeyboard.instance.logicalKeysPressed;

    final spaceDown = keys.contains(LogicalKeyboardKey.space);
    if (spaceDown && !_spaceWasDown) _tryDash(controller.aimDirection);
    _spaceWasDown = spaceDown;

    final eDown = keys.contains(LogicalKeyboardKey.keyE);
    if (eDown && !_eWasDown) _tryCircle();
    _eWasDown = eDown;
  }

  void _tryDash(Vector2 dir) {
    if (_dashing || _dashLockout > 0) return;
    if (_dashCharges < 1) return;
    _spendCharges(1);
    _startDash(
      dir:       dir,
      speed:     Balance.dashSpeed,
      duration:  Balance.dashDuration,
      iframes:   Balance.dashIframes,
    );
  }

  void _tryChargeDash(Vector2 dir) {
    if (_dashing || _dashLockout > 0) return;
    if (_dashCharges < Balance.chargeDashCost) {
      _tryDash(dir); // málo nábojů → aspoň běžný dash
      return;
    }
    _spendCharges(Balance.chargeDashCost);
    _startDash(
      dir:       dir,
      speed:     Balance.chargeDashSpeed,
      duration:  Balance.chargeDashDuration,
      iframes:   Balance.chargeDashIframes,
      damage:    Balance.chargeDashDamage,
      hitRadius: Balance.chargeDashHitRadius,
    );
    onChargeDash?.call();
  }

  void _startDash({
    required Vector2 dir,
    required double speed,
    required double duration,
    required double iframes,
    double damage    = 0,
    double hitRadius = 0,
  }) {
    _dashDir           = dir.length2 > 0 ? dir.normalized() : Vector2(0, -1);
    _dashing           = true;
    _dashTimer         = duration;
    _dashSpeed         = speed;
    _dashDamage        = damage;
    _dashHitRadius     = hitRadius;
    _dashLockout       = Balance.dashInputLockout;
    _invulnerableTimer = max(_invulnerableTimer, iframes);
    _dashHits.clear();
    onDash?.call();
  }

  void _updateDashMotion(double dt) {
    if (!_dashing) return;
    _dashTimer -= dt;
    position += _dashDir * _dashSpeed * dt;

    if (_dashDamage > 0) _applyDashPassThrough();

    if (_dashTimer <= 0) {
      _dashing    = false;
      _dashDamage = 0;
    }
  }

  /// Charge dash: zásah nepřátel v dosahu při průjezdu (každý jen jednou).
  void _applyDashPassThrough() {
    final enemies = parent?.children.whereType<Enemy>();
    if (enemies == null) return;
    final r2    = _dashHitRadius * _dashHitRadius;
    final fever = _fever;
    for (final e in enemies) {
      if (e.isDead || _dashHits.contains(e)) continue;
      if ((e.position - position).length2 <= r2) {
        _dashHits.add(e);
        final hit = _resolver.resolveHit(
          Attacker(
            baseDamage: _dashDamage * _vsBonus(e),
            type:       DamageType.kinetic,
          ),
          Target(currentHp: e.hp, maxHp: e.archetype.maxHp),
          fever,
        );
        e.takeDamage(hit.amount.round(), hitDir: _dashDir);
      }
    }
  }

  void _tryFlickBack() => switch (_hero.flickBack) {
        HeroReturn.pulse => _tryJuke(),
        HeroReturn.net   => _tryNet(),
      };

  void _tryCircle() => switch (_hero.circle) {
        HeroCircle.nova  => _tryAoe(),
        HeroCircle.burst => _tryBurst(),
      };

  /// Síť (NET) na místě, kde hráč je; platí se ATP jako jiný speciální útok.
  void _tryNet() {
    if (!_spendAtp(Balance.netAtpCost)) return;
    onFlickBack?.call();
    parent?.add(NetZone(center: position.clone()));
  }

  /// Vzplanutí: zraní všechny kolem a stojí vlastní zdraví. Poslední zdraví
  /// nevezme, hráč se jím nemůže zabít.
  void _tryBurst() {
    if (_burstCooldown > 0 || _hp <= Balance.burstHpCost) return;
    _burstCooldown = Balance.burstCooldown;
    drainHp(Balance.burstHpCost);
    onAbilityUsed?.call();
    parent?.add(PulseRing(
      center:   position.clone(),
      radius:   Balance.burstRadius,
      color:    Balance.burstColor,
      lifetime: Balance.burstFxLifetime,
    ));
    _hitAround(
      radius: Balance.burstRadius,
      damage: Balance.burstDamage * (upgrades?.damageMulti ?? 1.0),
      type:   DamageType.inflammatory,
      applyOnHit: upgrades?.onHitStatuses ?? const [],
    );
  }

  bool _spendAtp(double base) {
    final cost = base * (upgrades?.atpCostMulti ?? 1.0);
    if (_atp < cost) return false;
    _atp -= cost;
    return true;
  }

  void _tryJuke() {
    if (_dashCharges < Balance.jukeCost) return;
    _spendCharges(Balance.jukeCost);
    _invulnerableTimer = max(_invulnerableTimer, Balance.jukeIframes);
    onFlickBack?.call();
    // Bez kruhu by hráč nepoznal, že se něco stalo.
    parent?.add(PulseRing(
      center:   position.clone(),
      radius:   Balance.jukePulseRadius,
      color:    Balance.jukeColor,
      lifetime: Balance.jukeFxLifetime,
    ));

    // Odrazová pulzace: knockback + malý dmg okolním nepřátelům
    _hitAround(
      radius: Balance.jukePulseRadius,
      damage: Balance.jukePulseDamage.toDouble(),
      type:   DamageType.kinetic,
    );
  }

  /// Zásah všech nepřátel v okruhu. Zesiluje ho karta NADPH (vzplanutí).
  void _hitAround({
    required double     radius,
    required double     damage,
    required DamageType type,
    List<StatusEffect>  applyOnHit = const [],
  }) {
    final enemies = parent?.children.whereType<Enemy>();
    if (enemies == null) return;
    final r2    = radius * radius;
    final fever = _fever;
    for (final e in enemies.toList()) {
      if (e.isDead) continue;
      final delta = e.position - position;
      if (delta.length2 <= r2) {
        final hit = _resolver.resolveHit(
          Attacker(
            baseDamage: damage *
                (upgrades?.pulseDamageMulti ?? 1.0) *
                _vsBonus(e),
            type:       type,
          ),
          Target(currentHp: e.hp, maxHp: e.archetype.maxHp),
          fever,
        );
        applyOnHit.forEach(e.applyStatus);
        e.takeDamage(hit.amount.round(), hitDir: delta);
      }
    }
  }

  void _tryAoe() {
    if (!_spendAtp(Balance.atpSpecialCost)) return;
    onAbilityUsed?.call();
    _fireRadialNova();
  }

  void _spendCharges(int n) {
    _dashCharges = (_dashCharges - n).clamp(0.0, _maxDashCharges.toDouble());
    _publishCharges();
  }

  int _lastPublishedCharges = -1;
  void _publishCharges() {
    final c = _dashCharges.floor();
    if (c != _lastPublishedCharges) {
      _lastPublishedCharges = c;
      controller.dashCharges.value = c;
    }
  }

  // ─── Damage ──────────────────────────────────────────────────────────────

  /// Jen pro screenshoty obchodů (nastavuje ImmunoGame.debugImmortal).
  bool debugImmortal = false;

  void takeDamage(int amount) {
    if (debugImmortal || isInvulnerable || isDead) return;
    final taken = (amount * (upgrades?.damageTakenMulti ?? 1.0)).round();
    _hp = (_hp - taken).clamp(0, maxHp);
    _invulnerableTimer = max(_invulnerableTimer, Balance.hitInvulnerability);
  }

  /// Ztráta zdraví, která není zásah (horečka): neporazitelnost ji nezastaví
  /// a sama žádnou nedává. Vrátí true, když hráče zabila.
  bool drainHp(int amount) {
    if (debugImmortal || isDead || amount <= 0) return false;
    _hp = (_hp - amount).clamp(0, maxHp);
    return isDead;
  }

  void heal(int amount) {
    if (isDead) return; // poslední nepřítel a hráč mohou padnout naráz
    _hp = (_hp + amount).clamp(0, maxHp);
  }

  /// Přičti ATP z dropu (pickup).
  void gainAtp(double amount) {
    _atp = (_atp + amount).clamp(0, Balance.atpMax);
  }

  void reset() {
    _hp                = maxHp;
    _invulnerableTimer = 0;
    _dashing           = false;
    _dashTimer         = 0;
    _dashDamage        = 0;
    _dashLockout       = 0;
    _dashCharges       = _maxDashCharges.toDouble();
    _dashHits.clear();
    _fireCooldown      = 0;
    _burstCooldown     = 0;
    _atp               = Balance.atpMax;
    _publishCharges();
  }

  // ─── Internal ────────────────────────────────────────────────────────────

  void _updateTimers(double dt) {
    if (_invulnerableTimer > 0) _invulnerableTimer -= dt;
    if (_dashLockout > 0)       _dashLockout       -= dt;
    if (_fireCooldown > 0)      _fireCooldown      -= dt;
    if (_burstCooldown > 0)     _burstCooldown     -= dt;
    if (_atp < Balance.atpMax) {
      _atp = (_atp + Balance.atpRegen * dt).clamp(0, Balance.atpMax);
    }
    if (_dashCharges < _maxDashCharges) {
      _dashCharges = (_dashCharges + dt / Balance.dashChargeRegenTime)
          .clamp(0.0, _maxDashCharges.toDouble());
      _publishCharges();
    }
  }

  void _tryFire(double dt) {
    if (_fireCooldown > 0) return;

    final enemies = parent?.children.whereType<Enemy>().toList();
    if (enemies == null || enemies.isEmpty) return;

    Enemy? nearest;
    double nearestDist = _hero.attackRange;
    for (final e in enemies) {
      if (e.isDead) continue;
      final d = (e.position - position).length;
      if (d < nearestDist) {
        nearestDist = d;
        nearest = e;
      }
    }
    if (nearest == null) return;

    final fever = _fever;
    _fireCooldown = _resolver.fireIntervalFor(
        _hero.attackRate * (upgrades?.fireRateMulti ?? 1.0), fever);

    final hit = _resolver.resolveHit(
      Attacker(
        baseDamage: _hero.attackDamage *
            (upgrades?.damageMulti ?? 1.0) *
            _vsBonus(nearest),
        type:       DamageType.kinetic,
      ),
      Target(currentHp: nearest.hp, maxHp: nearest.archetype.maxHp),
      fever,
    );

    switch (_hero.attack) {
      case HeroAttack.shot:
        _shoot(nearest, hit);
      case HeroAttack.bite:
        _bite(nearest, hit);
    }

    // Pyrogen: každý útok přitopí (risk/reward). Rychlejší postava topí za
    // sekundu stejně, ne víc.
    final feverPerShot = (upgrades?.feverPerShot ?? 0.0) *
        (Balance.primaryFireRate / _hero.attackRate);
    if (feverPerShot > 0) onFeverRise?.call(feverPerShot);
  }

  void _bite(Enemy target, DamageResult hit) {
    final delta = target.position - position;
    // Status před dmg, stejně jako u střely.
    for (final effect in upgrades?.onHitStatuses ?? const <StatusEffect>[]) {
      target.applyStatus(effect);
    }
    parent?.add(PulseRing(
      center:   target.position.clone(),
      radius:   Balance.biteFxRadius,
      color:    hit.isCritical ? Balance.projectileCritColor : Balance.biteColor,
      lifetime: Balance.biteFxLifetime,
    ));
    target.takeDamage(hit.amount.round(), hitDir: delta);
  }

  void _shoot(Enemy target, DamageResult hit) {
    final dir  = (target.position - position).normalized();
    final proj = Projectile(
      velocity:   dir * Balance.projectileSpeed,
      damage:     hit.amount,
      color:      hit.isCritical
          ? Balance.projectileCritColor
          : Balance.projectileColor,
      applyOnHit: upgrades?.onHitStatuses ?? const [],
    )..position = position.clone();
    parent?.add(proj);
  }

  /// Radiální nova — projektily rovnoměrně po celém kruhu (kruhové gesto / E).
  void _fireRadialNova() {
    // Cíl neznáme předem — resolver Target v matematice nepoužívá
    final hit = _resolver.resolveHit(
      Attacker(
        baseDamage: Balance.specialDamage * (upgrades?.damageMulti ?? 1.0),
        type:       DamageType.inflammatory,
      ),
      const Target(currentHp: 1, maxHp: 1),
      _fever,
    );
    final count = Balance.aoeNovaCount;
    for (var i = 0; i < count; i++) {
      final angle = (i / count) * 2 * pi;
      final dir   = Vector2(cos(angle), sin(angle));
      parent?.add(
        Projectile(
          velocity:   dir * Balance.specialSpeed,
          damage:     hit.amount,
          radius:     Balance.specialRadius,
          color:      const Color(0xFF3498DB),
          lifetime:   Balance.specialLifetime,
          applyOnHit: upgrades?.onHitStatuses ?? const [],
        )..position = position.clone(),
      );
    }
  }

  void _clampToArena() {
    final r = Balance.playerRadius;
    position.x = position.x.clamp(r, Balance.arenaWidth  - r);
    position.y = position.y.clamp(r, Balance.arenaHeight - r);
  }
}
