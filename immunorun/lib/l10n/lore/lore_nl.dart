// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreNl = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonisatie (IgG)',
    'upgrade.histamin': 'Histamine',
    'upgrade.pyrogen': 'Pyrogeen (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitochondriën',
    'upgrade.membrana': 'Membraanvloeibaarheid',
    'upgrade.cytotoxin': 'Cytotoxische korrels',
    'upgrade.interferon': 'Interferon-gamma (IFN-γ)',
    'upgrade.chemotaxe': 'Chemotaxis',
    'upgrade.neutralizace': 'Neutralisatie (IgA)',
    'upgrade.hojeni': 'Helende macrofagen (M2)',
    'upgrade.nadph': 'NADPH-oxidase (ROS)',
    'enemy.swarmer': 'Zwerm (kokken)',
    'enemy.tank': 'Biofilm (stafylokokkenkluit)',
    'enemy.boss': 'Gouden stafylokok (baas)',
    'enemy.boss.phase2': 'Gouden stafylokok — tweede fase',
    'enemy.virus': 'Griepvirus',
    'enemy.boss.flu': 'Reusachtig griepvirus (baas)',
    'mechanic.infection': 'Besmette cel',
    'status.opsonized': 'Gemarkeerd (geopsoniseerd)',
    'status.slowed': 'Vertraagd',
    'status.trapped': 'Gevangen in het net (NET)',
    'damage.kinetic': 'Fysieke schade',
    'damage.inflammatory': 'Ontstekingsschade',
    'mechanic.fever': 'Koorts',
    'fever.normo': 'Normale temperatuur',
    'fever.febrile': 'Lichte koorts',
    'fever.hyper': 'Hoge koorts',
    'fever.critical': 'Kritieke koorts',
    'room.combat': 'Gevecht',
    'room.elite': 'Elite',
    'room.treasure': 'Genezing',
    'room.boss': 'Baas',
    'meta.memoryCells': 'Geheugencellen',
    'meta.vaccination': 'Vaccinatie',
    'ability.phagocytosis': 'Fagocytose (basisaanval)',
    'ability.dash': 'Amoeboïde beweging (dash)',
    'ability.chargeDash': 'Schijnvoetjes (geladen dash)',
    'ability.oxidativeBurst': 'Oxidatieve uitbarsting (ROS)',
    'ability.lysozymeBurst': 'Lysozymsalvo',
    'hero.macrophage': 'Macrofaag',
    'hero.neutrophil': 'Neutrofiel',
    'ability.bite': 'Beet (neutrofiel)',
    'ability.neutrophilBurst': 'Uitbarsting voor gezondheid (neutrofiel)',
    'ability.net': 'DNA-net (NET)',
    'biome.epithelium': 'Huid',
    'biome.lung': 'Longen',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Valse kleuren (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'Treffers markeren het doelwit — het krijgt {{balance.opsonizedDamageTakenMulti|pctDelta}} schade gedurende {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Treffers vertragen het doelwit met {{balance.slowedSpeedMulti|pctLess}} gedurende {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} schade, maar elk schot verhoogt de koorts.',
    'upgrade.treg':
        'De koorts daalt {{balance.tregDecayBonus|degC}}/s sneller.',
    'upgrade.mitochondrie':
        'De speciale aanval kost {{balance.mitochondrieCostMulti|pctLess}} minder ATP.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} maximale dashlading.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} basisschade van projectielen.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} snelheid van de basisaanval.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} bereik waaruit ATP naar je toe drijft.',
    'upgrade.neutralizace':
        'Treffers verwonden je {{balance.neutralizaceDamageMulti|pctLess}} minder.',
    'upgrade.hojeni':
        'Elke verslagen golf geeft je {{balance.hojeniHealPerWave|int}} levenspunten terug.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} schade door de puls van de oxidatieve uitbarsting.',
    'hero.macrophage':
        'Taai, valt aan van een afstand. Cirkel: salvo voor ATP. Heen en weer vegen: terugstoot.',
    'hero.neutrophil':
        'Snel en breekbaar, bijt van dichtbij. Cirkel: uitbarsting die gezondheid kost. Heen en weer vegen: net.',
    'biome.epithelium':
        'Een wond in de huid vol bacteriën.',
    'biome.lung':
        'De griep vermeerdert zich in cellen. Vernietig ze voordat ze barsten.',
  },
);
