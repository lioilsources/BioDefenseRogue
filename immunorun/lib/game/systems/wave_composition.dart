// Čistý Dart — složení vlny podle typu místnosti a obtížnosti.

import '../../config/balance.dart';
import '../../domain/biome.dart';
import '../../domain/room_type.dart';

typedef WaveComposition = ({int swarmers, int tanks, int viruses});

/// Kolik vln má místnost; brána se otevře až po poslední.
int wavesInRoom(RoomType type) => switch (type) {
      RoomType.combat || RoomType.elite  => Balance.combatWavesPerRoom,
      RoomType.treasure || RoomType.boss => 1,
    };

/// [wave] = pořadí vlny v místnosti od 1; další vlny jsou o něco větší.
WaveComposition composeWave({
  required RoomType roomType,
  required int difficulty,
  int wave = 1,
  BiomeDef biome = epitheliumBiome,
}) {
  // Boss a treasure vlny nespawní řadové nepřátele
  if (roomType == RoomType.boss || roomType == RoomType.treasure) {
    return (swarmers: 0, tanks: 0, viruses: 0);
  }

  final elite = roomType == RoomType.elite;
  final base  = Balance.waveBaseEnemies + difficulty * Balance.waveEnemiesPerWave +
      (wave - 1) * Balance.waveExtraEnemies;
  final total = (base * (elite ? Balance.eliteEnemyMultiplier : 1.0))
      .round()
      .clamp(1, Balance.maxActiveEnemies);

  var tanks = 0;
  if (biome.tanks && difficulty >= Balance.tankStartDifficulty) {
    tanks = (difficulty - Balance.tankStartDifficulty + 1 + (elite ? 1 : 0))
        .clamp(0, Balance.tankMaxPerWave);
  }

  // Tank "váží" víc swarmer slotů — celková síla vlny zůstává srovnatelná
  final small = (total - tanks * Balance.tankSwarmerWeight)
      .clamp(1, Balance.maxActiveEnemies);

  final viruses = (small * biome.virusShareAt(difficulty)).round();

  return (swarmers: small - viruses, tanks: tanks, viruses: viruses);
}
