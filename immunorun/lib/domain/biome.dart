// Čistý Dart — bez Flame importů.
// Prostředí runu jako data. Kůže = původní hra; mapa místností, počet vln
// a horečka jsou společné, biom mění jen to, co je tady.

import 'dart:ui' show Color;

import '../config/balance.dart';
import 'enemy_archetype.dart';

enum BiomeId { epithelium, lung }

class BiomeDef {
  const BiomeDef({
    required this.id,
    required this.boss,
    required this.virusShare,
    required this.tanks,
    required this.hostCells,
    required this.ground,
    required this.border,
    this.tint,
  });

  final BiomeId   id;
  final EnemyType boss;
  /// Podíl virů mezi malými nepřáteli podle čísla místnosti (poslední platí dál).
  final List<double> virusShare;
  final bool      tanks;     // objevuje se biofilm?
  final int       hostCells; // buněk k nakažení na začátku vlny
  final Color     ground;
  final Color     border;
  final Color?    tint;      // odstín textury arény; null = původní zelená

  double virusShareAt(int difficulty) =>
      virusShare[difficulty.clamp(0, virusShare.length - 1)];
}

const epitheliumBiome = BiomeDef(
  id:         BiomeId.epithelium,
  boss:       EnemyType.shooter,
  virusShare: [0],
  tanks:      true,
  hostCells:  0,
  ground:     Balance.epitheliumGround,
  border:     Balance.epitheliumBorder,
);

const lungBiome = BiomeDef(
  id:         BiomeId.lung,
  boss:       EnemyType.fluBoss,
  virusShare: Balance.lungVirusShare,
  tanks:      false,
  hostCells:  Balance.lungHostCells,
  ground:     Balance.lungGround,
  border:     Balance.lungBorder,
  tint:       Balance.lungTint,
);

BiomeDef biomeDef(BiomeId id) => switch (id) {
      BiomeId.epithelium => epitheliumBiome,
      BiomeId.lung       => lungBiome,
    };

/// Uložené jméno → biom; neznámé nebo chybějící = kůže.
BiomeId biomeIdFromName(String? name) =>
    BiomeId.values.asNameMap()[name] ?? BiomeId.epithelium;
