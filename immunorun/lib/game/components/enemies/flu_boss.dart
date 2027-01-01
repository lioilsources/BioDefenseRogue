import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

import '../../../config/balance.dart';
import '../../../domain/enemy_archetype.dart';
import '../player/player.dart';
import '../pulse_ring.dart';
import '../swim_sprite.dart';
import 'enemy.dart';
import 'mini_boss.dart' show BossProjectile;

/// Obří chřipkový virus. Na rozdíl od stafylokoka neobíhá a nemíří: pluje za
/// hráčem a jednou za čas změní povrch (antigenní drift). Tím setřese značky,
/// chvíli je skoro nezranitelný a vypustí kruh částic, kterým se dá proplout.
/// Změna končí výbojem do okolí: kruh kolem bosse ukazuje, odkud ucouvnout.
/// Pod polovinou zdraví mění povrch častěji a pučí z něj viry.
class FluBoss extends Enemy {
  FluBoss({
    required this.player,
    required this.onPlayerContact,
    required this.onBud,
  }) : super(archetype: fluBossArchetype);

  final Player player;
  final void Function() onPlayerContact;
  /// Z povrchu pučí nový virus na daném místě.
  final void Function(Vector2 position) onBud;

  /// Přechod do druhé fáze (zvuk, vibrace).
  void Function()? onPhaseShift;

  late final SwimSprite _body;
  late final Sprite     _phase2Sprite;
  int    _phase        = 1;
  int    _coat         = 0;
  double _driftTimer   = Balance.fluFirstDrift;
  double _disguise     = 0;
  double _contactTimer = 0;
  double _echo         = 0; // do druhého kruhu; 0 = žádný nečeká

  bool get disguised => _disguise > 0;
  int  get phase     => _phase;

  @override
  bool get canBeTrapped => false;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    _body         = await addIcon(GameIcons.fluBoss, Balance.fluBossSpriteHeight);
    _phase2Sprite = await Sprite.load(GameIcons.path(GameIcons.fluBossFaze2));
  }

  @override
  void takeDamage(int amount, {Vector2? hitDir}) => super.takeDamage(
        disguised ? (amount * Balance.fluDisguiseDamageMulti).round() : amount,
        hitDir: hitDir,
      );

  @override
  void update(double dt) {
    super.update(dt);
    if (isDead) return;

    if (_phase == 1 && hp <= archetype.maxHp * Balance.bossPhase2HpFraction) {
      _phase      = 2;
      _driftTimer = 0;
      _body.sprite = _phase2Sprite;
      onPhaseShift?.call();
    }

    if (_disguise > 0) {
      _disguise -= dt;
      if (_disguise <= 0) _shock();
    }
    if (_echo > 0) {
      _echo -= dt;
      if (_echo <= 0) _ring(_aim);
    }
    _driftTimer -= dt;
    if (_driftTimer <= 0) _drift();

    final dir = player.position - position;
    if (dir.length2 > 1.0) {
      final speed = archetype.speed *
          (_phase == 2 ? Balance.fluPhase2SpeedMulti : 1.0);
      position += dir.normalized() * speed * statusSpeedMulti * dt;
    }

    if (dir.length < archetype.radius + Balance.playerRadius) {
      _contactTimer -= dt;
      if (_contactTimer <= 0) {
        _contactTimer = Balance.tankContactInterval;
        player.takeDamage(archetype.contactDamage.round());
        onPlayerContact();
      }
    } else {
      _contactTimer = 0;
    }
  }

  void _shock() {
    _body.opacity = 1;
    parent?.add(PulseRing(
      center:   position.clone(),
      radius:   Balance.fluShockRadius,
      color:    Balance.fluCoatColors[_coat],
      lifetime: Balance.burstFxLifetime,
    ));
    if (position.distanceTo(player.position) <
        Balance.fluShockRadius + Balance.playerRadius) {
      player.takeDamage(Balance.fluShockDamage.round());
      onPlayerContact();
    }
  }

  @override
  void render(Canvas canvas) {
    if (disguised) {
      // Dosah výboje; čím blíž je, tím výraznější.
      final t = 1 - _disguise / Balance.fluDisguiseDuration;
      canvas.drawCircle(
        Offset(size.x / 2, size.y / 2),
        Balance.fluShockRadius,
        _warning..color = Balance.fluCoatColors[_coat]
            .withValues(alpha: 0.25 + 0.65 * t),
      );
    }
    super.render(canvas);
  }

  final Paint _warning = Paint()
    ..style       = PaintingStyle.stroke
    ..strokeWidth = 3;

  void _drift() {
    _driftTimer = _phase == 1
        ? Balance.fluDriftInterval
        : Balance.fluPhase2DriftInterval;
    _disguise = Balance.fluDisguiseDuration;
    clearStatuses(); // protilátky na starý povrch nepasují
    _coat = (_coat + 1) % Balance.fluCoatColors.length;
    _body
      ..paint.colorFilter =
          ColorFilter.mode(Balance.fluCoatColors[_coat], BlendMode.modulate)
      ..opacity = Balance.fluDisguiseOpacity;
    parent?.add(PulseRing(
      center:   position.clone(),
      radius:   Balance.fluDriftRingRadius,
      color:    Balance.fluCoatColors[_coat],
      lifetime: Balance.burstFxLifetime,
    ));

    // První kruh má hráče v mezeře: kdo stojí dost daleko, toho mine. Ve druhé
    // fázi jde hned po něm druhý přímo do mezer, takže se musí uhnout.
    final base = _aim + pi / Balance.fluRingCount;
    _ring(base);

    if (_phase == 2) {
      _echo = Balance.fluRingEchoDelay;
      for (var i = 0; i < Balance.fluBudCount; i++) {
        final a = base + i * 2 * pi / Balance.fluBudCount;
        onBud(position + Vector2(cos(a), sin(a)) * (archetype.radius + 20));
      }
    }
  }

  double get _aim =>
      atan2(player.position.y - position.y, player.position.x - position.x);

  void _ring(double base) {
    for (var i = 0; i < Balance.fluRingCount; i++) {
      final a   = base + i * 2 * pi / Balance.fluRingCount;
      final dir = Vector2(cos(a), sin(a));
      parent?.add(BossProjectile(
        velocity:        dir * Balance.fluRingSpeed,
        player:          player,
        onPlayerContact: onPlayerContact,
      )..position = position + dir * archetype.radius);
    }
  }
}
