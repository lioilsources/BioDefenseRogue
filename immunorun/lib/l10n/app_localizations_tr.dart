// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get menuSubtitle => 'Bağışıklık hücresi enfeksiyona karşı';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp maks. HP';
  }

  @override
  String get menuStartRun => 'OYUNA BAŞLA';

  @override
  String get menuBook => 'SÖZLÜK';

  @override
  String get menuSoundOn => 'SES: AÇIK';

  @override
  String get menuSoundOff => 'SES: KAPALI';

  @override
  String get menuStatsOn => 'İSTATİSTİK: AÇIK';

  @override
  String get menuStatsOff => 'İSTATİSTİK: KAPALI';

  @override
  String get menuRate => 'OYUNU DEĞERLENDİR';

  @override
  String get pauseTitle => 'DURAKLATILDI';

  @override
  String get pauseResume => 'DEVAM ET';

  @override
  String get pauseRestart => 'YENİDEN BAŞLAT';

  @override
  String get backToMenu => 'MENÜYE DÖN';

  @override
  String get gameOverTitle => 'OYUN BİTTİ';

  @override
  String gameOverWaves(int count) {
    return 'Atlatılan dalga: $count';
  }

  @override
  String get gameOverInstant => 'Hemen düştün.';

  @override
  String get gameOverCause => 'BENİ NE ÖLDÜRDÜ?';

  @override
  String get gameOverRetry => 'TEKRAR DENE';

  @override
  String get runWonTitle => 'BAĞIŞIKLIK KAZANILDI';

  @override
  String get runWonSubtitle => 'Patojen yok edildi. Konak hayatta kaldı.';

  @override
  String get runWonNewRun => 'YENİ OYUN';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count bellek hücresi',
      one: '+$count bellek hücresi',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'Bir dahaki sefere: bağışıklık — $enemy ($bonus hasar)';
  }

  @override
  String get roomChoiceTitle => 'YOLUNU SEÇ';

  @override
  String get upgradeChoiceTitle => 'SİTOKİN / RESEPTÖR SEÇ';

  @override
  String get upgradeInfoTooltip => 'Bu nedir? (Sözlük)';

  @override
  String hudStartingIn(int secs) {
    return '$secs sn SONRA BAŞLIYOR';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return '$wave. DALGA $secs sn SONRA';
  }

  @override
  String hudWave(String wave) {
    return '$wave. DALGA';
  }

  @override
  String hudWaveCleared(int wave) {
    return '$wave. DALGA — TEMİZLENDİ!';
  }

  @override
  String bookToastOne(String name) {
    return 'Kitapta yeni sayfa: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Kitapta yeni sayfalar: $name ve diğerleri ($count)';
  }

  @override
  String get tutorialMove => 'Yüzmek için parmağını sürükle';

  @override
  String get tutorialDash => 'Kaçmak için hızla kaydır';

  @override
  String get tutorialNova => 'Her yöne saldırmak için daire çiz';

  @override
  String get tutorialGate => 'Temizlendi! Oku izleyip kapıya git';

  @override
  String shopBuy(String price) {
    return '$price KARŞILIĞINDA AL';
  }

  @override
  String get shopOnce => 'Tek seferlik satın alma, abonelik yok.';

  @override
  String get shopRestore => 'SATIN ALIMLARI GERİ YÜKLE';

  @override
  String get shopPassInfo =>
      'Tek bir satın alma, Pass\'i destekleyen tüm Ol1n uygulamalarındaki ücretli içeriği açar.';

  @override
  String get shopPending =>
      'Ödeme onay bekliyor. Tamamlanınca içerik açılacak.';

  @override
  String get shopFailed => 'Satın alma tamamlanamadı. Tekrar dene.';

  @override
  String get shopNothing => 'Geri yüklenecek satın alma yok.';

  @override
  String get shopLocked => 'Kilitli';

  @override
  String get menuControls => 'KONTROLLER';

  @override
  String get tutorialCharge =>
      'Düşmanları yarıp geçmek için aynı yöne iki kez hızla kaydır';

  @override
  String get tutorialReturn => 'Düşmanları itmek için ileri geri kaydır';

  @override
  String get tutorialBurst =>
      'Biraz can karşılığında çevrende patlama için daire çiz';

  @override
  String get tutorialNet => 'Düşmanları ağa düşürmek için ileri geri kaydır';

  @override
  String get controlsAuto => 'Düşman yakındayken otomatik saldırırsın.';

  @override
  String get controlsSupplies =>
      'Alttaki noktalar kaçış hakların. Mavi çubuk özel saldırıların enerjisi.';
}
