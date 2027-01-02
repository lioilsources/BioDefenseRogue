// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Urdu (`ur`).
class AppLocalizationsUr extends AppLocalizations {
  AppLocalizationsUr([String locale = 'ur']) : super(locale);

  @override
  String get menuSubtitle => 'مدافعتی خلیہ بمقابلہ انفیکشن';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp زیادہ سے زیادہ HP';
  }

  @override
  String get menuStartRun => 'رن شروع کریں';

  @override
  String get menuBook => 'لغت';

  @override
  String get menuSoundOn => 'آواز: آن';

  @override
  String get menuSoundOff => 'آواز: آف';

  @override
  String get menuStatsOn => 'اعداد و شمار: آن';

  @override
  String get menuStatsOff => 'اعداد و شمار: آف';

  @override
  String get menuRate => 'گیم کی ریٹنگ دیں';

  @override
  String get pauseTitle => 'وقفہ';

  @override
  String get pauseResume => 'جاری رکھیں';

  @override
  String get pauseRestart => 'رن دوبارہ شروع کریں';

  @override
  String get backToMenu => 'مینو پر واپس';

  @override
  String get gameOverTitle => 'کھیل ختم';

  @override
  String gameOverWaves(int count) {
    return 'جھیلی گئی لہریں: $count';
  }

  @override
  String get gameOverInstant => 'تم فوراً گر گئے۔';

  @override
  String get gameOverCause => 'مجھے کس نے ہرایا؟';

  @override
  String get gameOverRetry => 'دوبارہ کوشش کریں';

  @override
  String get runWonTitle => 'مدافعت حاصل';

  @override
  String get runWonSubtitle => 'جراثیم تباہ ہو گیا۔ میزبان بچ گیا۔';

  @override
  String get runWonNewRun => 'نیا رن';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count یادداشتی خلیے',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'اگلی بار: مدافعت — $enemy ($bonus نقصان)';
  }

  @override
  String get roomChoiceTitle => 'راستہ چنیں';

  @override
  String get upgradeChoiceTitle => 'سائٹوکائن / ریسیپٹر چنیں';

  @override
  String get upgradeInfoTooltip => 'یہ کیا ہے؟ (لغت)';

  @override
  String hudStartingIn(int secs) {
    return '$secs سیکنڈ میں شروع';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'لہر $wave — $secs سیکنڈ میں';
  }

  @override
  String hudWave(String wave) {
    return 'لہر $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'لہر $wave — صاف!';
  }

  @override
  String bookToastOne(String name) {
    return 'کتاب میں نیا صفحہ: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'کتاب میں نئے صفحات: $name اور دیگر ($count)';
  }

  @override
  String get tutorialMove => 'تیرنے کے لیے انگلی گھسیٹیں';

  @override
  String get tutorialDash => 'بچنے کے لیے تیزی سے سوائپ کریں';

  @override
  String get tutorialNova => 'چاروں طرف حملے کے لیے دائرہ بنائیں';

  @override
  String get tutorialGate => 'سب صاف! تیر کے پیچھے دروازے تک جائیں';

  @override
  String shopBuy(String price) {
    return '$price میں خریدیں';
  }

  @override
  String get shopOnce => 'ایک بار کی خریداری، کوئی سبسکرپشن نہیں۔';

  @override
  String get shopRestore => 'خریداریاں بحال کریں';

  @override
  String get shopPassInfo =>
      'ایک خریداری سے Pass کو سپورٹ کرنے والی تمام Ol1n ایپس کا بامعاوضہ مواد کھل جاتا ہے۔';

  @override
  String get shopPending =>
      'ادائیگی منظوری کی منتظر ہے۔ مکمل ہونے پر مواد کھل جائے گا۔';

  @override
  String get shopFailed => 'خریداری مکمل نہیں ہوئی۔ دوبارہ کوشش کریں۔';

  @override
  String get shopNothing => 'بحال کرنے کے لیے کوئی خریداری نہیں۔';

  @override
  String get shopLocked => 'مقفل';

  @override
  String get menuControls => 'کنٹرولز';

  @override
  String get tutorialCharge =>
      'دشمنوں کو چیرنے کے لیے ایک ہی سمت میں دو بار تیزی سے سوائپ کریں';

  @override
  String get tutorialReturn => 'دشمنوں کو دھکیلنے کے لیے آگے پیچھے سوائپ کریں';

  @override
  String get tutorialBurst =>
      'تھوڑی صحت کے بدلے اپنے گرد دھماکے کے لیے دائرہ بنائیں';

  @override
  String get tutorialNet =>
      'دشمنوں کو جال میں پھنسانے کے لیے آگے پیچھے سوائپ کریں';

  @override
  String get controlsAuto => 'دشمن قریب ہو تو حملہ خود بخود ہوتا ہے۔';

  @override
  String get controlsSupplies =>
      'نیچے کے نقطے آپ کے بچاؤ کے جھٹکے ہیں۔ نیلی پٹی خاص حملوں کی توانائی ہے۔';
}
