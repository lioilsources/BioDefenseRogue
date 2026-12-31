// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreCa = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonització (IgG)',
    'upgrade.histamin': 'Histamina',
    'upgrade.pyrogen': 'Pirogen (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitocondris',
    'upgrade.membrana': 'Fluïdesa de membrana',
    'upgrade.cytotoxin': 'Grànuls citotòxics',
    'upgrade.interferon': 'Interferó gamma (IFN-γ)',
    'upgrade.chemotaxe': 'Quimiotaxi',
    'upgrade.neutralizace': 'Neutralització (IgA)',
    'upgrade.hojeni': 'Macròfags reparadors (M2)',
    'upgrade.nadph': 'NADPH oxidasa (ROS)',
    'enemy.swarmer': 'Eixam (cocs)',
    'enemy.tank': 'Biofilm (grup d\'estafilococs)',
    'enemy.boss': 'Estafilococ daurat (cap)',
    'enemy.boss.phase2': 'Estafilococ daurat — segona fase',
    'enemy.virus': 'Virus de la grip',
    'enemy.boss.flu': 'Virus de la grip gegant (cap)',
    'mechanic.infection': 'Cèl·lula infectada',
    'status.opsonized': 'Marcat (opsonitzat)',
    'status.slowed': 'Alentit',
    'status.trapped': 'Atrapat a la xarxa (NET)',
    'damage.kinetic': 'Dany físic',
    'damage.inflammatory': 'Dany inflamatori',
    'mechanic.fever': 'Febre',
    'fever.normo': 'Temperatura normal',
    'fever.febrile': 'Febre lleu',
    'fever.hyper': 'Febre alta',
    'fever.critical': 'Febre crítica',
    'room.combat': 'Combat',
    'room.elite': 'Elit',
    'room.treasure': 'Curació',
    'room.boss': 'Cap',
    'meta.memoryCells': 'Cèl·lules de memòria',
    'meta.vaccination': 'Vacunació',
    'ability.phagocytosis': 'Fagocitosi (atac bàsic)',
    'ability.dash': 'Moviment ameboide (envestida)',
    'ability.chargeDash': 'Pseudòpodes (envestida carregada)',
    'ability.oxidativeBurst': 'Esclat oxidatiu (ROS)',
    'ability.lysozymeBurst': 'Salva de lisozim',
    'hero.macrophage': 'Macròfag',
    'hero.neutrophil': 'Neutròfil',
    'ability.bite': 'Mossegada (neutròfil)',
    'ability.neutrophilBurst': 'Esclat a canvi de salut (neutròfil)',
    'ability.net': 'Xarxa d’ADN (NET)',
    'biome.epithelium': 'Pell',
    'biome.lung': 'Pulmons',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Colors falsos (MEB)',
  },
  inGame: {
    'upgrade.opsonin':
        'Els impactes marquen l\'objectiu — rep {{balance.opsonizedDamageTakenMulti|pctDelta}} de dany durant {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Els impactes alenteixen l\'objectiu un {{balance.slowedSpeedMulti|pctLess}} durant {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} de dany, però cada tret puja la febre.',
    'upgrade.treg':
        'La febre baixa {{balance.tregDecayBonus|degC}}/s més de pressa.',
    'upgrade.mitochondrie':
        'L\'atac especial costa un {{balance.mitochondrieCostMulti|pctLess}} menys d\'ATP.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} càrrega màxima d\'envestida.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} de dany base dels projectils.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} de velocitat de l\'atac bàsic.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} d\'abast des d\'on l\'ATP ve cap a tu.',
    'upgrade.neutralizace':
        'Els cops et fan un {{balance.neutralizaceDamageMulti|pctLess}} menys de dany.',
    'upgrade.hojeni':
        'Cada onada superada et torna {{balance.hojeniHealPerWave|int}} de vida.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} de dany del pols de l\'esclat oxidatiu.',
    'hero.macrophage':
        'Resistent, ataca de lluny. Cercle: salva per ATP. Lliscada d’anada i tornada: repulsió.',
    'hero.neutrophil':
        'Ràpid i fràgil, mossega de prop. Cercle: esclat a canvi de salut. Lliscada d’anada i tornada: xarxa.',
    'biome.epithelium':
        'Una ferida a la pell plena de bacteris.',
    'biome.lung':
        'La grip es multiplica dins les cèl·lules. Destrueix-les abans que rebentin.',
  },
);
