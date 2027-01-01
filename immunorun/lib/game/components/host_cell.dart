import 'package:flame/components.dart';

import '../../config/balance.dart';
import 'swim_sprite.dart';

/// Zdravá buňka plicní výstelky. Hráč ji nezraní; virus se v ní množí.
class HostCell extends PositionComponent {
  HostCell({required Vector2 center})
      : super(position: center, priority: -1); // pod nepřáteli i hráčem

  /// Virus už je uvnitř — buňku nahradí InfectedCell.
  bool infected = false;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    add(await SwimSprite.icon(
      GameIcons.hostCell,
      height: Balance.hostCellSpriteHeight,
      center: Vector2.zero(),
    ));
  }
}
