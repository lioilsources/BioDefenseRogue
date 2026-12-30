import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

import '../../../config/balance.dart';

/// Střed nejbližší ze čtyř bran v půlkách stran arény.
Vector2 nearestGate(Vector2 from) {
  const w = Balance.arenaWidth, h = Balance.arenaHeight;
  return [
    Vector2(w / 2, 0), Vector2(w / 2, h), Vector2(0, h / 2), Vector2(w, h / 2),
  ].reduce((a, b) =>
      a.distanceToSquared(from) <= b.distanceToSquared(from) ? a : b);
}

/// Šipka u hráče k nejbližší bráně. Aréna je mnohem větší než displej
/// telefonu, bez ní brána po vyčištění místnosti není vidět.
class GatePointer extends PositionComponent {
  GatePointer({
    required this.playerPosition,
    required this.active,
    required Vector2 center,
  }) : super(position: center);

  final Vector2 Function() playerPosition;
  final bool Function()    active;

  static final _paint = Paint()..color = Balance.gatePointerColor;
  static final _shape = () {
    const s = Balance.gatePointerSize;
    return Path()
      ..moveTo(s, 0)
      ..lineTo(-s * 0.7, -s * 0.8)
      ..lineTo(-s * 0.3, 0)
      ..lineTo(-s * 0.7, s * 0.8)
      ..close();
  }();

  double _t = 0;

  @override
  void update(double dt) {
    super.update(dt);
    _t += dt;
  }

  @override
  void render(Canvas canvas) {
    if (!active()) return;
    final from  = playerPosition();
    final delta = nearestGate(from) - from;
    final pulse = sin(_t * 2 * pi * Balance.gatePointerPulseHz) *
        Balance.gatePointerPulse;
    canvas
      ..save()
      ..rotate(atan2(delta.y, delta.x))
      ..translate(Balance.gatePointerDistance + pulse, 0)
      ..drawPath(_shape, _paint)
      ..restore();
  }
}
