// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Malay (`ms`).
class AppLocalizationsMs extends AppLocalizations {
  AppLocalizationsMs([String locale = 'ms']) : super(locale);

  @override
  String get menuSubtitle => 'Sel imun lawan jangkitan';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp HP maks';
  }

  @override
  String get menuStartRun => 'MULA LARIAN';

  @override
  String get menuBook => 'LEKSIKON';

  @override
  String get menuSoundOn => 'BUNYI: HIDUP';

  @override
  String get menuSoundOff => 'BUNYI: MATI';

  @override
  String get menuStatsOn => 'STATISTIK: HIDUP';

  @override
  String get menuStatsOff => 'STATISTIK: MATI';

  @override
  String get menuRate => 'NILAI PERMAINAN';

  @override
  String get pauseTitle => 'JEDA';

  @override
  String get pauseResume => 'SAMBUNG';

  @override
  String get pauseRestart => 'MULA SEMULA';

  @override
  String get backToMenu => 'KEMBALI KE MENU';

  @override
  String get gameOverTitle => 'PERMAINAN TAMAT';

  @override
  String gameOverWaves(int count) {
    return 'Gelombang yang ditempuh: $count';
  }

  @override
  String get gameOverInstant => 'Anda tumbang serta-merta.';

  @override
  String get gameOverCause => 'APA YANG MEMBUNUH SAYA?';

  @override
  String get gameOverRetry => 'CUBA LAGI';

  @override
  String get runWonTitle => 'IMUNITI DICAPAI';

  @override
  String get runWonSubtitle => 'Patogen dimusnahkan. Perumah terselamat.';

  @override
  String get runWonNewRun => 'LARIAN BAHARU';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count sel memori',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'Lain kali: imun terhadap $enemy ($bonus kerosakan)';
  }

  @override
  String get roomChoiceTitle => 'PILIH LALUAN';

  @override
  String get upgradeChoiceTitle => 'PILIH SITOKIN / RESEPTOR';

  @override
  String get upgradeInfoTooltip => 'Apakah ini? (Leksikon)';

  @override
  String hudStartingIn(int secs) {
    return 'BERMULA DALAM $secs saat';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'GELOMBANG $wave DALAM $secs saat';
  }

  @override
  String hudWave(String wave) {
    return 'GELOMBANG $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'GELOMBANG $wave — DIBERSIHKAN!';
  }

  @override
  String bookToastOne(String name) {
    return 'Halaman baharu dalam buku: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Halaman baharu dalam buku: $name dan lain-lain ($count)';
  }

  @override
  String get tutorialMove => 'Seret untuk berenang';

  @override
  String get tutorialDash => 'Leret pantas untuk mengelak';

  @override
  String get tutorialNova => 'Lukis bulatan untuk menyerang semua arah';

  @override
  String get tutorialGate => 'Bersih! Ikut anak panah ke pintu gerbang';

  @override
  String shopBuy(String price) {
    return 'BELI PADA $price';
  }

  @override
  String get shopOnce => 'Pembelian sekali sahaja, tiada langganan.';

  @override
  String get shopRestore => 'PULIHKAN PEMBELIAN';

  @override
  String get shopPassInfo =>
      'Satu pembelian membuka kandungan berbayar dalam semua apl Ol1n yang menyokong Pass.';

  @override
  String get shopPending =>
      'Pembayaran menunggu kelulusan. Kandungan akan dibuka setelah selesai.';

  @override
  String get shopFailed => 'Pembelian tidak berjaya. Cuba lagi.';

  @override
  String get shopNothing => 'Tiada pembelian untuk dipulihkan.';

  @override
  String get shopLocked => 'Berkunci';

  @override
  String get menuControls => 'KAWALAN';

  @override
  String get tutorialCharge =>
      'Leret pantas dua kali ke arah sama untuk merempuh musuh';

  @override
  String get tutorialReturn => 'Leret pergi dan balik untuk menolak musuh';

  @override
  String get tutorialBurst =>
      'Lukis bulatan untuk meletup di sekeliling anda dengan sedikit nyawa';

  @override
  String get tutorialNet =>
      'Leret pergi dan balik untuk memerangkap musuh dalam jaring';

  @override
  String get controlsAuto =>
      'Anda menyerang secara automatik apabila musuh dekat.';

  @override
  String get controlsSupplies =>
      'Titik di bawah ialah baki elakan anda. Bar biru ialah tenaga untuk serangan khas.';
}
