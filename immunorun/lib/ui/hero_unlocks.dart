import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/hero.dart';

/// Vývojový build s odemčenými postavami: --dart-define=UNLOCK_HEROES=true.
/// Release workflow ji nenastavuje.
const _unlockAll = bool.fromEnvironment('UNLOCK_HEROES');

/// Jediné místo, které rozhoduje, za koho smí hráč hrát. Makrofág je zdarma;
/// neutrofil je placený a odemkne ho až nákup (zatím žádný není).
class HeroUnlocks extends Notifier<Set<HeroId>> {
  @override
  Set<HeroId> build() =>
      _unlockAll ? HeroId.values.toSet() : const {HeroId.macrophage};

  void set(Set<HeroId> unlocked) =>
      state = {HeroId.macrophage, ...unlocked};
}

final heroUnlocksProvider =
    NotifierProvider<HeroUnlocks, Set<HeroId>>(HeroUnlocks.new);

bool isHeroUnlocked(Set<HeroId> unlocked, HeroId id) => unlocked.contains(id);
