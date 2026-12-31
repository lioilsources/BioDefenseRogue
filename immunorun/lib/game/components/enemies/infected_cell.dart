import 'dart:math';

import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

import '../../../config/balance.dart';
import '../../../domain/enemy_archetype.dart';
import '../host_cell.dart';
import '../swim_sprite.dart';
import 'enemy.dart';

/// Nakažená buňka: stojí, sama neútočí. Když ji hráč nestihne zničit,
/// praskne a pustí ven nové viry.
class InfectedCell extends Enemy {
  InfectedCell({required this.onBurst}) : super(archetype: infectedCellArchetype);

  final void Function(InfectedCell cell) onBurst;

  double _age = 0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    await addIcon(GameIcons.virus, Balance.infectedCellVirusHeight);
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (isDead) return;
    _age += dt;
    // Čím blíž prasknutí, tím rychleji buňka tepe.
    final p = (_age / Balance.infectedCellBurstTime).clamp(0.0, 1.0);
    scale = Vector2.all(1 + 0.12 * p * sin(_age * (4 + 10 * p)));
    if (_age < Balance.infectedCellBurstTime) return;
    removeFromParent();
    onBurst(this);
  }

  @override
  void render(Canvas canvas) {
    drawHostCell(canvas, Offset(size.x / 2, size.y / 2),
        sickness: (0.5 + _age / Balance.infectedCellBurstTime / 2).clamp(0.0, 1.0));
    super.render(canvas);
  }
}
