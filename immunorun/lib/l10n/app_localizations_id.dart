// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get menuSubtitle => 'Sel imun lawan infeksi';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp HP maks';
  }

  @override
  String get menuStartRun => 'MULAI RUN';

  @override
  String get menuBook => 'LEKSIKON';

  @override
  String get menuSoundOn => 'SUARA: AKTIF';

  @override
  String get menuSoundOff => 'SUARA: MATI';

  @override
  String get menuStatsOn => 'STATISTIK: AKTIF';

  @override
  String get menuStatsOff => 'STATISTIK: MATI';

  @override
  String get menuRate => 'BERI NILAI';

  @override
  String get pauseTitle => 'JEDA';

  @override
  String get pauseResume => 'LANJUTKAN';

  @override
  String get pauseRestart => 'ULANGI RUN';

  @override
  String get backToMenu => 'KEMBALI KE MENU';

  @override
  String get gameOverTitle => 'PERMAINAN BERAKHIR';

  @override
  String gameOverWaves(int count) {
    return 'Gelombang yang dilalui: $count';
  }

  @override
  String get gameOverInstant => 'Kamu langsung tumbang.';

  @override
  String get gameOverCause => 'APA YANG MEMBUNUHKU?';

  @override
  String get gameOverRetry => 'COBA LAGI';

  @override
  String get runWonTitle => 'IMUNITAS TERCAPAI';

  @override
  String get runWonSubtitle => 'Patogen dihancurkan. Inang selamat.';

  @override
  String get runWonNewRun => 'RUN BARU';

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
    return 'Lain kali: kebal terhadap $enemy ($bonus kerusakan)';
  }

  @override
  String get roomChoiceTitle => 'PILIH JALAN';

  @override
  String get upgradeChoiceTitle => 'PILIH SITOKIN / RESEPTOR';

  @override
  String get upgradeInfoTooltip => 'Apa ini? (Leksikon)';

  @override
  String hudStartingIn(int secs) {
    return 'MULAI DALAM $secs dtk';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'GELOMBANG $wave DALAM $secs dtk';
  }

  @override
  String hudWave(String wave) {
    return 'GELOMBANG $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'GELOMBANG $wave — BERSIH!';
  }

  @override
  String bookToastOne(String name) {
    return 'Halaman baru di buku: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Halaman baru di buku: $name dan lainnya ($count)';
  }

  @override
  String get tutorialMove => 'Seret untuk berenang';

  @override
  String get tutorialDash => 'Jentik cepat untuk menghindar';

  @override
  String get tutorialNova => 'Gambar lingkaran untuk menyerang ke segala arah';

  @override
  String get tutorialGate => 'Bersih! Ikuti panah ke gerbang';

  @override
  String shopBuy(String price) {
    return 'BELI SEHARGA $price';
  }

  @override
  String get shopOnce => 'Pembelian sekali saja, tanpa langganan.';

  @override
  String get shopRestore => 'PULIHKAN PEMBELIAN';

  @override
  String get shopPassInfo =>
      'Satu pembelian membuka konten berbayar di semua aplikasi Ol1n yang mendukung Pass.';

  @override
  String get shopPending =>
      'Pembayaran menunggu persetujuan. Konten akan terbuka setelah selesai.';

  @override
  String get shopFailed => 'Pembelian gagal. Coba lagi.';

  @override
  String get shopNothing => 'Tidak ada pembelian untuk dipulihkan.';

  @override
  String get shopLocked => 'Terkunci';

  @override
  String get menuControls => 'KONTROL';

  @override
  String get tutorialCharge =>
      'Jentik dua kali ke arah yang sama untuk menembus musuh';

  @override
  String get tutorialReturn =>
      'Jentik bolak-balik untuk mendorong musuh menjauh';

  @override
  String get tutorialBurst =>
      'Gambar lingkaran untuk meledak di sekitarmu dengan sedikit nyawa';

  @override
  String get tutorialNet =>
      'Jentik bolak-balik untuk menjerat musuh dalam jaring';

  @override
  String get controlsAuto => 'Kamu menyerang otomatis saat musuh dekat.';

  @override
  String get controlsSupplies =>
      'Titik di bawah adalah jatah menghindarmu. Bilah biru adalah energi untuk serangan khusus.';
}
