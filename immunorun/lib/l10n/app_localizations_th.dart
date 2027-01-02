// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Thai (`th`).
class AppLocalizationsTh extends AppLocalizations {
  AppLocalizationsTh([String locale = 'th']) : super(locale);

  @override
  String get menuSubtitle => 'เซลล์ภูมิคุ้มกันปะทะการติดเชื้อ';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  HP สูงสุด +$hp';
  }

  @override
  String get menuStartRun => 'เริ่มรอบ';

  @override
  String get menuBook => 'สารานุกรม';

  @override
  String get menuSoundOn => 'เสียง: เปิด';

  @override
  String get menuSoundOff => 'เสียง: ปิด';

  @override
  String get menuStatsOn => 'สถิติ: เปิด';

  @override
  String get menuStatsOff => 'สถิติ: ปิด';

  @override
  String get menuRate => 'ให้คะแนนเกม';

  @override
  String get pauseTitle => 'หยุดชั่วคราว';

  @override
  String get pauseResume => 'เล่นต่อ';

  @override
  String get pauseRestart => 'เริ่มรอบใหม่';

  @override
  String get backToMenu => 'กลับไปที่เมนู';

  @override
  String get gameOverTitle => 'จบเกม';

  @override
  String gameOverWaves(int count) {
    return 'รอดมาได้: $count ระลอก';
  }

  @override
  String get gameOverInstant => 'คุณล้มลงทันที';

  @override
  String get gameOverCause => 'อะไรทำให้ฉันตาย?';

  @override
  String get gameOverRetry => 'ลองอีกครั้ง';

  @override
  String get runWonTitle => 'ได้รับภูมิคุ้มกันแล้ว';

  @override
  String get runWonSubtitle => 'กำจัดเชื้อโรคแล้ว ร่างกายรอดชีวิต';

  @override
  String get runWonNewRun => 'รอบใหม่';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'เซลล์ความจำ +$count',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'ครั้งหน้า: มีภูมิคุ้มกันต่อ $enemy (ความเสียหาย $bonus)';
  }

  @override
  String get roomChoiceTitle => 'เลือกเส้นทาง';

  @override
  String get upgradeChoiceTitle => 'เลือกไซโทไคน์ / ตัวรับ';

  @override
  String get upgradeInfoTooltip => 'นี่คืออะไร? (สารานุกรม)';

  @override
  String hudStartingIn(int secs) {
    return 'เริ่มใน $secs วิ';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'ระลอก $wave ใน $secs วิ';
  }

  @override
  String hudWave(String wave) {
    return 'ระลอก $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'ระลอก $wave — เคลียร์แล้ว!';
  }

  @override
  String bookToastOne(String name) {
    return 'หน้าใหม่ในหนังสือ: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'หน้าใหม่ในหนังสือ: $name และอื่นๆ ($count)';
  }

  @override
  String get tutorialMove => 'ลากนิ้วเพื่อว่ายน้ำ';

  @override
  String get tutorialDash => 'ปัดเร็ว ๆ เพื่อหลบ';

  @override
  String get tutorialNova => 'วาดวงกลมเพื่อยิงรอบทิศ';

  @override
  String get tutorialGate => 'เคลียร์แล้ว! ตามลูกศรไปที่ประตู';

  @override
  String shopBuy(String price) {
    return 'ซื้อในราคา $price';
  }

  @override
  String get shopOnce => 'ซื้อครั้งเดียว ไม่มีการสมัครสมาชิก';

  @override
  String get shopRestore => 'กู้คืนการซื้อ';

  @override
  String get shopPassInfo =>
      'ซื้อครั้งเดียว ปลดล็อกเนื้อหาแบบชำระเงินในทุกแอปของ Ol1n ที่รองรับ Pass';

  @override
  String get shopPending =>
      'การชำระเงินกำลังรอการอนุมัติ เนื้อหาจะปลดล็อกเมื่อเสร็จสิ้น';

  @override
  String get shopFailed => 'ซื้อไม่สำเร็จ ลองอีกครั้ง';

  @override
  String get shopNothing => 'ไม่มีรายการซื้อให้กู้คืน';

  @override
  String get shopLocked => 'ล็อกอยู่';

  @override
  String get menuControls => 'การควบคุม';

  @override
  String get tutorialCharge =>
      'ปัดเร็ว ๆ สองครั้งทางเดียวกันเพื่อพุ่งทะลุศัตรู';

  @override
  String get tutorialReturn => 'ปัดไปแล้วกลับเพื่อผลักศัตรูออกไป';

  @override
  String get tutorialBurst =>
      'วาดวงกลมเพื่อระเบิดรอบตัวโดยเสียพลังชีวิตเล็กน้อย';

  @override
  String get tutorialNet => 'ปัดไปแล้วกลับเพื่อจับศัตรูด้วยตาข่าย';

  @override
  String get controlsAuto => 'คุณโจมตีอัตโนมัติเมื่อศัตรูอยู่ใกล้';

  @override
  String get controlsSupplies =>
      'จุดด้านล่างคือจำนวนครั้งที่หลบได้ แถบสีฟ้าคือพลังงานสำหรับท่าพิเศษ';
}
