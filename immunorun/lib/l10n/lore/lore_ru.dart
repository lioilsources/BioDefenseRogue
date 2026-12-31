// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreRu = LoreTable(
  names: {
    'upgrade.opsonin': 'Опсонизация (IgG)',
    'upgrade.histamin': 'Гистамин',
    'upgrade.pyrogen': 'Пироген (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Митохондрии',
    'upgrade.membrana': 'Текучесть мембраны',
    'upgrade.cytotoxin': 'Цитотоксические гранулы',
    'upgrade.interferon': 'Гамма-интерферон (IFN-γ)',
    'upgrade.chemotaxe': 'Хемотаксис',
    'upgrade.neutralizace': 'Нейтрализация (IgA)',
    'upgrade.hojeni': 'Заживляющие макрофаги (M2)',
    'upgrade.nadph': 'НАДФН-оксидаза (АФК)',
    'enemy.swarmer': 'Рой (кокки)',
    'enemy.tank': 'Биоплёнка (скопление стафилококков)',
    'enemy.boss': 'Золотистый стафилококк (босс)',
    'enemy.boss.phase2': 'Золотистый стафилококк — вторая фаза',
    'enemy.virus': 'Вирус гриппа',
    'enemy.boss.flu': 'Гигантский вирус гриппа (босс)',
    'mechanic.infection': 'Заражённая клетка',
    'status.opsonized': 'Помечен (опсонизирован)',
    'status.slowed': 'Замедлен',
    'status.trapped': 'Пойман в сеть (NET)',
    'damage.kinetic': 'Физический урон',
    'damage.inflammatory': 'Воспалительный урон',
    'mechanic.fever': 'Лихорадка',
    'fever.normo': 'Нормальная температура',
    'fever.febrile': 'Лёгкая лихорадка',
    'fever.hyper': 'Высокая лихорадка',
    'fever.critical': 'Критическая лихорадка',
    'room.combat': 'Бой',
    'room.elite': 'Элита',
    'room.treasure': 'Лечение',
    'room.boss': 'Босс',
    'meta.memoryCells': 'Клетки памяти',
    'meta.vaccination': 'Вакцинация',
    'ability.phagocytosis': 'Фагоцитоз (базовая атака)',
    'ability.dash': 'Амебоидное движение (рывок)',
    'ability.chargeDash': 'Ложноножки (заряженный рывок)',
    'ability.oxidativeBurst': 'Окислительный взрыв (АФК)',
    'ability.lysozymeBurst': 'Залп лизоцима',
    'hero.macrophage': 'Макрофаг',
    'hero.neutrophil': 'Нейтрофил',
    'ability.bite': 'Укус (нейтрофил)',
    'ability.neutrophilBurst': 'Взрыв ценой здоровья (нейтрофил)',
    'ability.net': 'Сеть из ДНК (NET)',
    'biome.epithelium': 'Кожа',
    'biome.lung': 'Лёгкие',
    'resource.atp': 'АТФ',
    'mechanic.microscope': 'Ложные цвета (СЭМ)',
  },
  inGame: {
    'upgrade.opsonin':
        'Попадания метят цель — она получает {{balance.opsonizedDamageTakenMulti|pctDelta}} урона в течение {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Попадания замедляют цель на {{balance.slowedSpeedMulti|pctLess}} на {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} урона, но каждый выстрел повышает температуру.',
    'upgrade.treg':
        'Температура падает на {{balance.tregDecayBonus|degC}}/с быстрее.',
    'upgrade.mitochondrie':
        'Спецатака стоит на {{balance.mitochondrieCostMulti|pctLess}} меньше АТФ.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} к максимуму зарядов рывка.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} к базовому урону снарядов.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} к скорости базовой атаки.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} к дальности, с которой к тебе плывёт АТФ.',
    'upgrade.neutralizace':
        'Удары ранят тебя на {{balance.neutralizaceDamageMulti|pctLess}} меньше.',
    'upgrade.hojeni':
        'Каждая пройденная волна возвращает {{balance.hojeniHealPerWave|int}} здоровья.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} к урону импульса окислительного взрыва.',
    'hero.macrophage':
        'Выносливый, атакует издалека. Круг: залп за ATP. Взмах туда и обратно: отталкивание.',
    'hero.neutrophil':
        'Быстрый и хрупкий, кусает вблизи. Круг: взрыв ценой здоровья. Взмах туда и обратно: сеть.',
    'biome.epithelium':
        'Рана на коже, полная бактерий.',
    'biome.lung':
        'Грипп размножается в клетках. Уничтожь их, пока они не лопнули.',
  },
);
