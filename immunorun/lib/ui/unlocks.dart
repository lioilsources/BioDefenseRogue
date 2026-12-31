import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/biome.dart';
import '../domain/hero.dart';

/// Vývojový build se vším odemčeným: --dart-define=UNLOCK_PAID=true.
/// Release workflow ji nenastavuje.
const _unlockAll = bool.fromEnvironment('UNLOCK_PAID');

/// Jediné místo, které rozhoduje, co z placeného obsahu smí hráč použít.
/// [free] má každý; zbytek odemkne až nákup (zatím žádný není).
class Unlocks<T> extends Notifier<Set<T>> {
  Unlocks({required this.free, required this.all});

  final T       free;
  final List<T> all;

  @override
  Set<T> build() => _unlockAll ? all.toSet() : {free};

  void set(Set<T> unlocked) => state = {free, ...unlocked};
}

/// Postavy: makrofág je zdarma, neutrofil placený.
final heroUnlocksProvider =
    NotifierProvider<Unlocks<HeroId>, Set<HeroId>>(
        () => Unlocks(free: HeroId.macrophage, all: HeroId.values));

/// Biomy: kůže je zdarma, plíce placené.
final biomeUnlocksProvider =
    NotifierProvider<Unlocks<BiomeId>, Set<BiomeId>>(
        () => Unlocks(free: BiomeId.epithelium, all: BiomeId.values));
