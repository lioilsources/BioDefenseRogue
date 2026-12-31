import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

import '../../../config/balance.dart';
import '../../../domain/enemy_archetype.dart';
import '../../../domain/status_effects.dart';
import '../particle_burst.dart';
import '../swim_sprite.dart';

abstract class Enemy extends CircleComponent with CollisionCallbacks {
  Enemy({required this.archetype})
      : super(
          radius: archetype.radius,
          anchor: Anchor.center,
          paint:  Paint()..color = const Color(0x00000000),
        );

  final EnemyArchetype archetype;
  late int _hp;

  // Knockback
  Vector2 _knockVelocity = Vector2.zero();

  // Status efekty (opsonized, slowed, …)
  final List<ActiveStatus> _statuses = [];

  static final Paint _opsonizedPaint = Paint()
    ..color = Balance.opsonizedRingColor
    ..style = PaintingStyle.stroke
    ..strokeWidth = 2.5;

  // Callbacks
  void Function()? onHitCallback;
  // Volaný při přirozené smrti — pool.release() nebo removeFromParent()
  void Function()? onDeath;
  // Volaný při smrti PŘED onDeath — drop ATP na pozici
  void Function(Vector2 pos, EnemyArchetype archetype)? onDrop;

  /// Nově aplikovaný status (ne obnovení trvání) — pro LoreEncounters.
  void Function(StatusEffect effect)? onStatusApplied;

  bool _componentsLoaded = false;

  /// Poloměr vizuálu: kroužek opsonizace se kreslí vně spritu, jinak by ho
  /// sprite (dítě, kreslí se až po rodiči) zakryl.
  late double _visualRadius = archetype.radius;

  /// Přidá ikonu jako sprite a přizpůsobí jí kroužek statusu.
  Future<SwimSprite> addIcon(String id, double height) async {
    final sprite = await SwimSprite.icon(id, height: height, center: size / 2);
    add(sprite);
    _visualRadius = height / 2;
    return sprite;
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _hp = archetype.maxHp;
    if (!_componentsLoaded) {
      _componentsLoaded = true;
      add(CircleHitbox(radius: archetype.radius, position: size / 2, anchor: Anchor.center));
    }
  }

  void resetEnemy() {
    _hp             = archetype.maxHp;
    _knockVelocity  = Vector2.zero();
    _statuses.clear();
    onHitCallback   = null;
    onDeath         = null;
    onDrop          = null;
    onStatusApplied = null;
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (hasStatus(StatusEffect.trapped)) {
      _knockVelocity.setZero(); // síť zastaví i odhozeného
    } else if (_knockVelocity.length2 > 1.0) {
      position += _knockVelocity * dt;
      _knockVelocity *= (1.0 - Balance.knockbackDecay * dt).clamp(0.0, 1.0);
    }
    // Odtikej trvání statusů
    for (final s in _statuses) {
      s.duration -= dt;
    }
    _statuses.removeWhere((s) => s.duration <= 0);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    if (hasStatus(StatusEffect.opsonized)) {
      canvas.drawCircle(
        Offset(size.x / 2, size.y / 2),
        _visualRadius + 4,
        _opsonizedPaint,
      );
    }
  }

  bool get isDead => _hp <= 0;
  int  get hp     => _hp;

  bool hasStatus(StatusEffect effect) =>
      _statuses.any((s) => s.effect == effect);

  /// Multiplikátor rychlosti pohybu podle statusů (slowed).
  double get statusSpeedMulti => speedMultiOf(_statuses);

  /// Boss je na síť (NET) moc velký.
  bool get canBeTrapped => true;

  void clearStatuses() => _statuses.clear();

  /// Aplikuj status — reaplikace obnoví trvání.
  void applyStatus(StatusEffect effect) {
    final duration = statusBaseDuration(effect);
    if (duration <= 0) return;
    if (effect == StatusEffect.trapped && !canBeTrapped) return;
    for (final s in _statuses) {
      if (s.effect == effect) {
        s.duration = duration;
        return;
      }
    }
    _statuses.add(ActiveStatus(effect: effect, duration: duration));
    onStatusApplied?.call(effect);
  }

  void _spawnParticles(bool death) {
    final burst = ParticleBurst(
      origin:   position.clone(),
      count:    death ? Balance.deathParticleCount : Balance.hitParticleCount,
      baseColor: death
          ? const Color(0xFFE74C3C)   // červená při smrti
          : const Color(0xFFF39C12),  // oranžová při hitu
      speedMul: death ? 1.4 : 0.7,
    );
    parent?.add(burst);
  }

  void takeDamage(int amount, {Vector2? hitDir}) {
    if (isDead) return;
    final effective = (amount * damageTakenMultiOf(_statuses)).round();
    _hp = (_hp - effective).clamp(0, archetype.maxHp);
    if (hitDir != null) {
      _knockVelocity = hitDir.normalized() *
          Balance.knockbackImpulse * (1.0 - archetype.knockbackResist);
    }
    onHitCallback?.call();
    _spawnParticles(isDead);
    if (isDead) {
      onDrop?.call(position.clone(), archetype);
      onDrop = null;
      final cb = onDeath;
      onDeath = null;
      cb != null ? cb() : removeFromParent();
    }
  }
}
