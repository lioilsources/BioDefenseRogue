import '../../../config/balance.dart';
import '../../../domain/enemy_archetype.dart';
import '../host_cell.dart';
import '../player/player.dart';
import '../swim_sprite.dart';
import 'enemy.dart';

/// Chřipkový virus: míří na to, co je blíž, na hráče, nebo na zdravou buňku.
/// Do buňky vklouzne a za chvíli z ní vylezou další (InfectedCell).
class Virus extends Enemy {
  Virus({
    required this.player,
    required this.onPlayerContact,
    required this.onInfect,
  }) : super(archetype: virusArchetype);

  final Player player;
  final void Function() onPlayerContact;
  /// Virus vnikl do buňky; z buňky udělá nakaženou WaveController.
  final void Function(HostCell cell) onInfect;

  double _contactTimer = 0;

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    await addIcon(GameIcons.virus, Balance.virusSpriteHeight);
  }

  HostCell? _nearestCell() {
    HostCell? best;
    var bestDist = position.distanceToSquared(player.position);
    for (final c in parent!.children.whereType<HostCell>()) {
      if (c.infected) continue;
      final d = position.distanceToSquared(c.position);
      if (d < bestDist) {
        best     = c;
        bestDist = d;
      }
    }
    return best;
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (isDead) return;

    final cell = _nearestCell();
    final dir  = (cell?.position ?? player.position) - position;
    if (dir.length2 > 1.0) {
      position += dir.normalized() * archetype.speed * statusSpeedMulti * dt;
    }
    if (cell != null &&
        position.distanceTo(cell.position) < Balance.hostCellRadius) {
      cell.infected = true;
      removeFromParent(); // zmizí v buňce, není to smrt: bez ATP
      onInfect(cell);
      return;
    }

    if (position.distanceTo(player.position) <
        archetype.radius + Balance.playerRadius) {
      _contactTimer -= dt;
      if (_contactTimer <= 0) {
        _contactTimer = Balance.swarmerContactInterval;
        player.takeDamage(archetype.contactDamage.round());
        onPlayerContact();
      }
    } else {
      _contactTimer = 0;
    }
  }
}
