// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreFr = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonisation (IgG)',
    'upgrade.histamin': 'Histamine',
    'upgrade.pyrogen': 'Pyrogène (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitochondries',
    'upgrade.membrana': 'Fluidité membranaire',
    'upgrade.cytotoxin': 'Granules cytotoxiques',
    'upgrade.interferon': 'Interféron gamma (IFN-γ)',
    'upgrade.chemotaxe': 'Chimiotaxie',
    'upgrade.neutralizace': 'Neutralisation (IgA)',
    'upgrade.hojeni': 'Macrophages réparateurs (M2)',
    'upgrade.nadph': 'NADPH oxydase (ROS)',
    'enemy.swarmer': 'Essaim (coques)',
    'enemy.tank': 'Biofilm (amas de staphylocoques)',
    'enemy.boss': 'Staphylocoque doré (boss)',
    'enemy.boss.phase2': 'Staphylocoque doré — deuxième phase',
    'enemy.virus': 'Virus de la grippe',
    'enemy.boss.flu': 'Virus de la grippe géant (boss)',
    'mechanic.infection': 'Cellule infectée',
    'status.opsonized': 'Marqué (opsonisé)',
    'status.slowed': 'Ralenti',
    'status.trapped': 'Pris dans le filet (NET)',
    'damage.kinetic': 'Dégâts physiques',
    'damage.inflammatory': 'Dégâts inflammatoires',
    'mechanic.fever': 'Fièvre',
    'fever.normo': 'Température normale',
    'fever.febrile': 'Fièvre légère',
    'fever.hyper': 'Forte fièvre',
    'fever.critical': 'Fièvre critique',
    'room.combat': 'Combat',
    'room.elite': 'Élite',
    'room.treasure': 'Soin',
    'room.boss': 'Boss',
    'meta.memoryCells': 'Cellules mémoire',
    'meta.vaccination': 'Vaccination',
    'ability.phagocytosis': 'Phagocytose (attaque de base)',
    'ability.dash': 'Mouvement amiboïde (ruée)',
    'ability.chargeDash': 'Pseudopodes (ruée chargée)',
    'ability.oxidativeBurst': 'Explosion oxydative (ROS)',
    'ability.lysozymeBurst': 'Salve de lysozyme',
    'hero.macrophage': 'Macrophage',
    'hero.neutrophil': 'Neutrophile',
    'ability.bite': 'Morsure (neutrophile)',
    'ability.neutrophilBurst': 'Explosion contre de la santé (neutrophile)',
    'ability.net': 'Filet d’ADN (NET)',
    'biome.epithelium': 'Peau',
    'biome.lung': 'Poumons',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Fausses couleurs (MEB)',
  },
  inGame: {
    'upgrade.opsonin':
        'Tes tirs marquent la cible — elle subit {{balance.opsonizedDamageTakenMulti|pctDelta}} de dégâts pendant {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Tes tirs ralentissent la cible de {{balance.slowedSpeedMulti|pctLess}} pendant {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} de dégâts, mais chaque tir fait monter la fièvre.',
    'upgrade.treg':
        'La fièvre baisse de {{balance.tregDecayBonus|degC}}/s plus vite.',
    'upgrade.mitochondrie':
        'L\'attaque spéciale coûte {{balance.mitochondrieCostMulti|pctLess}} d\'ATP en moins.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} charge de ruée maximale.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} de dégâts de base des projectiles.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} de vitesse de l\'attaque de base.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} de portée d\'où l\'ATP dérive vers toi.',
    'upgrade.neutralizace':
        'Les coups te blessent {{balance.neutralizaceDamageMulti|pctLess}} de moins.',
    'upgrade.hojeni':
        'Chaque vague vaincue te rend {{balance.hojeniHealPerWave|int}} points de vie.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} de dégâts de l\'impulsion de l\'explosion oxydative.',
    'hero.macrophage':
        'Robuste, attaque à distance. Cercle : salve contre de l’ATP. Balayage aller-retour : répulsion.',
    'hero.neutrophil':
        'Rapide et fragile, mord de près. Cercle : explosion qui coûte de la santé. Balayage aller-retour : filet.',
    'biome.epithelium':
        'Une plaie de la peau pleine de bactéries.',
    'biome.lung':
        'La grippe se multiplie dans les cellules. Détruis-les avant qu\'elles n\'éclatent.',
  },
);
