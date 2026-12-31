// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreId = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonisasi (IgG)',
    'upgrade.histamin': 'Histamin',
    'upgrade.pyrogen': 'Pirogen (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitokondria',
    'upgrade.membrana': 'Fluiditas membran',
    'upgrade.cytotoxin': 'Granula sitotoksik',
    'upgrade.interferon': 'Interferon gama (IFN-γ)',
    'upgrade.chemotaxe': 'Kemotaksis',
    'upgrade.neutralizace': 'Netralisasi (IgA)',
    'upgrade.hojeni': 'Makrofag penyembuh (M2)',
    'upgrade.nadph': 'NADPH oksidase (ROS)',
    'enemy.swarmer': 'Kawanan (kokus)',
    'enemy.tank': 'Biofilm (gumpalan stafilokokus)',
    'enemy.boss': 'Stafilokokus emas (bos)',
    'enemy.boss.phase2': 'Stafilokokus emas — fase kedua',
    'enemy.virus': 'Virus flu',
    'enemy.boss.flu': 'Virus flu raksasa (bos)',
    'mechanic.infection': 'Sel terinfeksi',
    'status.opsonized': 'Ditandai (teropsonisasi)',
    'status.slowed': 'Melambat',
    'status.trapped': 'Terjerat jaring (NET)',
    'damage.kinetic': 'Kerusakan fisik',
    'damage.inflammatory': 'Kerusakan peradangan',
    'mechanic.fever': 'Demam',
    'fever.normo': 'Suhu normal',
    'fever.febrile': 'Demam ringan',
    'fever.hyper': 'Demam tinggi',
    'fever.critical': 'Demam kritis',
    'room.combat': 'Pertarungan',
    'room.elite': 'Elite',
    'room.treasure': 'Penyembuhan',
    'room.boss': 'Bos',
    'meta.memoryCells': 'Sel memori',
    'meta.vaccination': 'Vaksinasi',
    'ability.phagocytosis': 'Fagositosis (serangan dasar)',
    'ability.dash': 'Gerak ameboid (dash)',
    'ability.chargeDash': 'Kaki semu (dash bertenaga)',
    'ability.oxidativeBurst': 'Ledakan oksidatif (ROS)',
    'ability.lysozymeBurst': 'Salvo lisozim',
    'hero.macrophage': 'Makrofag',
    'hero.neutrophil': 'Neutrofil',
    'ability.bite': 'Gigitan (neutrofil)',
    'ability.neutrophilBurst': 'Ledakan dengan bayaran nyawa (neutrofil)',
    'ability.net': 'Jaring DNA (NET)',
    'biome.epithelium': 'Kulit',
    'biome.lung': 'Paru-paru',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Warna palsu (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'Serangan menandai target — ia menerima {{balance.opsonizedDamageTakenMulti|pctDelta}} kerusakan selama {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Serangan memperlambat target sebesar {{balance.slowedSpeedMulti|pctLess}} selama {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} kerusakan, tetapi setiap tembakan menaikkan demam.',
    'upgrade.treg':
        'Demam turun {{balance.tregDecayBonus|degC}}/dtk lebih cepat.',
    'upgrade.mitochondrie':
        'Serangan khusus memakai ATP {{balance.mitochondrieCostMulti|pctLess}} lebih sedikit.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} muatan dash maksimum.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} kerusakan dasar proyektil.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} kecepatan serangan dasar.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} jangkauan asal ATP hanyut ke arahmu.',
    'upgrade.neutralizace':
        'Serangan melukaimu {{balance.neutralizaceDamageMulti|pctLess}} lebih sedikit.',
    'upgrade.hojeni':
        'Setiap gelombang yang selesai memulihkan {{balance.hojeniHealPerWave|int}} kesehatan.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} kerusakan dari denyut ledakan oksidatif.',
    'hero.macrophage':
        'Tangguh, menyerang dari jauh. Lingkaran: tembakan beruntun memakai ATP. Jentik bolak-balik: dorongan.',
    'hero.neutrophil':
        'Cepat dan rapuh, menggigit dari dekat. Lingkaran: ledakan yang memakan nyawa. Jentik bolak-balik: jaring.',
    'biome.epithelium':
        'Luka di kulit yang penuh bakteri.',
    'biome.lung':
        'Flu berkembang biak di dalam sel. Hancurkan sebelum pecah.',
  },
);
