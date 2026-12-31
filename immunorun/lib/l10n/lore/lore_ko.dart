// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreKo = LoreTable(
  names: {
    'upgrade.opsonin': '옵소닌화 (IgG)',
    'upgrade.histamin': '히스타민',
    'upgrade.pyrogen': '발열원 (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': '미토콘드리아',
    'upgrade.membrana': '막 유동성',
    'upgrade.cytotoxin': '세포독성 과립',
    'upgrade.interferon': '인터페론 감마 (IFN-γ)',
    'upgrade.chemotaxe': '화학주성',
    'upgrade.neutralizace': '중화 (IgA)',
    'upgrade.hojeni': '치유 대식세포 (M2)',
    'upgrade.nadph': 'NADPH 산화효소 (ROS)',
    'enemy.swarmer': '무리 (구균)',
    'enemy.tank': '바이오필름 (포도상구균 덩어리)',
    'enemy.boss': '황색포도상구균 (보스)',
    'enemy.boss.phase2': '황색포도상구균 — 2단계',
    'enemy.virus': '독감 바이러스',
    'enemy.boss.flu': '거대 독감 바이러스 (보스)',
    'mechanic.infection': '감염된 세포',
    'status.opsonized': '표시됨 (옵소닌화)',
    'status.slowed': '느려짐',
    'status.trapped': '그물에 걸림 (NET)',
    'damage.kinetic': '물리 피해',
    'damage.inflammatory': '염증 피해',
    'mechanic.fever': '발열',
    'fever.normo': '정상 체온',
    'fever.febrile': '미열',
    'fever.hyper': '고열',
    'fever.critical': '위험한 고열',
    'room.combat': '전투',
    'room.elite': '엘리트',
    'room.treasure': '회복',
    'room.boss': '보스',
    'meta.memoryCells': '기억 세포',
    'meta.vaccination': '예방 접종',
    'ability.phagocytosis': '식세포 작용 (기본 공격)',
    'ability.dash': '아메바 운동 (대시)',
    'ability.chargeDash': '위족 (충전 대시)',
    'ability.oxidativeBurst': '산화적 폭발 (ROS)',
    'ability.lysozymeBurst': '라이소자임 일제 사격',
    'hero.macrophage': '대식세포',
    'hero.neutrophil': '호중구',
    'ability.bite': '물기 (호중구)',
    'ability.neutrophilBurst': '체력을 쓰는 폭발 (호중구)',
    'ability.net': 'DNA 그물 (NET)',
    'biome.epithelium': '피부',
    'biome.lung': '폐',
    'resource.atp': 'ATP',
    'mechanic.microscope': '가짜 색 (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        '공격이 대상을 표시해요 — {{balance.opsonizedDuration|s}} 동안 받는 피해 {{balance.opsonizedDamageTakenMulti|pctDelta}}.',
    'upgrade.histamin':
        '공격이 대상을 {{balance.slowedDuration|s}} 동안 {{balance.slowedSpeedMulti|pctLess}} 느리게 해요.',
    'upgrade.pyrogen':
        '피해 {{balance.pyrogenDamageMulti|pctDelta}}, 하지만 쏠 때마다 열이 올라요.',
    'upgrade.treg':
        '열이 초당 {{balance.tregDecayBonus|degC}} 더 빨리 내려가요.',
    'upgrade.mitochondrie':
        '특수 공격의 ATP 소모가 {{balance.mitochondrieCostMulti|pctLess}} 줄어요.',
    'upgrade.membrana':
        '최대 대시 충전 +{{balance.membranaExtraDashCharges|int}}.',
    'upgrade.cytotoxin':
        '투사체 기본 피해 {{balance.cytotoxinDamageMulti|pctDelta}}.',
    'upgrade.interferon':
        '기본 공격 속도 {{balance.interferonFireRateMulti|pctDelta}}.',
    'upgrade.chemotaxe':
        'ATP가 끌려오는 범위 {{balance.chemotaxeMagnetMulti|pctDelta}}.',
    'upgrade.neutralizace':
        '맞을 때 받는 피해가 {{balance.neutralizaceDamageMulti|pctLess}} 줄어요.',
    'upgrade.hojeni':
        '웨이브를 끝낼 때마다 체력을 {{balance.hojeniHealPerWave|int}} 회복해요.',
    'upgrade.nadph':
        '산화적 폭발 파동의 피해 {{balance.nadphPulseMulti|pctDelta}}.',
    'hero.macrophage':
        '튼튼하고 멀리서 공격합니다. 원 그리기: ATP를 쓰는 일제 사격. 왕복 플릭: 밀쳐내기.',
    'hero.neutrophil':
        '빠르지만 약하고 가까이에서 뭅니다. 원 그리기: 체력을 쓰는 폭발. 왕복 플릭: 그물.',
    'biome.epithelium':
        '세균으로 가득한 피부 상처.',
    'biome.lung':
        '독감은 세포 안에서 늘어난다. 터지기 전에 파괴하자.',
  },
);
