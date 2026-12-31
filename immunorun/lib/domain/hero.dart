// Čistý Dart — bez Flame importů.
// Hratelné postavy jako data. Makrofág = původní čísla hry; pohyb, dash
// a horečka jsou společné, postava mění jen to, co je tady.

import '../config/balance.dart';

enum HeroId { macrophage, neutrophil }

/// Základní útok: střela na dálku, nebo okamžité kousnutí zblízka.
enum HeroAttack { shot, bite }

/// Kruhové gesto: salva za ATP, nebo vzplanutí za vlastní zdraví.
enum HeroCircle { nova, burst }

/// Švih tam a zpět: odrazový pulz za náboj, nebo síť (NET) za ATP.
enum HeroReturn { pulse, net }

class HeroDef {
  const HeroDef({
    required this.id,
    required this.maxHp,
    required this.speedMulti,
    required this.attack,
    required this.attackRate,
    required this.attackRange,
    required this.attackDamage,
    required this.circle,
    required this.flickBack,
  });

  final HeroId     id;
  final int        maxHp;        // bez bonusu z paměťových buněk
  final double     speedMulti;   // × playerSpeed a driftSpeed
  final HeroAttack attack;
  final double     attackRate;   // útoků/s
  final double     attackRange;  // px, auto-aim
  final double     attackDamage;
  final HeroCircle circle;
  final HeroReturn flickBack;
}

const macrophageHero = HeroDef(
  id:           HeroId.macrophage,
  maxHp:        Balance.playerMaxHp,
  speedMulti:   1.0,
  attack:       HeroAttack.shot,
  attackRate:   Balance.primaryFireRate,
  attackRange:  Balance.primaryRange,
  attackDamage: Balance.projectileDamage,
  circle:       HeroCircle.nova,
  flickBack:    HeroReturn.pulse,
);

const neutrophilHero = HeroDef(
  id:           HeroId.neutrophil,
  maxHp:        Balance.neutrophilMaxHp,
  speedMulti:   Balance.neutrophilSpeedMulti,
  attack:       HeroAttack.bite,
  attackRate:   Balance.biteRate,
  attackRange:  Balance.biteRange,
  attackDamage: Balance.biteDamage,
  circle:       HeroCircle.burst,
  flickBack:    HeroReturn.net,
);

HeroDef heroDef(HeroId id) => switch (id) {
      HeroId.macrophage => macrophageHero,
      HeroId.neutrophil => neutrophilHero,
    };

/// Uložené jméno → postava; neznámé nebo chybějící = makrofág.
HeroId heroIdFromName(String? name) =>
    HeroId.values.asNameMap()[name] ?? HeroId.macrophage;
