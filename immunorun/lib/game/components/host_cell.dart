import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

import '../../config/balance.dart';

/// Zdravá buňka plicní výstelky. Hráč ji nezraní; virus se v ní množí.
class HostCell extends PositionComponent {
  HostCell({required Vector2 center})
      : super(position: center, priority: -1); // pod nepřáteli i hráčem

  /// Virus už je uvnitř — buňku nahradí InfectedCell.
  bool infected = false;

  @override
  void render(Canvas canvas) => drawHostCell(canvas, Offset.zero);
}

final _fill    = Paint();
final _outline = Paint()
  ..style       = PaintingStyle.stroke
  ..strokeWidth = 3;

/// Buňka s jádrem; [sickness] 0..1 ji přebarví ze zdravé na nakaženou.
void drawHostCell(Canvas canvas, Offset center, {double sickness = 0}) {
  final color = Color.lerp(
      Balance.hostCellColor, Balance.infectedCellColor, sickness)!;
  const r = Balance.hostCellRadius;
  canvas
    ..drawCircle(center, r, _fill..color = color.withValues(alpha: 0.35))
    ..drawCircle(center, r, _outline..color = color.withValues(alpha: 0.9))
    ..drawCircle(center, r * 0.38, _fill..color = color.withValues(alpha: 0.7));
}
