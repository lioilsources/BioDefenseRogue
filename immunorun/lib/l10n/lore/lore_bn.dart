// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreBn = LoreTable(
  names: {
    'upgrade.opsonin': 'অপসোনাইজেশন (IgG)',
    'upgrade.histamin': 'হিস্টামিন',
    'upgrade.pyrogen': 'পাইরোজেন (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'মাইটোকন্ড্রিয়া',
    'upgrade.membrana': 'ঝিল্লির তরলতা',
    'upgrade.cytotoxin': 'সাইটোটক্সিক দানা',
    'upgrade.interferon': 'ইন্টারফেরন গামা (IFN-γ)',
    'upgrade.chemotaxe': 'কেমোট্যাক্সিস',
    'upgrade.neutralizace': 'নিষ্ক্রিয়করণ (IgA)',
    'upgrade.hojeni': 'নিরাময়কারী ম্যাক্রোফেজ (M2)',
    'upgrade.nadph': 'NADPH অক্সিডেজ (ROS)',
    'enemy.swarmer': 'ঝাঁক (কক্কাই)',
    'enemy.tank': 'বায়োফিল্ম (স্ট্যাফাইলোকক্কাসের গুচ্ছ)',
    'enemy.boss': 'সোনালি স্ট্যাফাইলোকক্কাস (বস)',
    'enemy.boss.phase2': 'সোনালি স্ট্যাফাইলোকক্কাস — দ্বিতীয় পর্ব',
    'enemy.virus': 'ফ্লু ভাইরাস',
    'enemy.boss.flu': 'দৈত্যাকার ফ্লু ভাইরাস (বস)',
    'mechanic.infection': 'সংক্রমিত কোষ',
    'status.opsonized': 'চিহ্নিত (অপসোনাইজড)',
    'status.slowed': 'ধীর',
    'status.trapped': 'জালে আটকা (NET)',
    'damage.kinetic': 'শারীরিক ক্ষতি',
    'damage.inflammatory': 'প্রদাহজনিত ক্ষতি',
    'mechanic.fever': 'জ্বর',
    'fever.normo': 'স্বাভাবিক তাপমাত্রা',
    'fever.febrile': 'হালকা জ্বর',
    'fever.hyper': 'উচ্চ জ্বর',
    'fever.critical': 'সংকটজনক জ্বর',
    'room.combat': 'লড়াই',
    'room.elite': 'এলিট',
    'room.treasure': 'নিরাময়',
    'room.boss': 'বস',
    'meta.memoryCells': 'স্মৃতি কোষ',
    'meta.vaccination': 'টিকাদান',
    'ability.phagocytosis': 'ফ্যাগোসাইটোসিস (মৌলিক আক্রমণ)',
    'ability.dash': 'অ্যামিবয়েড চলন (ড্যাশ)',
    'ability.chargeDash': 'ক্ষণপদ (চার্জ ড্যাশ)',
    'ability.oxidativeBurst': 'অক্সিডেটিভ বিস্ফোরণ (ROS)',
    'ability.lysozymeBurst': 'লাইসোজাইম ঝাঁক',
    'hero.macrophage': 'ম্যাক্রোফেজ',
    'hero.neutrophil': 'নিউট্রোফিল',
    'ability.bite': 'কামড় (নিউট্রোফিল)',
    'ability.neutrophilBurst': 'স্বাস্থ্যের বিনিময়ে বিস্ফোরণ (নিউট্রোফিল)',
    'ability.net': 'ডিএনএ জাল (NET)',
    'biome.epithelium': 'ত্বক',
    'biome.lung': 'ফুসফুস',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'কৃত্রিম রং (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'আঘাত লক্ষ্যকে চিহ্নিত করে — সেটি {{balance.opsonizedDuration|s}} ধরে {{balance.opsonizedDamageTakenMulti|pctDelta}} ক্ষতি পায়।',
    'upgrade.histamin':
        'আঘাত লক্ষ্যকে {{balance.slowedDuration|s}} ধরে {{balance.slowedSpeedMulti|pctLess}} ধীর করে।',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} ক্ষতি, কিন্তু প্রতিটি গুলি জ্বর বাড়ায়।',
    'upgrade.treg':
        'জ্বর প্রতি সেকেন্ডে {{balance.tregDecayBonus|degC}} দ্রুত কমে।',
    'upgrade.mitochondrie':
        'বিশেষ আক্রমণে {{balance.mitochondrieCostMulti|pctLess}} কম ATP লাগে।',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} সর্বোচ্চ ড্যাশ চার্জ।',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} প্রক্ষেপকের মৌলিক ক্ষতি।',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} মৌলিক আক্রমণের গতি।',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} দূরত্ব থেকে ATP তোমার দিকে ভেসে আসে।',
    'upgrade.neutralizace':
        'আঘাতে তোমার {{balance.neutralizaceDamageMulti|pctLess}} কম ক্ষতি হয়।',
    'upgrade.hojeni':
        'প্রতিটি ঢেউ শেষ করলে {{balance.hojeniHealPerWave|int}} স্বাস্থ্য ফিরে পাও।',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} অক্সিডেটিভ বিস্ফোরণের পালসের ক্ষতি।',
    'hero.macrophage':
        'শক্তপোক্ত, দূর থেকে আক্রমণ করে। বৃত্ত: ATP খরচে গোলাবর্ষণ। এদিক-ওদিক ঝটকা: শত্রুকে ঠেলে দেয়।',
    'hero.neutrophil':
        'দ্রুত কিন্তু ভঙ্গুর, কাছ থেকে কামড়ায়। বৃত্ত: স্বাস্থ্যের বিনিময়ে বিস্ফোরণ। এদিক-ওদিক ঝটকা: জাল।',
    'biome.epithelium':
        'ত্বকের একটি ক্ষত, ব্যাকটেরিয়ায় ভরা।',
    'biome.lung':
        'ফ্লু কোষের ভেতরে বংশবৃদ্ধি করে। ফেটে যাওয়ার আগে সেগুলো ধ্বংস করো।',
  },
);
