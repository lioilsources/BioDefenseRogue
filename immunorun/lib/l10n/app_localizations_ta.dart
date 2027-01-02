// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Tamil (`ta`).
class AppLocalizationsTa extends AppLocalizations {
  AppLocalizationsTa([String locale = 'ta']) : super(locale);

  @override
  String get menuSubtitle => 'நோய் எதிர்ப்பு செல் vs. தொற்று';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp அதிகபட்ச HP';
  }

  @override
  String get menuStartRun => 'ரன் தொடங்கு';

  @override
  String get menuBook => 'அகராதி';

  @override
  String get menuSoundOn => 'ஒலி: இயக்கு';

  @override
  String get menuSoundOff => 'ஒலி: அணை';

  @override
  String get menuStatsOn => 'புள்ளிவிவரம்: இயக்கு';

  @override
  String get menuStatsOff => 'புள்ளிவிவரம்: அணை';

  @override
  String get menuRate => 'கேமை மதிப்பிடுக';

  @override
  String get pauseTitle => 'இடைநிறுத்தம்';

  @override
  String get pauseResume => 'தொடர்';

  @override
  String get pauseRestart => 'ரன் மீண்டும் தொடங்கு';

  @override
  String get backToMenu => 'மெனுவுக்குத் திரும்பு';

  @override
  String get gameOverTitle => 'ஆட்டம் முடிந்தது';

  @override
  String gameOverWaves(int count) {
    return 'தாங்கிய அலைகள்: $count';
  }

  @override
  String get gameOverInstant => 'நீ உடனே விழுந்துவிட்டாய்.';

  @override
  String get gameOverCause => 'என்னை எது வீழ்த்தியது?';

  @override
  String get gameOverRetry => 'மீண்டும் முயல்';

  @override
  String get runWonTitle => 'நோய் எதிர்ப்பு அடைந்தது';

  @override
  String get runWonSubtitle => 'நோய்க்கிருமி அழிந்தது. உடல் பிழைத்தது.';

  @override
  String get runWonNewRun => 'புதிய ரன்';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count நினைவு செல்கள்',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'அடுத்த முறை: நோய் எதிர்ப்பு — $enemy ($bonus சேதம்)';
  }

  @override
  String get roomChoiceTitle => 'பாதையைத் தேர்ந்தெடு';

  @override
  String get upgradeChoiceTitle => 'சைட்டோகைன் / ஏற்பியைத் தேர்ந்தெடு';

  @override
  String get upgradeInfoTooltip => 'இது என்ன? (அகராதி)';

  @override
  String hudStartingIn(int secs) {
    return '$secs வினாடியில் தொடக்கம்';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'அலை $wave — $secs வினாடியில்';
  }

  @override
  String hudWave(String wave) {
    return 'அலை $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'அலை $wave — சுத்தம்!';
  }

  @override
  String bookToastOne(String name) {
    return 'புத்தகத்தில் புதிய பக்கம்: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'புத்தகத்தில் புதிய பக்கங்கள்: $name மற்றும் பல ($count)';
  }

  @override
  String get tutorialMove => 'நீந்த விரலை இழுக்கவும்';

  @override
  String get tutorialDash => 'தப்பிக்க வேகமாக ஸ்வைப் செய்யவும்';

  @override
  String get tutorialNova => 'சுற்றிலும் தாக்க வட்டம் வரையவும்';

  @override
  String get tutorialGate =>
      'எல்லாம் சுத்தம்! அம்பைப் பின்தொடர்ந்து வாயிலுக்குச் செல்லவும்';

  @override
  String shopBuy(String price) {
    return '$price-க்கு வாங்கு';
  }

  @override
  String get shopOnce => 'ஒருமுறை வாங்குதல், சந்தா இல்லை.';

  @override
  String get shopRestore => 'வாங்கியவற்றை மீட்டெடு';

  @override
  String get shopPassInfo =>
      'ஒரு முறை வாங்கினால், Pass-ஐ ஆதரிக்கும் எல்லா Ol1n ஆப்ஸிலும் கட்டண உள்ளடக்கம் திறக்கும்.';

  @override
  String get shopPending =>
      'கட்டணம் ஒப்புதலுக்காகக் காத்திருக்கிறது. முடிந்ததும் உள்ளடக்கம் திறக்கும்.';

  @override
  String get shopFailed => 'வாங்க முடியவில்லை. மீண்டும் முயலவும்.';

  @override
  String get shopNothing => 'மீட்டெடுக்க எதுவும் இல்லை.';

  @override
  String get shopLocked => 'பூட்டப்பட்டது';

  @override
  String get menuControls => 'கட்டுப்பாடுகள்';

  @override
  String get tutorialCharge =>
      'எதிரிகளைத் துளைக்க ஒரே திசையில் இருமுறை வேகமாக ஸ்வைப் செய்யவும்';

  @override
  String get tutorialReturn =>
      'எதிரிகளைத் தள்ள முன்னும் பின்னும் ஸ்வைப் செய்யவும்';

  @override
  String get tutorialBurst =>
      'சிறிது ஆரோக்கியத்திற்குச் சுற்றிலும் வெடிக்க வட்டம் வரையவும்';

  @override
  String get tutorialNet =>
      'எதிரிகளை வலையில் பிடிக்க முன்னும் பின்னும் ஸ்வைப் செய்யவும்';

  @override
  String get controlsAuto =>
      'எதிரி அருகில் இருந்தால் தாக்குதல் தானாக நடக்கும்.';

  @override
  String get controlsSupplies =>
      'கீழே உள்ள புள்ளிகள் உங்கள் தப்பித்தல்கள். நீலப் பட்டை சிறப்புத் தாக்குதல்களுக்கான ஆற்றல்.';
}
