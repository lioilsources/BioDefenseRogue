// Čistý Dart — bez Flutter importů.
// Placené balíčky. ID produktu je v obchodech navždy: jméno v enumu neměnit.

import '../domain/biome.dart';
import '../domain/hero.dart';

enum Pack {
  neutrofil(hero: HeroId.neutrophil),
  plice(biome: BiomeId.lung);

  const Pack({this.hero, this.biome});

  /// Co balíček odemkne: postavu, nebo biom.
  final HeroId?  hero;
  final BiomeId? biome;

  /// Jen malá písmena (pravidlo Google Play), proto slug a ne bundle id.
  String get productId => 'com.ol1n.immunorun.pack.$name';

  static Pack? byProduct(String productId) =>
      values.where((p) => p.productId == productId).firstOrNull;

  static Pack? byHero(HeroId id) =>
      values.where((p) => p.hero == id).firstOrNull;

  static Pack? byBiome(BiomeId id) =>
      values.where((p) => p.biome == id).firstOrNull;
}
