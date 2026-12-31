import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

/// Kruh, který se rychle rozšíří a zmizí (kousnutí, vzplanutí). Jen vizuál.
class PulseRing extends PositionComponent {
  PulseRing({
    required Vector2 center,
    required this.radius,
    required this.color,
    required this.lifetime,
  }) : super(position: center);

  final double radius;
  final Color  color;
  final double lifetime;
  double _t = 0;

  final Paint _fill = Paint();
  final Paint _line = Paint()
    ..style       = PaintingStyle.stroke
    ..strokeWidth = 3;

  @override
  void update(double dt) {
    _t += dt;
    if (_t >= lifetime) removeFromParent();
  }

  @override
  void render(Canvas canvas) {
    final p = (_t / lifetime).clamp(0.0, 1.0);
    _fill.color = color.withValues(alpha: 0.35 * (1 - p));
    _line.color = color.withValues(alpha: 1 - p);
    final r = radius * (0.3 + 0.7 * p);
    canvas
      ..drawCircle(Offset.zero, r, _fill)
      ..drawCircle(Offset.zero, r, _line);
  }
}
