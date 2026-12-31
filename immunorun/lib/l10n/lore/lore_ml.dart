// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreMl = LoreTable(
  names: {
    'upgrade.opsonin': 'ഓപ്സണൈസേഷൻ (IgG)',
    'upgrade.histamin': 'ഹിസ്റ്റമിൻ',
    'upgrade.pyrogen': 'പൈറോജൻ (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'മൈറ്റോകോൺ‌ഡ്രിയ',
    'upgrade.membrana': 'സ്തരത്തിന്റെ ദ്രവത്വം',
    'upgrade.cytotoxin': 'കോശവിഷ തരികൾ',
    'upgrade.interferon': 'ഇന്റർഫെറോൺ ഗാമ (IFN-γ)',
    'upgrade.chemotaxe': 'കീമോടാക്സിസ്',
    'upgrade.neutralizace': 'നിർവീര്യമാക്കൽ (IgA)',
    'upgrade.hojeni': 'സുഖപ്പെടുത്തുന്ന മാക്രോഫേജുകൾ (M2)',
    'upgrade.nadph': 'NADPH ഓക്സിഡേസ് (ROS)',
    'enemy.swarmer': 'കൂട്ടം (കോക്കൈ)',
    'enemy.tank': 'ബയോഫിലിം (സ്റ്റഫൈലോകോക്കസ് കൂട്ടം)',
    'enemy.boss': 'സ്വർണ സ്റ്റഫൈലോകോക്കസ് (ബോസ്)',
    'enemy.boss.phase2': 'സ്വർണ സ്റ്റഫൈലോകോക്കസ് — രണ്ടാം ഘട്ടം',
    'enemy.virus': 'ഫ്ലൂ വൈറസ്',
    'enemy.boss.flu': 'ഭീമൻ ഫ്ലൂ വൈറസ് (ബോസ്)',
    'mechanic.infection': 'രോഗബാധിത കോശം',
    'status.opsonized': 'അടയാളപ്പെടുത്തിയത് (ഓപ്സണൈസ്ഡ്)',
    'status.slowed': 'മന്ദഗതിയിലായി',
    'status.trapped': 'വലയിൽ കുടുങ്ങി (NET)',
    'damage.kinetic': 'ശാരീരിക കേട്',
    'damage.inflammatory': 'വീക്ക കേട്',
    'mechanic.fever': 'പനി',
    'fever.normo': 'സാധാരണ താപനില',
    'fever.febrile': 'നേരിയ പനി',
    'fever.hyper': 'കടുത്ത പനി',
    'fever.critical': 'ഗുരുതര പനി',
    'room.combat': 'പോരാട്ടം',
    'room.elite': 'എലൈറ്റ്',
    'room.treasure': 'ചികിത്സ',
    'room.boss': 'ബോസ്',
    'meta.memoryCells': 'ഓർമ്മ കോശങ്ങൾ',
    'meta.vaccination': 'വാക്സിനേഷൻ',
    'ability.phagocytosis': 'ഫാഗോസൈറ്റോസിസ് (അടിസ്ഥാന ആക്രമണം)',
    'ability.dash': 'അമീബ ചലനം (ഡാഷ്)',
    'ability.chargeDash': 'കപടപാദങ്ങൾ (ചാർജ് ഡാഷ്)',
    'ability.oxidativeBurst': 'ഓക്സിഡേറ്റീവ് സ്ഫോടനം (ROS)',
    'ability.lysozymeBurst': 'ലൈസോസൈം വർഷം',
    'hero.macrophage': 'മാക്രോഫേജ്',
    'hero.neutrophil': 'ന്യൂട്രോഫിൽ',
    'ability.bite': 'കടി (ന്യൂട്രോഫിൽ)',
    'ability.neutrophilBurst': 'ആരോഗ്യം ചെലവാക്കുന്ന സ്ഫോടനം (ന്യൂട്രോഫിൽ)',
    'ability.net': 'DNA വല (NET)',
    'biome.epithelium': 'ചർമ്മം',
    'biome.lung': 'ശ്വാസകോശം',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'കൃത്രിമ നിറങ്ങൾ (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'അടികൾ ലക്ഷ്യത്തെ അടയാളപ്പെടുത്തുന്നു — അതിന് {{balance.opsonizedDuration|s}} നേരം {{balance.opsonizedDamageTakenMulti|pctDelta}} കേട് ഏൽക്കും.',
    'upgrade.histamin':
        'അടികൾ ലക്ഷ്യത്തെ {{balance.slowedDuration|s}} നേരം {{balance.slowedSpeedMulti|pctLess}} മന്ദഗതിയിലാക്കുന്നു.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} കേട്, പക്ഷേ ഓരോ വെടിയും പനി കൂട്ടുന്നു.',
    'upgrade.treg':
        'പനി സെക്കൻഡിൽ {{balance.tregDecayBonus|degC}} വേഗത്തിൽ കുറയുന്നു.',
    'upgrade.mitochondrie':
        'പ്രത്യേക ആക്രമണത്തിന് {{balance.mitochondrieCostMulti|pctLess}} കുറവ് ATP മതി.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} പരമാവധി ഡാഷ് ചാർജ്.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} പ്രൊജക്റ്റൈലുകളുടെ അടിസ്ഥാന കേട്.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} അടിസ്ഥാന ആക്രമണ വേഗം.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} ദൂരത്തുനിന്ന് ATP നിന്റെ അടുത്തേക്ക് ഒഴുകിവരും.',
    'upgrade.neutralizace':
        'അടിയേറ്റാൽ നിനക്ക് {{balance.neutralizaceDamageMulti|pctLess}} കുറവ് കേട്.',
    'upgrade.hojeni':
        'തീർക്കുന്ന ഓരോ തരംഗവും {{balance.hojeniHealPerWave|int}} ആരോഗ്യം തിരികെ തരും.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} ഓക്സിഡേറ്റീവ് സ്ഫോടന സ്പന്ദനത്തിന്റെ കേട്.',
    'hero.macrophage':
        'കരുത്തൻ, ദൂരെനിന്ന് ആക്രമിക്കുന്നു. വൃത്തം: ATP ഉപയോഗിച്ച് വെടിയുതിർക്കൽ. മുന്നോട്ടും പിന്നോട്ടും ഫ്ലിക്ക്: ശത്രുക്കളെ തള്ളിമാറ്റൽ.',
    'hero.neutrophil':
        'വേഗമുണ്ട്, പക്ഷേ ദുർബലം; അടുത്തുനിന്ന് കടിക്കുന്നു. വൃത്തം: ആരോഗ്യം ചെലവാക്കുന്ന സ്ഫോടനം. മുന്നോട്ടും പിന്നോട്ടും ഫ്ലിക്ക്: വല.',
    'biome.epithelium':
        'ബാക്ടീരിയ നിറഞ്ഞ ചർമ്മത്തിലെ മുറിവ്.',
    'biome.lung':
        'ഫ്ലൂ കോശങ്ങൾക്കുള്ളിൽ പെരുകുന്നു. പൊട്ടുന്നതിന് മുമ്പ് അവയെ നശിപ്പിക്കൂ.',
  },
);
