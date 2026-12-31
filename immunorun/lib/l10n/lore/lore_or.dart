// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreOr = LoreTable(
  names: {
    'upgrade.opsonin': 'ଅପସୋନାଇଜେସନ୍ (IgG)',
    'upgrade.histamin': 'ହିଷ୍ଟାମିନ୍',
    'upgrade.pyrogen': 'ପାଇରୋଜେନ୍ (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'ମାଇଟୋକଣ୍ଡ୍ରିଆ',
    'upgrade.membrana': 'ଝିଲ୍ଲୀର ତରଳତା',
    'upgrade.cytotoxin': 'ସାଇଟୋଟକ୍ସିକ୍ ଦାନା',
    'upgrade.interferon': 'ଇଣ୍ଟରଫେରନ୍ ଗାମା (IFN-γ)',
    'upgrade.chemotaxe': 'କେମୋଟାକ୍ସିସ୍',
    'upgrade.neutralizace': 'ନିଷ୍କ୍ରିୟକରଣ (IgA)',
    'upgrade.hojeni': 'ଆରୋଗ୍ୟକାରୀ ମାକ୍ରୋଫେଜ୍ (M2)',
    'upgrade.nadph': 'NADPH ଅକ୍ସିଡେଜ୍ (ROS)',
    'enemy.swarmer': 'ଝାଙ୍କ (କକାଇ)',
    'enemy.tank': 'ବାୟୋଫିଲ୍ମ (ଷ୍ଟାଫିଲୋକକସ୍ ଗୁଚ୍ଛ)',
    'enemy.boss': 'ସୁନେଲି ଷ୍ଟାଫିଲୋକକସ୍ (ବସ୍)',
    'enemy.boss.phase2': 'ସୁନେଲି ଷ୍ଟାଫିଲୋକକସ୍ — ଦ୍ୱିତୀୟ ପର୍ଯ୍ୟାୟ',
    'enemy.virus': 'ଫ୍ଲୁ ଭାଇରସ',
    'enemy.boss.flu': 'ବିଶାଳ ଫ୍ଲୁ ଭାଇରସ (ବସ୍)',
    'mechanic.infection': 'ସଂକ୍ରମିତ କୋଷ',
    'status.opsonized': 'ଚିହ୍ନିତ (ଅପସୋନାଇଜଡ୍)',
    'status.slowed': 'ମନ୍ଥର',
    'status.trapped': 'ଜାଲରେ ଫସିଛି (NET)',
    'damage.kinetic': 'ଶାରୀରିକ କ୍ଷତି',
    'damage.inflammatory': 'ପ୍ରଦାହ କ୍ଷତି',
    'mechanic.fever': 'ଜ୍ୱର',
    'fever.normo': 'ସାଧାରଣ ତାପମାତ୍ରା',
    'fever.febrile': 'ସାମାନ୍ୟ ଜ୍ୱର',
    'fever.hyper': 'ଅଧିକ ଜ୍ୱର',
    'fever.critical': 'ସଙ୍କଟଜନକ ଜ୍ୱର',
    'room.combat': 'ଯୁଦ୍ଧ',
    'room.elite': 'ଏଲିଟ୍',
    'room.treasure': 'ଚିକିତ୍ସା',
    'room.boss': 'ବସ୍',
    'meta.memoryCells': 'ସ୍ମୃତି କୋଷ',
    'meta.vaccination': 'ଟୀକାକରଣ',
    'ability.phagocytosis': 'ଫାଗୋସାଇଟୋସିସ୍ (ମୌଳିକ ଆକ୍ରମଣ)',
    'ability.dash': 'ଆମିବା ଭଳି ଗତି (ଡ୍ୟାସ୍)',
    'ability.chargeDash': 'ଛଦ୍ମପାଦ (ଚାର୍ଜ ଡ୍ୟାସ୍)',
    'ability.oxidativeBurst': 'ଅକ୍ସିଡେଟିଭ୍ ବିସ୍ଫୋରଣ (ROS)',
    'ability.lysozymeBurst': 'ଲାଇସୋଜାଇମ୍ ବର୍ଷା',
    'hero.macrophage': 'ମାକ୍ରୋଫେଜ',
    'hero.neutrophil': 'ନ୍ୟୁଟ୍ରୋଫିଲ',
    'ability.bite': 'କାମୁଡ଼ା (ନ୍ୟୁଟ୍ରୋଫିଲ)',
    'ability.neutrophilBurst': 'ସ୍ୱାସ୍ଥ୍ୟ ବଦଳରେ ବିସ୍ଫୋରଣ (ନ୍ୟୁଟ୍ରୋଫିଲ)',
    'ability.net': 'DNA ଜାଲ (NET)',
    'biome.epithelium': 'ଚର୍ମ',
    'biome.lung': 'ଫୁସଫୁସ',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'କୃତ୍ରିମ ରଙ୍ଗ (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'ଆଘାତ ଲକ୍ଷ୍ୟକୁ ଚିହ୍ନିତ କରେ — ଏହା {{balance.opsonizedDuration|s}} ପର୍ଯ୍ୟନ୍ତ {{balance.opsonizedDamageTakenMulti|pctDelta}} କ୍ଷତି ପାଏ।',
    'upgrade.histamin':
        'ଆଘାତ ଲକ୍ଷ୍ୟକୁ {{balance.slowedDuration|s}} ପାଇଁ {{balance.slowedSpeedMulti|pctLess}} ମନ୍ଥର କରେ।',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} କ୍ଷତି, କିନ୍ତୁ ପ୍ରତ୍ୟେକ ଗୁଳି ଜ୍ୱର ବଢ଼ାଏ।',
    'upgrade.treg':
        'ଜ୍ୱର ପ୍ରତି ସେକେଣ୍ଡରେ {{balance.tregDecayBonus|degC}} ଶୀଘ୍ର କମେ।',
    'upgrade.mitochondrie':
        'ବିଶେଷ ଆକ୍ରମଣରେ {{balance.mitochondrieCostMulti|pctLess}} କମ୍ ATP ଲାଗେ।',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} ସର୍ବାଧିକ ଡ୍ୟାସ୍ ଚାର୍ଜ।',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} ଗୁଳିର ମୌଳିକ କ୍ଷତି।',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} ମୌଳିକ ଆକ୍ରମଣର ବେଗ।',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} ଦୂରତାରୁ ATP ତୁମ ଆଡ଼କୁ ଭାସି ଆସେ।',
    'upgrade.neutralizace':
        'ଆଘାତରେ ତୁମର {{balance.neutralizaceDamageMulti|pctLess}} କମ୍ କ୍ଷତି ହୁଏ।',
    'upgrade.hojeni':
        'ଶେଷ କରିଥିବା ପ୍ରତ୍ୟେକ ଲହର {{balance.hojeniHealPerWave|int}} ସ୍ୱାସ୍ଥ୍ୟ ଫେରାଏ।',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} ଅକ୍ସିଡେଟିଭ୍ ବିସ୍ଫୋରଣ ତରଙ୍ଗର କ୍ଷତି।',
    'hero.macrophage':
        'ମଜବୁତ, ଦୂରରୁ ଆକ୍ରମଣ କରେ। ବୃତ୍ତ: ATP ବଦଳରେ ଗୁଳିବର୍ଷା। ଆଗପଛ ଝଟକା: ଶତ୍ରୁଙ୍କୁ ଠେଲିବା।',
    'hero.neutrophil':
        'ଦ୍ରୁତ କିନ୍ତୁ ଦୁର୍ବଳ, ପାଖରୁ କାମୁଡ଼େ। ବୃତ୍ତ: ସ୍ୱାସ୍ଥ୍ୟ ବଦଳରେ ବିସ୍ଫୋରଣ। ଆଗପଛ ଝଟକା: ଜାଲ।',
    'biome.epithelium':
        'ଚର୍ମର ଏକ କ୍ଷତ, ଜୀବାଣୁରେ ଭରା।',
    'biome.lung':
        'ଫ୍ଲୁ କୋଷ ଭିତରେ ବଢ଼େ। ଫାଟିବା ପୂର୍ବରୁ ସେଗୁଡ଼ିକୁ ନଷ୍ଟ କର।',
  },
);
