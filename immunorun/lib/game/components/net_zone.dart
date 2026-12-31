import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

import '../../config/balance.dart';
import '../../domain/status_effects.dart';
import 'enemies/enemy.dart';

/// Síť z DNA (NET): kdo je uvnitř, nehne se, dokud síť vydrží.
class NetZone extends PositionComponent {
  NetZone({required Vector2 center}) : super(position: center);

  double _life = Balance.netDuration;

  final Paint _fill = Paint();
  final Paint _line = Paint()
    ..style       = PaintingStyle.stroke
    ..strokeWidth = 2;

  @override
  void update(double dt) {
    _life -= dt;
    if (_life <= 0) {
      removeFromParent();
      return;
    }
    const r2 = Balance.netRadius * Balance.netRadius;
    for (final e in parent!.children.whereType<Enemy>()) {
      if (e.isDead) continue;
      if ((e.position - position).length2 <= r2) {
        e.applyStatus(StatusEffect.trapped);
      }
    }
  }

  @override
  void render(Canvas canvas) {
    // Poslední vteřinu síť mizí.
    final a = _life.clamp(0.0, 1.0);
    _fill.color = Balance.netColor.withValues(alpha: 0.12 * a);
    _line.color = Balance.netColor.withValues(alpha: 0.65 * a);
    const r = Balance.netRadius;
    canvas.drawCircle(Offset.zero, r, _fill);
    for (var ring = 1; ring <= _rings; ring++) {
      canvas.drawCircle(Offset.zero, r * ring / _rings, _line);
    }
    for (var i = 0; i < _spokes; i++) {
      final angle = i * 2 * pi / _spokes;
      canvas.drawLine(Offset.zero, Offset(cos(angle), sin(angle)) * r, _line);
    }
  }

  static const _rings  = 3;
  static const _spokes = 9;
}
