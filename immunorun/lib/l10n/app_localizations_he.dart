// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get menuSubtitle => 'תא חיסוני נגד זיהום';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp HP מרבי';
  }

  @override
  String get menuStartRun => 'התחל ריצה';

  @override
  String get menuBook => 'לקסיקון';

  @override
  String get menuSoundOn => 'צליל: פועל';

  @override
  String get menuSoundOff => 'צליל: כבוי';

  @override
  String get menuStatsOn => 'סטטיסטיקה: פועל';

  @override
  String get menuStatsOff => 'סטטיסטיקה: כבוי';

  @override
  String get menuRate => 'דרגו את המשחק';

  @override
  String get pauseTitle => 'השהיה';

  @override
  String get pauseResume => 'המשך';

  @override
  String get pauseRestart => 'התחל ריצה מחדש';

  @override
  String get backToMenu => 'חזרה לתפריט';

  @override
  String get gameOverTitle => 'המשחק נגמר';

  @override
  String gameOverWaves(int count) {
    return 'גלים ששרדת: $count';
  }

  @override
  String get gameOverInstant => 'נפלת מיד.';

  @override
  String get gameOverCause => 'מה הרג אותי?';

  @override
  String get gameOverRetry => 'נסה שוב';

  @override
  String get runWonTitle => 'החסינות הושגה';

  @override
  String get runWonSubtitle => 'הפתוגן הושמד. המאכסן שרד.';

  @override
  String get runWonNewRun => 'ריצה חדשה';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count תאי זיכרון',
      two: '+$count תאי זיכרון',
      one: '+תא זיכרון אחד',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'בפעם הבאה: חסינות — $enemy ($bonus נזק)';
  }

  @override
  String get roomChoiceTitle => 'בחר דרך';

  @override
  String get upgradeChoiceTitle => 'בחר ציטוקין / קולטן';

  @override
  String get upgradeInfoTooltip => 'מה זה? (לקסיקון)';

  @override
  String hudStartingIn(int secs) {
    return 'מתחילים בעוד $secs שנ׳';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'גל $wave בעוד $secs שנ׳';
  }

  @override
  String hudWave(String wave) {
    return 'גל $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'גל $wave — נוקה!';
  }

  @override
  String bookToastOne(String name) {
    return 'עמוד חדש בספר: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'עמודים חדשים בספר: $name ועוד ($count)';
  }

  @override
  String get tutorialMove => 'גררו את האצבע כדי לשחות';

  @override
  String get tutorialDash => 'החליקו מהר כדי להתחמק';

  @override
  String get tutorialNova => 'ציירו עיגול לירי לכל הכיוונים';

  @override
  String get tutorialGate => 'הכול נקי! עקבו אחרי החץ אל השער';

  @override
  String shopBuy(String price) {
    return 'קנייה ב-$price';
  }

  @override
  String get shopOnce => 'רכישה חד-פעמית, ללא מינוי.';

  @override
  String get shopRestore => 'שחזור רכישות';

  @override
  String get shopPassInfo =>
      'רכישה אחת פותחת את התוכן בתשלום בכל האפליקציות של Ol1n שתומכות ב-Pass.';

  @override
  String get shopPending => 'התשלום ממתין לאישור. התוכן ייפתח כשהוא יושלם.';

  @override
  String get shopFailed => 'הרכישה לא הושלמה. נסו שוב.';

  @override
  String get shopNothing => 'אין רכישות לשחזור.';

  @override
  String get shopLocked => 'נעול';

  @override
  String get menuControls => 'שליטה';

  @override
  String get tutorialCharge =>
      'החליקו מהר פעמיים באותו כיוון כדי לפרוץ דרך אויבים';

  @override
  String get tutorialReturn => 'החליקו הלוך ושוב כדי להדוף אויבים';

  @override
  String get tutorialBurst => 'ציירו עיגול לפיצוץ סביבכם תמורת מעט בריאות';

  @override
  String get tutorialNet => 'החליקו הלוך ושוב כדי ללכוד אויבים ברשת';

  @override
  String get controlsAuto => 'התקיפה אוטומטית כשאויב קרוב.';

  @override
  String get controlsSupplies =>
      'הנקודות למטה הן ההתחמקויות שלכם. הפס הכחול הוא אנרגיה להתקפות מיוחדות.';
}
