// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreHr = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonizacija (IgG)',
    'upgrade.histamin': 'Histamin',
    'upgrade.pyrogen': 'Pirogen (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitohondriji',
    'upgrade.membrana': 'Fluidnost membrane',
    'upgrade.cytotoxin': 'Citotoksične granule',
    'upgrade.interferon': 'Interferon gama (IFN-γ)',
    'upgrade.chemotaxe': 'Kemotaksija',
    'upgrade.neutralizace': 'Neutralizacija (IgA)',
    'upgrade.hojeni': 'Iscjeliteljski makrofagi (M2)',
    'upgrade.nadph': 'NADPH oksidaza (ROS)',
    'enemy.swarmer': 'Roj (koki)',
    'enemy.tank': 'Biofilm (nakupina stafilokoka)',
    'enemy.boss': 'Zlatni stafilokok (šef)',
    'enemy.boss.phase2': 'Zlatni stafilokok — druga faza',
    'enemy.virus': 'Virus gripe',
    'enemy.boss.flu': 'Divovski virus gripe (boss)',
    'mechanic.infection': 'Zaražena stanica',
    'status.opsonized': 'Označen (opsoniziran)',
    'status.slowed': 'Usporen',
    'status.trapped': 'Uhvaćen u mrežu (NET)',
    'damage.kinetic': 'Fizička šteta',
    'damage.inflammatory': 'Upalna šteta',
    'mechanic.fever': 'Vrućica',
    'fever.normo': 'Normalna temperatura',
    'fever.febrile': 'Blaga vrućica',
    'fever.hyper': 'Visoka vrućica',
    'fever.critical': 'Kritična vrućica',
    'room.combat': 'Borba',
    'room.elite': 'Elita',
    'room.treasure': 'Liječenje',
    'room.boss': 'Šef',
    'meta.memoryCells': 'Memorijske stanice',
    'meta.vaccination': 'Cijepljenje',
    'ability.phagocytosis': 'Fagocitoza (osnovni napad)',
    'ability.dash': 'Ameboidno kretanje (trzaj)',
    'ability.chargeDash': 'Pseudopodiji (nabijeni trzaj)',
    'ability.oxidativeBurst': 'Oksidativni prasak (ROS)',
    'ability.lysozymeBurst': 'Lizozimski plotun',
    'hero.macrophage': 'Makrofag',
    'hero.neutrophil': 'Neutrofil',
    'ability.bite': 'Ugriz (neutrofil)',
    'ability.neutrophilBurst': 'Prasak za zdravlje (neutrofil)',
    'ability.net': 'Mreža od DNK (NET)',
    'biome.epithelium': 'Koža',
    'biome.lung': 'Pluća',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Lažne boje (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'Pogoci označavaju metu — prima {{balance.opsonizedDamageTakenMulti|pctDelta}} štete tijekom {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Pogoci usporavaju metu za {{balance.slowedSpeedMulti|pctLess}} na {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} štete, ali svaki hitac podiže vrućicu.',
    'upgrade.treg':
        'Vrućica pada {{balance.tregDecayBonus|degC}}/s brže.',
    'upgrade.mitochondrie':
        'Posebni napad troši {{balance.mitochondrieCostMulti|pctLess}} manje ATP-a.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} maksimalni naboj trzaja.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} osnovne štete projektila.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} brzine osnovnog napada.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} dometa iz kojeg ATP dolazi k tebi.',
    'upgrade.neutralizace':
        'Udarci te ozljeđuju {{balance.neutralizaceDamageMulti|pctLess}} manje.',
    'upgrade.hojeni':
        'Svaki očišćeni val vraća ti {{balance.hojeniHealPerWave|int}} zdravlja.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} štete od pulsa oksidativnog praska.',
    'hero.macrophage':
        'Izdržljiv, napada izdaleka. Krug: salva za ATP. Trzaj naprijed-natrag: odbijanje.',
    'hero.neutrophil':
        'Brz i krhak, grize izbliza. Krug: prasak koji košta zdravlja. Trzaj naprijed-natrag: mreža.',
    'biome.epithelium':
        'Rana na koži puna bakterija.',
    'biome.lung':
        'Gripa se množi u stanicama. Uništi ih prije nego što puknu.',
  },
);
