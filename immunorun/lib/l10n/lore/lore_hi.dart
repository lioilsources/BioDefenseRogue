// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreHi = LoreTable(
  names: {
    'upgrade.opsonin': 'ऑप्सोनाइज़ेशन (IgG)',
    'upgrade.histamin': 'हिस्टामिन',
    'upgrade.pyrogen': 'पाइरोजन (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'माइटोकॉन्ड्रिया',
    'upgrade.membrana': 'झिल्ली की तरलता',
    'upgrade.cytotoxin': 'साइटोटॉक्सिक कणिकाएँ',
    'upgrade.interferon': 'इंटरफ़ेरॉन गामा (IFN-γ)',
    'upgrade.chemotaxe': 'कीमोटैक्सिस',
    'upgrade.neutralizace': 'निष्क्रियण (IgA)',
    'upgrade.hojeni': 'घाव भरने वाले मैक्रोफ़ेज (M2)',
    'upgrade.nadph': 'NADPH ऑक्सीडेज़ (ROS)',
    'enemy.swarmer': 'झुंड (कोकाई)',
    'enemy.tank': 'बायोफ़िल्म (स्टैफ़िलोकोकस का गुच्छा)',
    'enemy.boss': 'सुनहरा स्टैफ़िलोकोकस (बॉस)',
    'enemy.boss.phase2': 'सुनहरा स्टैफ़िलोकोकस — दूसरा चरण',
    'enemy.virus': 'फ्लू वायरस',
    'enemy.boss.flu': 'विशाल फ्लू वायरस (बॉस)',
    'mechanic.infection': 'संक्रमित कोशिका',
    'status.opsonized': 'चिह्नित (ऑप्सोनाइज़्ड)',
    'status.slowed': 'धीमा',
    'status.trapped': 'जाल में फँसा (NET)',
    'damage.kinetic': 'शारीरिक नुकसान',
    'damage.inflammatory': 'सूजन से नुकसान',
    'mechanic.fever': 'बुखार',
    'fever.normo': 'सामान्य तापमान',
    'fever.febrile': 'हल्का बुखार',
    'fever.hyper': 'तेज़ बुखार',
    'fever.critical': 'गंभीर बुखार',
    'room.combat': 'लड़ाई',
    'room.elite': 'एलीट',
    'room.treasure': 'उपचार',
    'room.boss': 'बॉस',
    'meta.memoryCells': 'स्मृति कोशिकाएँ',
    'meta.vaccination': 'टीकाकरण',
    'ability.phagocytosis': 'फ़ैगोसाइटोसिस (मूल हमला)',
    'ability.dash': 'अमीबीय गति (डैश)',
    'ability.chargeDash': 'कूटपाद (चार्ज डैश)',
    'ability.oxidativeBurst': 'ऑक्सीडेटिव विस्फोट (ROS)',
    'ability.lysozymeBurst': 'लाइसोज़ाइम बौछार',
    'hero.macrophage': 'मैक्रोफ़ेज',
    'hero.neutrophil': 'न्यूट्रोफ़िल',
    'ability.bite': 'काट (न्यूट्रोफ़िल)',
    'ability.neutrophilBurst': 'सेहत के बदले विस्फोट (न्यूट्रोफ़िल)',
    'ability.net': 'DNA जाल (NET)',
    'biome.epithelium': 'त्वचा',
    'biome.lung': 'फेफड़े',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'नकली रंग (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'वार लक्ष्य को चिह्नित करते हैं — वह {{balance.opsonizedDuration|s}} तक {{balance.opsonizedDamageTakenMulti|pctDelta}} नुकसान लेता है।',
    'upgrade.histamin':
        'वार लक्ष्य को {{balance.slowedDuration|s}} के लिए {{balance.slowedSpeedMulti|pctLess}} धीमा करते हैं।',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} नुकसान, लेकिन हर गोली बुखार बढ़ाती है।',
    'upgrade.treg':
        'बुखार {{balance.tregDecayBonus|degC}}/s तेज़ी से उतरता है।',
    'upgrade.mitochondrie':
        'विशेष हमले में {{balance.mitochondrieCostMulti|pctLess}} कम ATP लगता है।',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} अधिकतम डैश चार्ज।',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} गोलियों का मूल नुकसान।',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} मूल हमले की रफ़्तार।',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} दूरी जहाँ से ATP तुम्हारी ओर आता है।',
    'upgrade.neutralizace':
        'चोट से तुम्हें {{balance.neutralizaceDamageMulti|pctLess}} कम नुकसान होता है।',
    'upgrade.hojeni':
        'हर लहर पूरी होने पर {{balance.hojeniHealPerWave|int}} सेहत लौटती है।',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} ऑक्सीडेटिव विस्फोट की तरंग का नुकसान।',
    'hero.macrophage':
        'मज़बूत, दूर से हमला करता है। गोला: ATP से बौछार। आगे-पीछे झटका: दुश्मनों को धकेलना।',
    'hero.neutrophil':
        'तेज़ पर नाज़ुक, पास से काटता है। गोला: सेहत के बदले विस्फोट। आगे-पीछे झटका: जाल।',
    'biome.epithelium':
        'त्वचा का घाव, बैक्टीरिया से भरा।',
    'biome.lung':
        'फ्लू कोशिकाओं के अंदर बढ़ता है। फटने से पहले उन्हें नष्ट करो।',
  },
);
