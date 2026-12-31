// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreTr = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonizasyon (IgG)',
    'upgrade.histamin': 'Histamin',
    'upgrade.pyrogen': 'Pirojen (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitokondri',
    'upgrade.membrana': 'Zar akışkanlığı',
    'upgrade.cytotoxin': 'Sitotoksik granüller',
    'upgrade.interferon': 'İnterferon gama (IFN-γ)',
    'upgrade.chemotaxe': 'Kemotaksi',
    'upgrade.neutralizace': 'Nötralizasyon (IgA)',
    'upgrade.hojeni': 'İyileştirici makrofajlar (M2)',
    'upgrade.nadph': 'NADPH oksidaz (ROS)',
    'enemy.swarmer': 'Sürü (koklar)',
    'enemy.tank': 'Biyofilm (stafilokok kümesi)',
    'enemy.boss': 'Altın stafilokok (boss)',
    'enemy.boss.phase2': 'Altın stafilokok — ikinci aşama',
    'enemy.virus': 'Grip virüsü',
    'enemy.boss.flu': 'Dev grip virüsü (boss)',
    'mechanic.infection': 'Enfekte hücre',
    'status.opsonized': 'İşaretli (opsonize)',
    'status.slowed': 'Yavaşlamış',
    'status.trapped': 'Ağa yakalandı (NET)',
    'damage.kinetic': 'Fiziksel hasar',
    'damage.inflammatory': 'İltihabi hasar',
    'mechanic.fever': 'Ateş',
    'fever.normo': 'Normal sıcaklık',
    'fever.febrile': 'Hafif ateş',
    'fever.hyper': 'Yüksek ateş',
    'fever.critical': 'Kritik ateş',
    'room.combat': 'Savaş',
    'room.elite': 'Elit',
    'room.treasure': 'İyileşme',
    'room.boss': 'Boss',
    'meta.memoryCells': 'Bellek hücreleri',
    'meta.vaccination': 'Aşılama',
    'ability.phagocytosis': 'Fagositoz (temel saldırı)',
    'ability.dash': 'Amipsi hareket (atılma)',
    'ability.chargeDash': 'Yalancı ayaklar (yüklü atılma)',
    'ability.oxidativeBurst': 'Oksidatif patlama (ROS)',
    'ability.lysozymeBurst': 'Lizozim yaylımı',
    'hero.macrophage': 'Makrofaj',
    'hero.neutrophil': 'Nötrofil',
    'ability.bite': 'Isırık (nötrofil)',
    'ability.neutrophilBurst': 'Can karşılığı patlama (nötrofil)',
    'ability.net': 'DNA ağı (NET)',
    'biome.epithelium': 'Deri',
    'biome.lung': 'Akciğerler',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Sahte renkler (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'Vuruşlar hedefi işaretler — {{balance.opsonizedDuration|s}} boyunca {{balance.opsonizedDamageTakenMulti|pctDelta}} hasar alır.',
    'upgrade.histamin':
        'Vuruşlar hedefi {{balance.slowedDuration|s}} boyunca {{balance.slowedSpeedMulti|pctLess}} yavaşlatır.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} hasar, ama her atış ateşi yükseltir.',
    'upgrade.treg':
        'Ateş saniyede {{balance.tregDecayBonus|degC}} daha hızlı düşer.',
    'upgrade.mitochondrie':
        'Özel saldırı {{balance.mitochondrieCostMulti|pctLess}} daha az ATP harcar.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} maksimum atılma hakkı.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} temel mermi hasarı.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} temel saldırı hızı.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} ATP\'nin sana süzüldüğü menzil.',
    'upgrade.neutralizace':
        'Darbeler sana {{balance.neutralizaceDamageMulti|pctLess}} daha az zarar verir.',
    'upgrade.hojeni':
        'Temizlenen her dalga {{balance.hojeniHealPerWave|int}} can geri verir.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} oksidatif patlama dalgası hasarı.',
    'hero.macrophage':
        'Dayanıklı, uzaktan saldırır. Daire: ATP karşılığı yaylım ateşi. İleri geri fiske: geri itme.',
    'hero.neutrophil':
        'Hızlı ve kırılgan, yakından ısırır. Daire: cana mal olan patlama. İleri geri fiske: ağ.',
    'biome.epithelium':
        'Deride bakteri dolu bir yara.',
    'biome.lung':
        'Grip hücrelerin içinde çoğalır. Patlamadan önce onları yok et.',
  },
);
