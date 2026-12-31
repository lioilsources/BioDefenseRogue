// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreFi = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonisaatio (IgG)',
    'upgrade.histamin': 'Histamiini',
    'upgrade.pyrogen': 'Pyrogeeni (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitokondriot',
    'upgrade.membrana': 'Kalvon juoksevuus',
    'upgrade.cytotoxin': 'Sytotoksiset jyväset',
    'upgrade.interferon': 'Interferoni gamma (IFN-γ)',
    'upgrade.chemotaxe': 'Kemotaksis',
    'upgrade.neutralizace': 'Neutralointi (IgA)',
    'upgrade.hojeni': 'Parantavat makrofagit (M2)',
    'upgrade.nadph': 'NADPH-oksidaasi (ROS)',
    'enemy.swarmer': 'Parvi (kokit)',
    'enemy.tank': 'Biofilmi (stafylokokkirypäs)',
    'enemy.boss': 'Kultainen stafylokokki (pomo)',
    'enemy.boss.phase2': 'Kultainen stafylokokki — toinen vaihe',
    'enemy.virus': 'Influenssavirus',
    'enemy.boss.flu': 'Jättimäinen influenssavirus (pomo)',
    'mechanic.infection': 'Tartunnan saanut solu',
    'status.opsonized': 'Merkitty (opsonoitu)',
    'status.slowed': 'Hidastettu',
    'status.trapped': 'Verkon vanki (NET)',
    'damage.kinetic': 'Fyysinen vahinko',
    'damage.inflammatory': 'Tulehdusvahinko',
    'mechanic.fever': 'Kuume',
    'fever.normo': 'Normaali lämpö',
    'fever.febrile': 'Lievä kuume',
    'fever.hyper': 'Korkea kuume',
    'fever.critical': 'Kriittinen kuume',
    'room.combat': 'Taistelu',
    'room.elite': 'Eliitti',
    'room.treasure': 'Parannus',
    'room.boss': 'Pomo',
    'meta.memoryCells': 'Muistisolut',
    'meta.vaccination': 'Rokotus',
    'ability.phagocytosis': 'Fagosytoosi (perushyökkäys)',
    'ability.dash': 'Ameboidiliike (syöksy)',
    'ability.chargeDash': 'Valejalat (ladattu syöksy)',
    'ability.oxidativeBurst': 'Oksidatiivinen purkaus (ROS)',
    'ability.lysozymeBurst': 'Lysotsyymisarja',
    'hero.macrophage': 'Makrofagi',
    'hero.neutrophil': 'Neutrofiili',
    'ability.bite': 'Puraisu (neutrofiili)',
    'ability.neutrophilBurst': 'Purkaus terveyden hinnalla (neutrofiili)',
    'ability.net': 'DNA-verkko (NET)',
    'biome.epithelium': 'Iho',
    'biome.lung': 'Keuhkot',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Väärät värit (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'Osumat merkitsevät kohteen — se ottaa {{balance.opsonizedDamageTakenMulti|pctDelta}} vahinkoa {{balance.opsonizedDuration|s}} ajan.',
    'upgrade.histamin':
        'Osumat hidastavat kohdetta {{balance.slowedSpeedMulti|pctLess}} {{balance.slowedDuration|s}} ajaksi.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} vahinkoa, mutta jokainen laukaus nostaa kuumetta.',
    'upgrade.treg':
        'Kuume laskee {{balance.tregDecayBonus|degC}}/s nopeammin.',
    'upgrade.mitochondrie':
        'Erikoishyökkäys maksaa {{balance.mitochondrieCostMulti|pctLess}} vähemmän ATP:tä.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} syöksylataus maksimiin.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} ammusten perusvahinkoa.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} perushyökkäyksen nopeutta.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} etäisyyttä, jolta ATP ajautuu luoksesi.',
    'upgrade.neutralizace':
        'Osumat satuttavat sinua {{balance.neutralizaceDamageMulti|pctLess}} vähemmän.',
    'upgrade.hojeni':
        'Jokainen voitettu aalto palauttaa {{balance.hojeniHealPerWave|int}} elämää.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} vahinkoa oksidatiivisen purkauksen pulssista.',
    'hero.macrophage':
        'Kestävä, hyökkää kaukaa. Ympyrä: yhteislaukaus ATP:llä. Pyyhkäisy edestakaisin: työntö.',
    'hero.neutrophil':
        'Nopea ja hauras, puree läheltä. Ympyrä: purkaus, joka maksaa terveyttä. Pyyhkäisy edestakaisin: verkko.',
    'biome.epithelium':
        'Ihon haava täynnä bakteereja.',
    'biome.lung':
        'Influenssa lisääntyy solujen sisällä. Tuhoa ne ennen kuin ne puhkeavat.',
  },
);
