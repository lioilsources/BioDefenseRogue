// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreNb = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonisering (IgG)',
    'upgrade.histamin': 'Histamin',
    'upgrade.pyrogen': 'Pyrogen (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitokondrier',
    'upgrade.membrana': 'Membranfluiditet',
    'upgrade.cytotoxin': 'Cytotoksiske granula',
    'upgrade.interferon': 'Interferon gamma (IFN-γ)',
    'upgrade.chemotaxe': 'Kjemotaksi',
    'upgrade.neutralizace': 'Nøytralisering (IgA)',
    'upgrade.hojeni': 'Helende makrofager (M2)',
    'upgrade.nadph': 'NADPH-oksidase (ROS)',
    'enemy.swarmer': 'Sverm (kokker)',
    'enemy.tank': 'Biofilm (klynge av stafylokokker)',
    'enemy.boss': 'Gyllen stafylokokk (boss)',
    'enemy.boss.phase2': 'Gyllen stafylokokk — andre fase',
    'enemy.virus': 'Influensavirus',
    'enemy.boss.flu': 'Gigantisk influensavirus (boss)',
    'mechanic.infection': 'Infisert celle',
    'status.opsonized': 'Merket (opsonisert)',
    'status.slowed': 'Bremset',
    'status.trapped': 'Fanget i nettet (NET)',
    'damage.kinetic': 'Fysisk skade',
    'damage.inflammatory': 'Betennelsesskade',
    'mechanic.fever': 'Feber',
    'fever.normo': 'Normal temperatur',
    'fever.febrile': 'Lett feber',
    'fever.hyper': 'Høy feber',
    'fever.critical': 'Kritisk feber',
    'room.combat': 'Kamp',
    'room.elite': 'Elite',
    'room.treasure': 'Helbredelse',
    'room.boss': 'Boss',
    'meta.memoryCells': 'Minneceller',
    'meta.vaccination': 'Vaksinasjon',
    'ability.phagocytosis': 'Fagocytose (grunnangrep)',
    'ability.dash': 'Amøboid bevegelse (dash)',
    'ability.chargeDash': 'Pseudopoder (ladet dash)',
    'ability.oxidativeBurst': 'Oksidativt utbrudd (ROS)',
    'ability.lysozymeBurst': 'Lysozymsalve',
    'hero.macrophage': 'Makrofag',
    'hero.neutrophil': 'Nøytrofil',
    'ability.bite': 'Bitt (nøytrofil)',
    'ability.neutrophilBurst': 'Utbrudd for liv (nøytrofil)',
    'ability.net': 'DNA-nett (NET)',
    'biome.epithelium': 'Hud',
    'biome.lung': 'Lunger',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Falske farger (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'Treff merker målet — det tar {{balance.opsonizedDamageTakenMulti|pctDelta}} skade i {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Treff bremser målet med {{balance.slowedSpeedMulti|pctLess}} i {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} skade, men hvert skudd øker feberen.',
    'upgrade.treg':
        'Feberen synker {{balance.tregDecayBonus|degC}}/s raskere.',
    'upgrade.mitochondrie':
        'Spesialangrepet koster {{balance.mitochondrieCostMulti|pctLess}} mindre ATP.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} maksimal dash-lading.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} grunnskade fra prosjektiler.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} fart på grunnangrepet.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} rekkevidde der ATP driver mot deg.',
    'upgrade.neutralizace':
        'Treff skader deg {{balance.neutralizaceDamageMulti|pctLess}} mindre.',
    'upgrade.hojeni':
        'Hver ryddet bølge gir deg {{balance.hojeniHealPerWave|int}} liv tilbake.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} skade fra pulsen i det oksidative utbruddet.',
    'hero.macrophage':
        'Hardfør, angriper på avstand. Sirkel: salve for ATP. Sveip fram og tilbake: tilbakestøt.',
    'hero.neutrophil':
        'Rask og skjør, biter på nært hold. Sirkel: utbrudd som koster liv. Sveip fram og tilbake: nett.',
    'biome.epithelium':
        'Et sår i huden fullt av bakterier.',
    'biome.lung':
        'Influensaen formerer seg inne i celler. Ødelegg dem før de sprekker.',
  },
);
