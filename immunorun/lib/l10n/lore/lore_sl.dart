// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreSl = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonizacija (IgG)',
    'upgrade.histamin': 'Histamin',
    'upgrade.pyrogen': 'Pirogen (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitohondriji',
    'upgrade.membrana': 'Fluidnost membrane',
    'upgrade.cytotoxin': 'Citotoksična zrnca',
    'upgrade.interferon': 'Interferon gama (IFN-γ)',
    'upgrade.chemotaxe': 'Kemotaksa',
    'upgrade.neutralizace': 'Nevtralizacija (IgA)',
    'upgrade.hojeni': 'Celilni makrofagi (M2)',
    'upgrade.nadph': 'NADPH-oksidaza (ROS)',
    'enemy.swarmer': 'Roj (koki)',
    'enemy.tank': 'Biofilm (skupek stafilokokov)',
    'enemy.boss': 'Zlati stafilokok (šef)',
    'enemy.boss.phase2': 'Zlati stafilokok — druga faza',
    'enemy.virus': 'Virus gripe',
    'enemy.boss.flu': 'Velikanski virus gripe (šef)',
    'mechanic.infection': 'Okužena celica',
    'status.opsonized': 'Označen (opsoniziran)',
    'status.slowed': 'Upočasnjen',
    'status.trapped': 'Ujet v mrežo (NET)',
    'damage.kinetic': 'Fizična škoda',
    'damage.inflammatory': 'Vnetna škoda',
    'mechanic.fever': 'Vročina',
    'fever.normo': 'Normalna temperatura',
    'fever.febrile': 'Blaga vročina',
    'fever.hyper': 'Visoka vročina',
    'fever.critical': 'Kritična vročina',
    'room.combat': 'Boj',
    'room.elite': 'Elita',
    'room.treasure': 'Zdravljenje',
    'room.boss': 'Šef',
    'meta.memoryCells': 'Spominske celice',
    'meta.vaccination': 'Cepljenje',
    'ability.phagocytosis': 'Fagocitoza (osnovni napad)',
    'ability.dash': 'Ameboidno gibanje (sunek)',
    'ability.chargeDash': 'Panožice (nabit sunek)',
    'ability.oxidativeBurst': 'Oksidativni izbruh (ROS)',
    'ability.lysozymeBurst': 'Lizocimska salva',
    'hero.macrophage': 'Makrofag',
    'hero.neutrophil': 'Nevtrofilec',
    'ability.bite': 'Ugriz (nevtrofilec)',
    'ability.neutrophilBurst': 'Izbruh za zdravje (nevtrofilec)',
    'ability.net': 'Mreža iz DNK (NET)',
    'biome.epithelium': 'Koža',
    'biome.lung': 'Pljuča',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Lažne barve (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'Zadetki označijo tarčo — prejme {{balance.opsonizedDamageTakenMulti|pctDelta}} škode za {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Zadetki upočasnijo tarčo za {{balance.slowedSpeedMulti|pctLess}} za {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} škode, a vsak strel dvigne vročino.',
    'upgrade.treg':
        'Vročina pada {{balance.tregDecayBonus|degC}}/s hitreje.',
    'upgrade.mitochondrie':
        'Posebni napad stane {{balance.mitochondrieCostMulti|pctLess}} manj ATP.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} največji naboj sunka.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} osnovne škode izstrelkov.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} hitrosti osnovnega napada.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} dosega, iz katerega ATP priplava k tebi.',
    'upgrade.neutralizace':
        'Zadetki te ranijo {{balance.neutralizaceDamageMulti|pctLess}} manj.',
    'upgrade.hojeni':
        'Vsak premagan val ti povrne {{balance.hojeniHealPerWave|int}} zdravja.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} škode pulza oksidativnega izbruha.',
    'hero.macrophage':
        'Vzdržljiv, napada od daleč. Krog: salva za ATP. Zamah sem in tja: odboj.',
    'hero.neutrophil':
        'Hiter in krhek, grize od blizu. Krog: izbruh, ki stane zdravje. Zamah sem in tja: mreža.',
    'biome.epithelium':
        'Rana v koži, polna bakterij.',
    'biome.lung':
        'Gripa se množi v celicah. Uniči jih, preden počijo.',
  },
);
