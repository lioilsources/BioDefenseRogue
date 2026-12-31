// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreJa = LoreTable(
  names: {
    'upgrade.opsonin': 'オプソニン化（IgG）',
    'upgrade.histamin': 'ヒスタミン',
    'upgrade.pyrogen': '発熱物質（IL-6）',
    'upgrade.treg': 'Treg（IL-10）',
    'upgrade.mitochondrie': 'ミトコンドリア',
    'upgrade.membrana': '膜の流動性',
    'upgrade.cytotoxin': '細胞傷害性顆粒',
    'upgrade.interferon': 'インターフェロンγ（IFN-γ）',
    'upgrade.chemotaxe': '走化性',
    'upgrade.neutralizace': '中和（IgA）',
    'upgrade.hojeni': '治癒マクロファージ（M2）',
    'upgrade.nadph': 'NADPHオキシダーゼ（ROS）',
    'enemy.swarmer': '群れ（球菌）',
    'enemy.tank': 'バイオフィルム（ブドウ球菌の塊）',
    'enemy.boss': '黄色ブドウ球菌（ボス）',
    'enemy.boss.phase2': '黄色ブドウ球菌 — 第2形態',
    'enemy.virus': 'インフルエンザウイルス',
    'enemy.boss.flu': '巨大インフルエンザウイルス（ボス）',
    'mechanic.infection': '感染細胞',
    'status.opsonized': 'マーク済み（オプソニン化）',
    'status.slowed': '減速',
    'status.trapped': '網に捕まった（NET）',
    'damage.kinetic': '物理ダメージ',
    'damage.inflammatory': '炎症ダメージ',
    'mechanic.fever': '発熱',
    'fever.normo': '平熱',
    'fever.febrile': '微熱',
    'fever.hyper': '高熱',
    'fever.critical': '危険な高熱',
    'room.combat': '戦闘',
    'room.elite': 'エリート',
    'room.treasure': '回復',
    'room.boss': 'ボス',
    'meta.memoryCells': '記憶細胞',
    'meta.vaccination': 'ワクチン接種',
    'ability.phagocytosis': '食作用（通常攻撃）',
    'ability.dash': 'アメーバ運動（ダッシュ）',
    'ability.chargeDash': '仮足（チャージダッシュ）',
    'ability.oxidativeBurst': '酸化的バースト（ROS）',
    'ability.lysozymeBurst': 'リゾチーム一斉射撃',
    'hero.macrophage': 'マクロファージ',
    'hero.neutrophil': '好中球',
    'ability.bite': 'かみつき（好中球）',
    'ability.neutrophilBurst': '体力と引き換えのバースト（好中球）',
    'ability.net': 'DNAの網（NET）',
    'biome.epithelium': '皮膚',
    'biome.lung': '肺',
    'resource.atp': 'ATP',
    'mechanic.microscope': '疑似カラー（SEM）',
  },
  inGame: {
    'upgrade.opsonin':
        '攻撃が標的にマークを付け、{{balance.opsonizedDuration|s}}の間、受けるダメージが{{balance.opsonizedDamageTakenMulti|pctDelta}}。',
    'upgrade.histamin':
        '攻撃が標的を{{balance.slowedDuration|s}}の間、{{balance.slowedSpeedMulti|pctLess}}減速させる。',
    'upgrade.pyrogen':
        'ダメージ{{balance.pyrogenDamageMulti|pctDelta}}。ただし撃つたびに熱が上がる。',
    'upgrade.treg':
        '熱が毎秒{{balance.tregDecayBonus|degC}}早く下がる。',
    'upgrade.mitochondrie':
        '特殊攻撃のATPコストが{{balance.mitochondrieCostMulti|pctLess}}減る。',
    'upgrade.membrana':
        'ダッシュの最大チャージ+{{balance.membranaExtraDashCharges|int}}。',
    'upgrade.cytotoxin':
        '弾の基本ダメージ{{balance.cytotoxinDamageMulti|pctDelta}}。',
    'upgrade.interferon':
        '通常攻撃の速さ{{balance.interferonFireRateMulti|pctDelta}}。',
    'upgrade.chemotaxe':
        'ATPを引き寄せる範囲{{balance.chemotaxeMagnetMulti|pctDelta}}。',
    'upgrade.neutralizace':
        '受けるダメージが{{balance.neutralizaceDamageMulti|pctLess}}減る。',
    'upgrade.hojeni':
        'ウェーブをクリアするたびに体力が{{balance.hojeniHealPerWave|int}}回復する。',
    'upgrade.nadph':
        '酸化的バーストのパルスダメージ{{balance.nadphPulseMulti|pctDelta}}。',
    'hero.macrophage':
        '頑丈で、遠くから攻撃。円を描く：ATPを使う一斉射撃。往復フリック：押し返し。',
    'hero.neutrophil':
        '速いがもろく、近くでかみつく。円を描く：体力を使うバースト。往復フリック：網。',
    'biome.epithelium':
        '細菌だらけの皮膚の傷。',
    'biome.lung':
        'インフルエンザは細胞の中で増える。破裂する前に倒そう。',
  },
);
