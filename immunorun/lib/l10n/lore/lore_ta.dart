// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreTa = LoreTable(
  names: {
    'upgrade.opsonin': 'ஆப்சோனைசேஷன் (IgG)',
    'upgrade.histamin': 'ஹிஸ்டமின்',
    'upgrade.pyrogen': 'பைரோஜன் (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'மைட்டோகாண்ட்ரியா',
    'upgrade.membrana': 'சவ்வு நீர்மை',
    'upgrade.cytotoxin': 'செல் நச்சுத் துகள்கள்',
    'upgrade.interferon': 'இன்டர்ஃபெரான் காமா (IFN-γ)',
    'upgrade.chemotaxe': 'வேதியியக்கம்',
    'upgrade.neutralizace': 'செயலிழக்கச் செய்தல் (IgA)',
    'upgrade.hojeni': 'குணப்படுத்தும் மேக்ரோபேஜ்கள் (M2)',
    'upgrade.nadph': 'NADPH ஆக்ஸிடேஸ் (ROS)',
    'enemy.swarmer': 'கூட்டம் (கோக்கை)',
    'enemy.tank': 'உயிர்ப்படலம் (ஸ்டாஃபிலோகாக்கஸ் கொத்து)',
    'enemy.boss': 'தங்க ஸ்டாஃபிலோகாக்கஸ் (பாஸ்)',
    'enemy.boss.phase2': 'தங்க ஸ்டாஃபிலோகாக்கஸ் — இரண்டாம் கட்டம்',
    'enemy.virus': 'காய்ச்சல் வைரஸ்',
    'enemy.boss.flu': 'ராட்சத காய்ச்சல் வைரஸ் (பாஸ்)',
    'mechanic.infection': 'தொற்றுள்ள செல்',
    'status.opsonized': 'குறியிடப்பட்டது (ஆப்சோனைஸ்டு)',
    'status.slowed': 'மெதுவானது',
    'status.trapped': 'வலையில் சிக்கியது (NET)',
    'damage.kinetic': 'உடல் சேதம்',
    'damage.inflammatory': 'அழற்சி சேதம்',
    'mechanic.fever': 'காய்ச்சல்',
    'fever.normo': 'இயல்பு வெப்பநிலை',
    'fever.febrile': 'லேசான காய்ச்சல்',
    'fever.hyper': 'கடும் காய்ச்சல்',
    'fever.critical': 'ஆபத்தான காய்ச்சல்',
    'room.combat': 'சண்டை',
    'room.elite': 'எலைட்',
    'room.treasure': 'குணமாக்கல்',
    'room.boss': 'பாஸ்',
    'meta.memoryCells': 'நினைவு செல்கள்',
    'meta.vaccination': 'தடுப்பூசி',
    'ability.phagocytosis': 'ஃபேகோசைட்டோசிஸ் (அடிப்படைத் தாக்குதல்)',
    'ability.dash': 'அமீபா இயக்கம் (டாஷ்)',
    'ability.chargeDash': 'போலிக்கால்கள் (சார்ஜ் டாஷ்)',
    'ability.oxidativeBurst': 'ஆக்ஸிஜனேற்ற வெடிப்பு (ROS)',
    'ability.lysozymeBurst': 'லைசோசைம் சரமாரி',
    'hero.macrophage': 'மேக்ரோஃபேஜ்',
    'hero.neutrophil': 'நியூட்ரோஃபில்',
    'ability.bite': 'கடி (நியூட்ரோஃபில்)',
    'ability.neutrophilBurst': 'உயிர்ச்சக்தி செலவில் வெடிப்பு (நியூட்ரோஃபில்)',
    'ability.net': 'DNA வலை (NET)',
    'biome.epithelium': 'தோல்',
    'biome.lung': 'நுரையீரல்',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'போலி நிறங்கள் (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'தாக்குதல்கள் இலக்கைக் குறியிடுகின்றன — அது {{balance.opsonizedDuration|s}} வரை {{balance.opsonizedDamageTakenMulti|pctDelta}} சேதம் பெறும்.',
    'upgrade.histamin':
        'தாக்குதல்கள் இலக்கை {{balance.slowedDuration|s}} வரை {{balance.slowedSpeedMulti|pctLess}} மெதுவாக்கும்.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} சேதம், ஆனால் ஒவ்வொரு சுடுதலும் காய்ச்சலை உயர்த்தும்.',
    'upgrade.treg':
        'காய்ச்சல் வினாடிக்கு {{balance.tregDecayBonus|degC}} வேகமாகக் குறையும்.',
    'upgrade.mitochondrie':
        'சிறப்புத் தாக்குதலுக்கு {{balance.mitochondrieCostMulti|pctLess}} குறைவான ATP தேவை.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} அதிகபட்ச டாஷ் சார்ஜ்.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} எறிகணைகளின் அடிப்படைச் சேதம்.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} அடிப்படைத் தாக்குதல் வேகம்.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} தூரத்திலிருந்து ATP உன்னிடம் மிதந்து வரும்.',
    'upgrade.neutralizace':
        'அடிகள் உனக்கு {{balance.neutralizaceDamageMulti|pctLess}} குறைவான சேதம் தரும்.',
    'upgrade.hojeni':
        'முடிக்கும் ஒவ்வொரு அலையும் {{balance.hojeniHealPerWave|int}} உடல்நலம் திருப்பித் தரும்.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} ஆக்ஸிஜனேற்ற வெடிப்பு அலையின் சேதம்.',
    'hero.macrophage':
        'உறுதியானது, தொலைவிலிருந்து தாக்கும். வட்டம்: ATP செலவில் சரமாரி. முன்னும் பின்னும் சுண்டு: எதிரிகளைத் தள்ளும்.',
    'hero.neutrophil':
        'வேகமானது ஆனால் பலவீனமானது, அருகிலிருந்து கடிக்கும். வட்டம்: உயிர்ச்சக்தி செலவில் வெடிப்பு. முன்னும் பின்னும் சுண்டு: வலை.',
    'biome.epithelium':
        'பாக்டீரியா நிறைந்த தோல் காயம்.',
    'biome.lung':
        'காய்ச்சல் வைரஸ் செல்களுக்குள் பெருகும். அவை வெடிக்கும் முன் அழித்துவிடு.',
  },
);
