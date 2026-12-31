// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreMr = LoreTable(
  names: {
    'upgrade.opsonin': 'ऑप्सोनायझेशन (IgG)',
    'upgrade.histamin': 'हिस्टामिन',
    'upgrade.pyrogen': 'पायरोजन (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'मायटोकॉन्ड्रिया',
    'upgrade.membrana': 'पटलाची प्रवाहीता',
    'upgrade.cytotoxin': 'सायटोटॉक्सिक कण',
    'upgrade.interferon': 'इंटरफेरॉन गामा (IFN-γ)',
    'upgrade.chemotaxe': 'केमोटॅक्सिस',
    'upgrade.neutralizace': 'निष्प्रभावीकरण (IgA)',
    'upgrade.hojeni': 'बरे करणारे मॅक्रोफेज (M2)',
    'upgrade.nadph': 'NADPH ऑक्सिडेज (ROS)',
    'enemy.swarmer': 'थवा (कोकाय)',
    'enemy.tank': 'बायोफिल्म (स्टॅफिलोकोकसचा पुंजका)',
    'enemy.boss': 'सोनेरी स्टॅफिलोकोकस (बॉस)',
    'enemy.boss.phase2': 'सोनेरी स्टॅफिलोकोकस — दुसरा टप्पा',
    'enemy.virus': 'फ्लू विषाणू',
    'enemy.boss.flu': 'महाकाय फ्लू विषाणू (बॉस)',
    'mechanic.infection': 'संक्रमित पेशी',
    'status.opsonized': 'चिन्हांकित (ऑप्सोनाइज्ड)',
    'status.slowed': 'मंदावलेला',
    'status.trapped': 'जाळ्यात अडकलेला (NET)',
    'damage.kinetic': 'शारीरिक नुकसान',
    'damage.inflammatory': 'दाहजन्य नुकसान',
    'mechanic.fever': 'ताप',
    'fever.normo': 'सामान्य तापमान',
    'fever.febrile': 'सौम्य ताप',
    'fever.hyper': 'जास्त ताप',
    'fever.critical': 'गंभीर ताप',
    'room.combat': 'लढाई',
    'room.elite': 'एलिट',
    'room.treasure': 'उपचार',
    'room.boss': 'बॉस',
    'meta.memoryCells': 'स्मृती पेशी',
    'meta.vaccination': 'लसीकरण',
    'ability.phagocytosis': 'फॅगोसायटोसिस (मूळ हल्ला)',
    'ability.dash': 'अमिबासारखी हालचाल (डॅश)',
    'ability.chargeDash': 'छद्मपाद (चार्ज डॅश)',
    'ability.oxidativeBurst': 'ऑक्सिडेटिव्ह स्फोट (ROS)',
    'ability.lysozymeBurst': 'लायसोझाइम मारा',
    'hero.macrophage': 'मॅक्रोफेज',
    'hero.neutrophil': 'न्यूट्रोफिल',
    'ability.bite': 'चावा (न्यूट्रोफिल)',
    'ability.neutrophilBurst': 'आरोग्याच्या बदल्यात स्फोट (न्यूट्रोफिल)',
    'ability.net': 'DNA जाळे (NET)',
    'biome.epithelium': 'त्वचा',
    'biome.lung': 'फुफ्फुसे',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'कृत्रिम रंग (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'प्रहार लक्ष्यावर खूण करतात — त्याला {{balance.opsonizedDuration|s}} पर्यंत {{balance.opsonizedDamageTakenMulti|pctDelta}} नुकसान होते.',
    'upgrade.histamin':
        'प्रहार लक्ष्याला {{balance.slowedDuration|s}} साठी {{balance.slowedSpeedMulti|pctLess}} मंदावतात.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} नुकसान, पण प्रत्येक गोळी ताप वाढवते.',
    'upgrade.treg':
        'ताप प्रति सेकंद {{balance.tregDecayBonus|degC}} वेगाने उतरतो.',
    'upgrade.mitochondrie':
        'विशेष हल्ल्याला {{balance.mitochondrieCostMulti|pctLess}} कमी ATP लागते.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} कमाल डॅश चार्ज.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} गोळ्यांचे मूळ नुकसान.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} मूळ हल्ल्याचा वेग.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} अंतरावरून ATP तुझ्याकडे वाहत येते.',
    'upgrade.neutralizace':
        'फटक्यांनी तुला {{balance.neutralizaceDamageMulti|pctLess}} कमी नुकसान होते.',
    'upgrade.hojeni':
        'पूर्ण केलेली प्रत्येक लाट {{balance.hojeniHealPerWave|int}} आरोग्य परत देते.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} ऑक्सिडेटिव्ह स्फोटाच्या लहरीचे नुकसान.',
    'hero.macrophage':
        'मजबूत, दुरून हल्ला करतो. वर्तुळ: ATP वापरून मारा. पुढे-मागे झटका: शत्रूंना ढकलणे.',
    'hero.neutrophil':
        'वेगवान पण नाजूक, जवळून चावतो. वर्तुळ: आरोग्य खर्च करणारा स्फोट. पुढे-मागे झटका: जाळे.',
    'biome.epithelium':
        'त्वचेवरील जखम, जीवाणूंनी भरलेली.',
    'biome.lung':
        'फ्लू पेशींच्या आत वाढतो. फुटण्याआधी त्यांना नष्ट कर.',
  },
);
