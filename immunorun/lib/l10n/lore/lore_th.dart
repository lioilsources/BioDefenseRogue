// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreTh = LoreTable(
  names: {
    'upgrade.opsonin': 'ออปโซไนเซชัน (IgG)',
    'upgrade.histamin': 'ฮิสตามีน',
    'upgrade.pyrogen': 'สารก่อไข้ (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'ไมโทคอนเดรีย',
    'upgrade.membrana': 'ความลื่นไหลของเยื่อหุ้ม',
    'upgrade.cytotoxin': 'แกรนูลพิษต่อเซลล์',
    'upgrade.interferon': 'อินเตอร์เฟียรอนแกมมา (IFN-γ)',
    'upgrade.chemotaxe': 'เคโมแทกซิส',
    'upgrade.neutralizace': 'การลบล้างฤทธิ์ (IgA)',
    'upgrade.hojeni': 'แมโครฟาจสมานแผล (M2)',
    'upgrade.nadph': 'เอนไซม์ NADPH ออกซิเดส (ROS)',
    'enemy.swarmer': 'ฝูง (ค็อกไค)',
    'enemy.tank': 'ไบโอฟิล์ม (กลุ่มสแตฟิโลค็อกคัส)',
    'enemy.boss': 'สแตฟิโลค็อกคัสสีทอง (บอส)',
    'enemy.boss.phase2': 'สแตฟิโลค็อกคัสสีทอง — ระยะที่สอง',
    'enemy.virus': 'ไวรัสไข้หวัดใหญ่',
    'enemy.boss.flu': 'ไวรัสไข้หวัดใหญ่ยักษ์ (บอส)',
    'mechanic.infection': 'เซลล์ติดเชื้อ',
    'status.opsonized': 'ถูกทำเครื่องหมาย (ออปโซไนซ์)',
    'status.slowed': 'ช้าลง',
    'status.trapped': 'ติดตาข่าย (NET)',
    'damage.kinetic': 'ความเสียหายทางกายภาพ',
    'damage.inflammatory': 'ความเสียหายจากการอักเสบ',
    'mechanic.fever': 'ไข้',
    'fever.normo': 'อุณหภูมิปกติ',
    'fever.febrile': 'ไข้ต่ำ',
    'fever.hyper': 'ไข้สูง',
    'fever.critical': 'ไข้วิกฤต',
    'room.combat': 'ต่อสู้',
    'room.elite': 'อีลิต',
    'room.treasure': 'รักษา',
    'room.boss': 'บอส',
    'meta.memoryCells': 'เซลล์ความจำ',
    'meta.vaccination': 'การฉีดวัคซีน',
    'ability.phagocytosis': 'ฟาโกไซโทซิส (การโจมตีพื้นฐาน)',
    'ability.dash': 'การเคลื่อนที่แบบอะมีบา (พุ่งตัว)',
    'ability.chargeDash': 'เท้าเทียม (พุ่งตัวแบบชาร์จ)',
    'ability.oxidativeBurst': 'การระเบิดออกซิเดชัน (ROS)',
    'ability.lysozymeBurst': 'การยิงไลโซไซม์ชุด',
    'hero.macrophage': 'แมคโครฟาจ',
    'hero.neutrophil': 'นิวโทรฟิล',
    'ability.bite': 'กัด (นิวโทรฟิล)',
    'ability.neutrophilBurst': 'ระเบิดแลกพลังชีวิต (นิวโทรฟิล)',
    'ability.net': 'ตาข่าย DNA (NET)',
    'biome.epithelium': 'ผิวหนัง',
    'biome.lung': 'ปอด',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'สีเทียม (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'การโจมตีจะทำเครื่องหมายเป้าหมาย — รับความเสียหาย {{balance.opsonizedDamageTakenMulti|pctDelta}} เป็นเวลา {{balance.opsonizedDuration|s}}',
    'upgrade.histamin':
        'การโจมตีทำให้เป้าหมายช้าลง {{balance.slowedSpeedMulti|pctLess}} เป็นเวลา {{balance.slowedDuration|s}}',
    'upgrade.pyrogen':
        'ความเสียหาย {{balance.pyrogenDamageMulti|pctDelta}} แต่ทุกนัดที่ยิงทำให้ไข้สูงขึ้น',
    'upgrade.treg':
        'ไข้ลดลงเร็วขึ้น {{balance.tregDecayBonus|degC}} ต่อวินาที',
    'upgrade.mitochondrie':
        'การโจมตีพิเศษใช้ ATP น้อยลง {{balance.mitochondrieCostMulti|pctLess}}',
    'upgrade.membrana':
        'จำนวนพุ่งตัวสูงสุด +{{balance.membranaExtraDashCharges|int}}',
    'upgrade.cytotoxin':
        'ความเสียหายพื้นฐานของกระสุน {{balance.cytotoxinDamageMulti|pctDelta}}',
    'upgrade.interferon':
        'ความเร็วการโจมตีพื้นฐาน {{balance.interferonFireRateMulti|pctDelta}}',
    'upgrade.chemotaxe':
        'ระยะที่ ATP ลอยเข้าหาคุณ {{balance.chemotaxeMagnetMulti|pctDelta}}',
    'upgrade.neutralizace':
        'คุณเจ็บจากการโดนโจมตีน้อยลง {{balance.neutralizaceDamageMulti|pctLess}}',
    'upgrade.hojeni':
        'ผ่านแต่ละคลื่นแล้วฟื้นพลังชีวิต {{balance.hojeniHealPerWave|int}}',
    'upgrade.nadph':
        'ความเสียหายของคลื่นระเบิดออกซิเดชัน {{balance.nadphPulseMulti|pctDelta}}',
    'hero.macrophage':
        'ทนทาน โจมตีจากระยะไกล วาดวงกลม: ยิงรอบตัวโดยใช้ ATP ปัดไปกลับ: ผลักศัตรู',
    'hero.neutrophil':
        'เร็วแต่เปราะบาง กัดในระยะประชิด วาดวงกลม: ระเบิดที่เสียพลังชีวิต ปัดไปกลับ: ตาข่าย',
    'biome.epithelium':
        'บาดแผลที่ผิวหนังเต็มไปด้วยแบคทีเรีย',
    'biome.lung':
        'ไข้หวัดใหญ่เพิ่มจำนวนในเซลล์ ทำลายเซลล์ก่อนที่จะแตก',
  },
);
