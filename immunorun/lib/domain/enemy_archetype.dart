// Čistý Dart — bez Flame importů.
// Datové třídy pro archetypy nepřátel (data-driven).

import '../config/balance.dart';

enum EnemyType { swarmer, tank, shooter, virus, fluBoss }

class EnemyArchetype {
  const EnemyArchetype({
    required this.type,
    required this.maxHp,
    required this.speed,
    required this.contactDamage,
    required this.feverRiseOnHit,
    required this.radius,
    required this.atpDrop,
    this.knockbackResist = 0.0,
  });

  final EnemyType type;
  final int       maxHp;
  final double    speed;        // px/s
  final double    contactDamage;
  final double    feverRiseOnHit;
  final double    radius;       // hitbox
  final double    atpDrop;      // ATP dropnuté při smrti
  final double    knockbackResist; // 0..1, podíl potlačeného knockbacku
}

// Výchozí archetypy (tuning přes balance.dart)
const swarmerArchetype = EnemyArchetype(
  type:            EnemyType.swarmer,
  maxHp:           30,
  speed:           160.0,
  contactDamage:   8.0,
  feverRiseOnHit:  0.3,
  radius:          14.0,
  atpDrop:         5.0,
);

const tankArchetype = EnemyArchetype(
  type:            EnemyType.tank,
  maxHp:           120,
  speed:           70.0,
  contactDamage:   15.0,
  feverRiseOnHit:  0.4,
  radius:          26.0,
  atpDrop:         20.0,
  knockbackResist: 0.7,
);

const bossArchetype = EnemyArchetype(
  type:            EnemyType.shooter,
  maxHp:           300,
  speed:           0.0,   // pohyb řeší orbit logika v MiniBoss
  contactDamage:   15.0,
  feverRiseOnHit:  0.5,
  radius:          40.0,
  atpDrop:         50.0,
);

// ── Plíce (biome.dart) ──────────────────────────────────────────────────────

const virusArchetype = EnemyArchetype(
  type:            EnemyType.virus,
  maxHp:           20,
  speed:           145.0,
  contactDamage:   6.0,
  feverRiseOnHit:  0.3,
  radius:          13.0,
  atpDrop:         4.0,
);

/// Buňka s virem uvnitř: nehýbe se a sama nezraní, počítá se k virům.
const infectedCellArchetype = EnemyArchetype(
  type:            EnemyType.virus,
  maxHp:           45,
  speed:           0.0,
  contactDamage:   0.0,
  feverRiseOnHit:  0.0,
  radius:          Balance.hostCellRadius,
  atpDrop:         8.0,
  knockbackResist: 1.0,
);

const fluBossArchetype = EnemyArchetype(
  type:            EnemyType.fluBoss,
  maxHp:           600,
  speed:           110.0,
  contactDamage:   15.0,
  feverRiseOnHit:  0.5,
  radius:          38.0,
  atpDrop:         50.0,
  knockbackResist: 1.0,
);
