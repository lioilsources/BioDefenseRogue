// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Panjabi Punjabi (`pa`).
class AppLocalizationsPa extends AppLocalizations {
  AppLocalizationsPa([String locale = 'pa']) : super(locale);

  @override
  String get menuSubtitle => 'ਰੋਗ-ਰੋਧਕ ਸੈੱਲ ਬਨਾਮ ਲਾਗ';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp ਵੱਧ ਤੋਂ ਵੱਧ HP';
  }

  @override
  String get menuStartRun => 'ਰਨ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get menuBook => 'ਸ਼ਬਦਕੋਸ਼';

  @override
  String get menuSoundOn => 'ਆਵਾਜ਼: ਚਾਲੂ';

  @override
  String get menuSoundOff => 'ਆਵਾਜ਼: ਬੰਦ';

  @override
  String get menuStatsOn => 'ਅੰਕੜੇ: ਚਾਲੂ';

  @override
  String get menuStatsOff => 'ਅੰਕੜੇ: ਬੰਦ';

  @override
  String get menuRate => 'ਗੇਮ ਨੂੰ ਰੇਟ ਕਰੋ';

  @override
  String get pauseTitle => 'ਰੁਕਿਆ';

  @override
  String get pauseResume => 'ਜਾਰੀ ਰੱਖੋ';

  @override
  String get pauseRestart => 'ਰਨ ਮੁੜ ਸ਼ੁਰੂ ਕਰੋ';

  @override
  String get backToMenu => 'ਮੀਨੂ \'ਤੇ ਵਾਪਸ';

  @override
  String get gameOverTitle => 'ਖੇਡ ਖਤਮ';

  @override
  String gameOverWaves(int count) {
    return 'ਝੱਲੀਆਂ ਲਹਿਰਾਂ: $count';
  }

  @override
  String get gameOverInstant => 'ਤੁਸੀਂ ਤੁਰੰਤ ਡਿੱਗ ਪਏ।';

  @override
  String get gameOverCause => 'ਮੈਨੂੰ ਕਿਸ ਨੇ ਹਰਾਇਆ?';

  @override
  String get gameOverRetry => 'ਫਿਰ ਕੋਸ਼ਿਸ਼ ਕਰੋ';

  @override
  String get runWonTitle => 'ਰੋਗ-ਰੋਧਕਤਾ ਹਾਸਲ';

  @override
  String get runWonSubtitle => 'ਰੋਗਾਣੂ ਨਸ਼ਟ ਹੋ ਗਿਆ। ਮੇਜ਼ਬਾਨ ਬਚ ਗਿਆ।';

  @override
  String get runWonNewRun => 'ਨਵਾਂ ਰਨ';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count ਯਾਦ ਸੈੱਲ',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'ਅਗਲੀ ਵਾਰ: ਰੋਗ-ਰੋਧਕਤਾ — $enemy ($bonus ਨੁਕਸਾਨ)';
  }

  @override
  String get roomChoiceTitle => 'ਰਾਹ ਚੁਣੋ';

  @override
  String get upgradeChoiceTitle => 'ਸਾਈਟੋਕਾਈਨ / ਰਿਸੈਪਟਰ ਚੁਣੋ';

  @override
  String get upgradeInfoTooltip => 'ਇਹ ਕੀ ਹੈ? (ਸ਼ਬਦਕੋਸ਼)';

  @override
  String hudStartingIn(int secs) {
    return '$secs ਸਕਿੰਟ ਵਿੱਚ ਸ਼ੁਰੂ';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'ਲਹਿਰ $wave — $secs ਸਕਿੰਟ ਵਿੱਚ';
  }

  @override
  String hudWave(String wave) {
    return 'ਲਹਿਰ $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'ਲਹਿਰ $wave — ਸਾਫ਼!';
  }

  @override
  String bookToastOne(String name) {
    return 'ਕਿਤਾਬ ਵਿੱਚ ਨਵਾਂ ਪੰਨਾ: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'ਕਿਤਾਬ ਵਿੱਚ ਨਵੇਂ ਪੰਨੇ: $name ਅਤੇ ਹੋਰ ($count)';
  }

  @override
  String get tutorialMove => 'ਤੈਰਨ ਲਈ ਉਂਗਲ ਖਿੱਚੋ';

  @override
  String get tutorialDash => 'ਬਚਣ ਲਈ ਤੇਜ਼ੀ ਨਾਲ ਸਵਾਈਪ ਕਰੋ';

  @override
  String get tutorialNova => 'ਚਾਰੇ ਪਾਸੇ ਹਮਲੇ ਲਈ ਚੱਕਰ ਬਣਾਓ';

  @override
  String get tutorialGate => 'ਸਭ ਸਾਫ਼! ਤੀਰ ਦੇ ਪਿੱਛੇ ਦਰਵਾਜ਼ੇ ਤੱਕ ਜਾਓ';

  @override
  String shopBuy(String price) {
    return '$price ਵਿੱਚ ਖਰੀਦੋ';
  }

  @override
  String get shopOnce => 'ਇੱਕ ਵਾਰ ਦੀ ਖਰੀਦ, ਕੋਈ ਸਬਸਕ੍ਰਿਪਸ਼ਨ ਨਹੀਂ।';

  @override
  String get shopRestore => 'ਖਰੀਦਾਂ ਮੁੜ-ਬਹਾਲ ਕਰੋ';

  @override
  String get shopPassInfo =>
      'ਇੱਕ ਖਰੀਦ ਨਾਲ Pass ਦਾ ਸਮਰਥਨ ਕਰਨ ਵਾਲੀਆਂ ਸਾਰੀਆਂ Ol1n ਐਪਾਂ ਦੀ ਭੁਗਤਾਨ ਵਾਲੀ ਸਮੱਗਰੀ ਖੁੱਲ੍ਹ ਜਾਂਦੀ ਹੈ।';

  @override
  String get shopPending =>
      'ਭੁਗਤਾਨ ਮਨਜ਼ੂਰੀ ਦੀ ਉਡੀਕ ਵਿੱਚ ਹੈ। ਪੂਰਾ ਹੋਣ \'ਤੇ ਸਮੱਗਰੀ ਖੁੱਲ੍ਹ ਜਾਵੇਗੀ।';

  @override
  String get shopFailed => 'ਖਰੀਦ ਪੂਰੀ ਨਹੀਂ ਹੋਈ। ਦੁਬਾਰਾ ਕੋਸ਼ਿਸ਼ ਕਰੋ।';

  @override
  String get shopNothing => 'ਮੁੜ-ਬਹਾਲ ਕਰਨ ਲਈ ਕੋਈ ਖਰੀਦ ਨਹੀਂ।';

  @override
  String get shopLocked => 'ਲਾਕ ਹੈ';

  @override
  String get menuControls => 'ਕੰਟਰੋਲ';

  @override
  String get tutorialCharge =>
      'ਦੁਸ਼ਮਣਾਂ ਨੂੰ ਚੀਰਨ ਲਈ ਇੱਕੋ ਦਿਸ਼ਾ ਵਿੱਚ ਦੋ ਵਾਰ ਤੇਜ਼ੀ ਨਾਲ ਸਵਾਈਪ ਕਰੋ';

  @override
  String get tutorialReturn => 'ਦੁਸ਼ਮਣਾਂ ਨੂੰ ਦੂਰ ਧੱਕਣ ਲਈ ਅੱਗੇ-ਪਿੱਛੇ ਸਵਾਈਪ ਕਰੋ';

  @override
  String get tutorialBurst => 'ਥੋੜ੍ਹੀ ਸਿਹਤ ਬਦਲੇ ਆਲੇ-ਦੁਆਲੇ ਧਮਾਕੇ ਲਈ ਚੱਕਰ ਬਣਾਓ';

  @override
  String get tutorialNet =>
      'ਦੁਸ਼ਮਣਾਂ ਨੂੰ ਜਾਲ ਵਿੱਚ ਫਸਾਉਣ ਲਈ ਅੱਗੇ-ਪਿੱਛੇ ਸਵਾਈਪ ਕਰੋ';

  @override
  String get controlsAuto => 'ਦੁਸ਼ਮਣ ਨੇੜੇ ਹੋਵੇ ਤਾਂ ਹਮਲਾ ਆਪਣੇ-ਆਪ ਹੁੰਦਾ ਹੈ।';

  @override
  String get controlsSupplies =>
      'ਹੇਠਲੇ ਬਿੰਦੂ ਤੁਹਾਡੇ ਬਚਾਅ ਦੇ ਝਟਕੇ ਹਨ। ਨੀਲੀ ਪੱਟੀ ਖ਼ਾਸ ਹਮਲਿਆਂ ਦੀ ਊਰਜਾ ਹੈ।';
}
