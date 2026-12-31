// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreGu = LoreTable(
  names: {
    'upgrade.opsonin': 'ઓપ્સોનાઇઝેશન (IgG)',
    'upgrade.histamin': 'હિસ્ટામાઇન',
    'upgrade.pyrogen': 'પાયરોજન (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'માઇટોકોન્ડ્રિયા',
    'upgrade.membrana': 'પટલની પ્રવાહિતા',
    'upgrade.cytotoxin': 'સાયટોટોક્સિક દાણા',
    'upgrade.interferon': 'ઇન્ટરફેરોન ગામા (IFN-γ)',
    'upgrade.chemotaxe': 'કેમોટેક્સિસ',
    'upgrade.neutralizace': 'નિષ્ક્રિયકરણ (IgA)',
    'upgrade.hojeni': 'રૂઝ લાવતા મેક્રોફેજ (M2)',
    'upgrade.nadph': 'NADPH ઑક્સિડેઝ (ROS)',
    'enemy.swarmer': 'ટોળું (કોકાઈ)',
    'enemy.tank': 'બાયોફિલ્મ (સ્ટેફાયલોકોકસનો ઝૂમખો)',
    'enemy.boss': 'સોનેરી સ્ટેફાયલોકોકસ (બોસ)',
    'enemy.boss.phase2': 'સોનેરી સ્ટેફાયલોકોકસ — બીજો તબક્કો',
    'enemy.virus': 'ફ્લૂ વાયરસ',
    'enemy.boss.flu': 'વિશાળ ફ્લૂ વાયરસ (બોસ)',
    'mechanic.infection': 'ચેપગ્રસ્ત કોષ',
    'status.opsonized': 'ચિહ્નિત (ઓપ્સોનાઇઝ્ડ)',
    'status.slowed': 'ધીમું',
    'status.trapped': 'જાળમાં ફસાયેલ (NET)',
    'damage.kinetic': 'શારીરિક નુકસાન',
    'damage.inflammatory': 'સોજાનું નુકસાન',
    'mechanic.fever': 'તાવ',
    'fever.normo': 'સામાન્ય તાપમાન',
    'fever.febrile': 'હળવો તાવ',
    'fever.hyper': 'તીવ્ર તાવ',
    'fever.critical': 'ગંભીર તાવ',
    'room.combat': 'લડાઈ',
    'room.elite': 'એલીટ',
    'room.treasure': 'સારવાર',
    'room.boss': 'બોસ',
    'meta.memoryCells': 'સ્મૃતિ કોષો',
    'meta.vaccination': 'રસીકરણ',
    'ability.phagocytosis': 'ફેગોસાયટોસિસ (મૂળ હુમલો)',
    'ability.dash': 'અમીબા જેવી ગતિ (ડૅશ)',
    'ability.chargeDash': 'ખોટા પગ (ચાર્જ ડૅશ)',
    'ability.oxidativeBurst': 'ઑક્સિડેટિવ વિસ્ફોટ (ROS)',
    'ability.lysozymeBurst': 'લાયસોઝાઇમ બૌછાર',
    'hero.macrophage': 'મેક્રોફેજ',
    'hero.neutrophil': 'ન્યુટ્રોફિલ',
    'ability.bite': 'બચકું (ન્યુટ્રોફિલ)',
    'ability.neutrophilBurst': 'આરોગ્યના બદલે વિસ્ફોટ (ન્યુટ્રોફિલ)',
    'ability.net': 'DNA જાળ (NET)',
    'biome.epithelium': 'ત્વચા',
    'biome.lung': 'ફેફસાં',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'કૃત્રિમ રંગો (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'પ્રહાર લક્ષ્યને ચિહ્નિત કરે છે — તે {{balance.opsonizedDuration|s}} સુધી {{balance.opsonizedDamageTakenMulti|pctDelta}} નુકસાન ભોગવે છે.',
    'upgrade.histamin':
        'પ્રહાર લક્ષ્યને {{balance.slowedDuration|s}} માટે {{balance.slowedSpeedMulti|pctLess}} ધીમું કરે છે.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} નુકસાન, પણ દરેક ગોળી તાવ વધારે છે.',
    'upgrade.treg':
        'તાવ પ્રતિ સેકન્ડ {{balance.tregDecayBonus|degC}} ઝડપથી ઊતરે છે.',
    'upgrade.mitochondrie':
        'ખાસ હુમલામાં {{balance.mitochondrieCostMulti|pctLess}} ઓછું ATP લાગે છે.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} મહત્તમ ડૅશ ચાર્જ.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} ગોળીઓનું મૂળ નુકસાન.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} મૂળ હુમલાની ઝડપ.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} અંતરેથી ATP તારી તરફ તરી આવે છે.',
    'upgrade.neutralizace':
        'ફટકાથી તને {{balance.neutralizaceDamageMulti|pctLess}} ઓછું નુકસાન થાય છે.',
    'upgrade.hojeni':
        'દરેક પૂરી થયેલી લહેર {{balance.hojeniHealPerWave|int}} આરોગ્ય પાછું આપે છે.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} ઑક્સિડેટિવ વિસ્ફોટના ધબકારાનું નુકસાન.',
    'hero.macrophage':
        'મજબૂત, દૂરથી હુમલો કરે છે. વર્તુળ: ATP ખર્ચીને મારો. આગળ-પાછળ ઝટકો: દુશ્મનને ધકેલે.',
    'hero.neutrophil':
        'ઝડપી પણ નાજુક, નજીકથી બચકું ભરે છે. વર્તુળ: આરોગ્યના બદલે વિસ્ફોટ. આગળ-પાછળ ઝટકો: જાળ.',
    'biome.epithelium':
        'ત્વચા પરનો ઘા, બેક્ટેરિયાથી ભરેલો.',
    'biome.lung':
        'ફ્લૂ કોષોની અંદર વધે છે. ફાટે તે પહેલાં તેમનો નાશ કર.',
  },
);
