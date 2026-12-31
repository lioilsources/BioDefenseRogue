// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreEn = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonization (IgG)',
    'upgrade.histamin': 'Histamine',
    'upgrade.pyrogen': 'Pyrogen (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitochondria',
    'upgrade.membrana': 'Membrane fluidity',
    'upgrade.cytotoxin': 'Cytotoxic granules',
    'upgrade.interferon': 'Interferon gamma (IFN-γ)',
    'upgrade.chemotaxe': 'Chemotaxis',
    'upgrade.neutralizace': 'Neutralization (IgA)',
    'upgrade.hojeni': 'Healing macrophages (M2)',
    'upgrade.nadph': 'NADPH oxidase (ROS)',
    'enemy.swarmer': 'Swarm (cocci)',
    'enemy.tank': 'Biofilm (staphylococcus cluster)',
    'enemy.boss': 'Golden staph (boss)',
    'enemy.boss.phase2': 'Golden staph — second phase',
    'enemy.virus': 'Flu virus',
    'enemy.boss.flu': 'Giant flu virus (boss)',
    'mechanic.infection': 'Infected cell',
    'status.opsonized': 'Tagged (opsonized)',
    'status.slowed': 'Slowed',
    'status.trapped': 'Caught in the net (NET)',
    'damage.kinetic': 'Physical damage',
    'damage.inflammatory': 'Inflammatory damage',
    'mechanic.fever': 'Fever',
    'fever.normo': 'Normal temperature',
    'fever.febrile': 'Mild fever',
    'fever.hyper': 'High fever',
    'fever.critical': 'Critical fever',
    'room.combat': 'Combat',
    'room.elite': 'Elite',
    'room.treasure': 'Healing',
    'room.boss': 'Boss',
    'meta.memoryCells': 'Memory cells',
    'meta.vaccination': 'Vaccination',
    'ability.phagocytosis': 'Phagocytosis (basic attack)',
    'ability.dash': 'Amoeboid movement (dash)',
    'ability.chargeDash': 'Pseudopods (charged dash)',
    'ability.oxidativeBurst': 'Oxidative burst (ROS)',
    'ability.lysozymeBurst': 'Lysozyme salvo',
    'hero.macrophage': 'Macrophage',
    'hero.neutrophil': 'Neutrophil',
    'ability.bite': 'Bite (neutrophil)',
    'ability.neutrophilBurst': 'Burst for health (neutrophil)',
    'ability.net': 'DNA net (NET)',
    'biome.epithelium': 'Skin',
    'biome.lung': 'Lungs',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'False colors (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'Hits tag the target — it takes {{balance.opsonizedDamageTakenMulti|pctDelta}} damage for {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Hits slow the target by {{balance.slowedSpeedMulti|pctLess}} for {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} damage, but every shot raises your fever.',
    'upgrade.treg':
        'Fever drops {{balance.tregDecayBonus|degC}}/s faster.',
    'upgrade.mitochondrie':
        'The special attack costs {{balance.mitochondrieCostMulti|pctLess}} less ATP.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} maximum dash charge.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} base projectile damage.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} basic attack speed.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} range from which ATP drifts to you.',
    'upgrade.neutralizace':
        'Hits hurt you {{balance.neutralizaceDamageMulti|pctLess}} less.',
    'upgrade.hojeni':
        'Every cleared wave restores {{balance.hojeniHealPerWave|int}} health.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} damage from the oxidative burst pulse.',
    'hero.macrophage':
        'Tough, attacks from a distance. Circle: salvo for ATP. Flick back and forth: knockback.',
    'hero.neutrophil':
        'Fast and fragile, bites up close. Circle: burst that costs health. Flick back and forth: net.',
    'biome.epithelium':
        'A wound in the skin, full of bacteria.',
    'biome.lung':
        'The flu multiplies inside cells. Destroy them before they burst.',
  },
);
