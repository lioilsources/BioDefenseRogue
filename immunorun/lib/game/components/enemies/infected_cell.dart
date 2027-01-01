import 'dart:math';

import 'package:flame/components.dart';

import '../../../config/balance.dart';
import '../../../domain/enemy_archetype.dart';
import '../swim_sprite.dart';
import 'enemy.dart';

/// Nakažená buňka: stojí, sama neútočí. Když ji hráč nestihne zničit,
/// praskne a pustí ven nové viry.
class InfectedCell extends Enemy {
  InfectedCell({required this.onBurst}) : super(archetype: infectedCellArchetype);

  final void Function(InfectedCell cell) onBurst;

  double _age = 0;
  late final SwimSprite _sick;

  /// Jak moc je nákaza vidět: 0,5 hned po vniknutí viru, 1 při prasknutí.
  double get _sickness =>
      (0.5 + _age / Balance.infectedCellBurstTime / 2).clamp(0.0, 1.0);

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    // Nakažená podoba postupně překrývá zdravou.
    await addIcon(GameIcons.hostCell, Balance.hostCellSpriteHeight);
    _sick = await addIcon(GameIcons.infectedCell, Balance.hostCellSpriteHeight);
    _sick.opacity = _sickness;
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (isDead) return;
    _age += dt;
    _sick.opacity = _sickness;
    // Čím blíž prasknutí, tím rychleji buňka tepe.
    final p = (_age / Balance.infectedCellBurstTime).clamp(0.0, 1.0);
    scale = Vector2.all(1 + 0.12 * p * sin(_age * (4 + 10 * p)));
    if (_age < Balance.infectedCellBurstTime) return;
    removeFromParent();
    onBurst(this);
  }
}
