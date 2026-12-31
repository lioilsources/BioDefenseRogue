// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreZh = LoreTable(
  names: {
    'upgrade.opsonin': '调理作用（IgG）',
    'upgrade.histamin': '组胺',
    'upgrade.pyrogen': '致热原（IL-6）',
    'upgrade.treg': 'Treg（IL-10）',
    'upgrade.mitochondrie': '线粒体',
    'upgrade.membrana': '膜流动性',
    'upgrade.cytotoxin': '细胞毒性颗粒',
    'upgrade.interferon': 'γ干扰素（IFN-γ）',
    'upgrade.chemotaxe': '趋化作用',
    'upgrade.neutralizace': '中和作用（IgA）',
    'upgrade.hojeni': '修复型巨噬细胞（M2）',
    'upgrade.nadph': 'NADPH 氧化酶（ROS）',
    'enemy.swarmer': '菌群（球菌）',
    'enemy.tank': '生物膜（葡萄球菌团）',
    'enemy.boss': '金黄色葡萄球菌（首领）',
    'enemy.boss.phase2': '金黄色葡萄球菌 — 第二阶段',
    'enemy.virus': '流感病毒',
    'enemy.boss.flu': '巨型流感病毒（首领）',
    'mechanic.infection': '被感染的细胞',
    'status.opsonized': '已标记（被调理）',
    'status.slowed': '减速',
    'status.trapped': '被网困住（NET）',
    'damage.kinetic': '物理伤害',
    'damage.inflammatory': '炎症伤害',
    'mechanic.fever': '发烧',
    'fever.normo': '正常体温',
    'fever.febrile': '低烧',
    'fever.hyper': '高烧',
    'fever.critical': '危险高烧',
    'room.combat': '战斗',
    'room.elite': '精英',
    'room.treasure': '治疗',
    'room.boss': '首领',
    'meta.memoryCells': '记忆细胞',
    'meta.vaccination': '接种疫苗',
    'ability.phagocytosis': '吞噬作用（基础攻击）',
    'ability.dash': '变形运动（冲刺）',
    'ability.chargeDash': '伪足（蓄力冲刺）',
    'ability.oxidativeBurst': '氧化爆发（ROS）',
    'ability.lysozymeBurst': '溶菌酶齐射',
    'hero.macrophage': '巨噬细胞',
    'hero.neutrophil': '中性粒细胞',
    'ability.bite': '撕咬（中性粒细胞）',
    'ability.neutrophilBurst': '以生命换取的爆发（中性粒细胞）',
    'ability.net': 'DNA 之网（NET）',
    'biome.epithelium': '皮肤',
    'biome.lung': '肺部',
    'resource.atp': 'ATP',
    'mechanic.microscope': '伪彩色（SEM）',
  },
  inGame: {
    'upgrade.opsonin':
        '命中会标记目标，在 {{balance.opsonizedDuration|s}} 内受到的伤害 {{balance.opsonizedDamageTakenMulti|pctDelta}}。',
    'upgrade.histamin':
        '命中使目标减速 {{balance.slowedSpeedMulti|pctLess}}，持续 {{balance.slowedDuration|s}}。',
    'upgrade.pyrogen':
        '伤害 {{balance.pyrogenDamageMulti|pctDelta}}，但每次射击都会让体温升高。',
    'upgrade.treg':
        '体温每秒多下降 {{balance.tregDecayBonus|degC}}。',
    'upgrade.mitochondrie':
        '特殊攻击消耗的 ATP 减少 {{balance.mitochondrieCostMulti|pctLess}}。',
    'upgrade.membrana':
        '冲刺最大次数 +{{balance.membranaExtraDashCharges|int}}。',
    'upgrade.cytotoxin':
        '弹体基础伤害 {{balance.cytotoxinDamageMulti|pctDelta}}。',
    'upgrade.interferon':
        '基础攻击速度 {{balance.interferonFireRateMulti|pctDelta}}。',
    'upgrade.chemotaxe':
        '吸引 ATP 的范围 {{balance.chemotaxeMagnetMulti|pctDelta}}。',
    'upgrade.neutralizace':
        '受击时受到的伤害减少 {{balance.neutralizaceDamageMulti|pctLess}}。',
    'upgrade.hojeni':
        '每清除一波敌人恢复 {{balance.hojeniHealPerWave|int}} 点生命。',
    'upgrade.nadph':
        '氧化爆发脉冲伤害 {{balance.nadphPulseMulti|pctDelta}}。',
    'hero.macrophage':
        '坚韧，远程攻击。画圈：消耗 ATP 齐射。来回轻扫：击退敌人。',
    'hero.neutrophil':
        '迅速但脆弱，近身撕咬。画圈：消耗生命的爆发。来回轻扫：撒网。',
    'biome.epithelium':
        '皮肤上的伤口，满是细菌。',
    'biome.lung':
        '流感在细胞里繁殖。在细胞破裂前消灭它们。',
  },
);
