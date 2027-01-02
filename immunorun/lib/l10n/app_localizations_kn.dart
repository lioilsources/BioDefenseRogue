// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Kannada (`kn`).
class AppLocalizationsKn extends AppLocalizations {
  AppLocalizationsKn([String locale = 'kn']) : super(locale);

  @override
  String get menuSubtitle => 'ರೋಗನಿರೋಧಕ ಕೋಶ vs. ಸೋಂಕು';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp ಗರಿಷ್ಠ HP';
  }

  @override
  String get menuStartRun => 'ರನ್ ಆರಂಭಿಸು';

  @override
  String get menuBook => 'ನಿಘಂಟು';

  @override
  String get menuSoundOn => 'ಧ್ವನಿ: ಆನ್';

  @override
  String get menuSoundOff => 'ಧ್ವನಿ: ಆಫ್';

  @override
  String get menuStatsOn => 'ಅಂಕಿಅಂಶ: ಆನ್';

  @override
  String get menuStatsOff => 'ಅಂಕಿಅಂಶ: ಆಫ್';

  @override
  String get menuRate => 'ಆಟವನ್ನು ರೇಟ್ ಮಾಡಿ';

  @override
  String get pauseTitle => 'ವಿರಾಮ';

  @override
  String get pauseResume => 'ಮುಂದುವರಿಸು';

  @override
  String get pauseRestart => 'ರನ್ ಮತ್ತೆ ಆರಂಭಿಸು';

  @override
  String get backToMenu => 'ಮೆನುಗೆ ಹಿಂತಿರುಗು';

  @override
  String get gameOverTitle => 'ಆಟ ಮುಗಿಯಿತು';

  @override
  String gameOverWaves(int count) {
    return 'ತಡೆದುಕೊಂಡ ಅಲೆಗಳು: $count';
  }

  @override
  String get gameOverInstant => 'ನೀನು ತಕ್ಷಣ ಬಿದ್ದೆ.';

  @override
  String get gameOverCause => 'ನನ್ನನ್ನು ಯಾವುದು ಸೋಲಿಸಿತು?';

  @override
  String get gameOverRetry => 'ಮತ್ತೆ ಪ್ರಯತ್ನಿಸು';

  @override
  String get runWonTitle => 'ರೋಗನಿರೋಧಕತೆ ಸಾಧಿಸಲಾಯಿತು';

  @override
  String get runWonSubtitle => 'ರೋಗಕಾರಕ ನಾಶವಾಯಿತು. ಆತಿಥೇಯ ಬದುಕುಳಿಯಿತು.';

  @override
  String get runWonNewRun => 'ಹೊಸ ರನ್';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count ಸ್ಮೃತಿ ಕೋಶಗಳು',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'ಮುಂದಿನ ಬಾರಿ: ರೋಗನಿರೋಧಕತೆ — $enemy ($bonus ಹಾನಿ)';
  }

  @override
  String get roomChoiceTitle => 'ದಾರಿ ಆರಿಸು';

  @override
  String get upgradeChoiceTitle => 'ಸೈಟೋಕೈನ್ / ಗ್ರಾಹಕ ಆರಿಸು';

  @override
  String get upgradeInfoTooltip => 'ಇದು ಏನು? (ನಿಘಂಟು)';

  @override
  String hudStartingIn(int secs) {
    return '$secs ಸೆಕೆಂಡಿನಲ್ಲಿ ಆರಂಭ';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'ಅಲೆ $wave — $secs ಸೆಕೆಂಡಿನಲ್ಲಿ';
  }

  @override
  String hudWave(String wave) {
    return 'ಅಲೆ $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'ಅಲೆ $wave — ಸ್ವಚ್ಛ!';
  }

  @override
  String bookToastOne(String name) {
    return 'ಪುಸ್ತಕದಲ್ಲಿ ಹೊಸ ಪುಟ: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'ಪುಸ್ತಕದಲ್ಲಿ ಹೊಸ ಪುಟಗಳು: $name ಮತ್ತು ಇನ್ನಷ್ಟು ($count)';
  }

  @override
  String get tutorialMove => 'ಈಜಲು ಬೆರಳನ್ನು ಎಳೆಯಿರಿ';

  @override
  String get tutorialDash => 'ತಪ್ಪಿಸಿಕೊಳ್ಳಲು ವೇಗವಾಗಿ ಸ್ವೈಪ್ ಮಾಡಿ';

  @override
  String get tutorialNova => 'ಎಲ್ಲ ಕಡೆ ದಾಳಿಗೆ ವೃತ್ತ ಬರೆಯಿರಿ';

  @override
  String get tutorialGate => 'ಎಲ್ಲವೂ ಸ್ವಚ್ಛ! ಬಾಣವನ್ನು ಅನುಸರಿಸಿ ದ್ವಾರಕ್ಕೆ ಹೋಗಿ';

  @override
  String shopBuy(String price) {
    return '$price ಗೆ ಖರೀದಿಸಿ';
  }

  @override
  String get shopOnce => 'ಒಂದು ಬಾರಿಯ ಖರೀದಿ, ಚಂದಾದಾರಿಕೆ ಇಲ್ಲ.';

  @override
  String get shopRestore => 'ಖರೀದಿಗಳನ್ನು ಮರುಸ್ಥಾಪಿಸಿ';

  @override
  String get shopPassInfo =>
      'ಒಂದು ಖರೀದಿಯು Pass ಅನ್ನು ಬೆಂಬಲಿಸುವ ಎಲ್ಲಾ Ol1n ಆ್ಯಪ್‌ಗಳ ಪಾವತಿಸಿದ ವಿಷಯವನ್ನು ತೆರೆಯುತ್ತದೆ.';

  @override
  String get shopPending =>
      'ಪಾವತಿಯು ಅನುಮೋದನೆಗಾಗಿ ಕಾಯುತ್ತಿದೆ. ಪೂರ್ಣಗೊಂಡ ನಂತರ ವಿಷಯ ತೆರೆಯುತ್ತದೆ.';

  @override
  String get shopFailed => 'ಖರೀದಿ ಪೂರ್ಣಗೊಳ್ಳಲಿಲ್ಲ. ಮತ್ತೆ ಪ್ರಯತ್ನಿಸಿ.';

  @override
  String get shopNothing => 'ಮರುಸ್ಥಾಪಿಸಲು ಯಾವುದೇ ಖರೀದಿಗಳಿಲ್ಲ.';

  @override
  String get shopLocked => 'ಲಾಕ್ ಆಗಿದೆ';

  @override
  String get menuControls => 'ನಿಯಂತ್ರಣಗಳು';

  @override
  String get tutorialCharge =>
      'ಶತ್ರುಗಳನ್ನು ಭೇದಿಸಲು ಒಂದೇ ದಿಕ್ಕಿನಲ್ಲಿ ಎರಡು ಬಾರಿ ವೇಗವಾಗಿ ಸ್ವೈಪ್ ಮಾಡಿ';

  @override
  String get tutorialReturn => 'ಶತ್ರುಗಳನ್ನು ದೂರ ತಳ್ಳಲು ಹಿಂದೆ ಮುಂದೆ ಸ್ವೈಪ್ ಮಾಡಿ';

  @override
  String get tutorialBurst =>
      'ಸ್ವಲ್ಪ ಆರೋಗ್ಯ ಕೊಟ್ಟು ಸುತ್ತಲೂ ಸ್ಫೋಟಿಸಲು ವೃತ್ತ ಬರೆಯಿರಿ';

  @override
  String get tutorialNet =>
      'ಶತ್ರುಗಳನ್ನು ಬಲೆಯಲ್ಲಿ ಹಿಡಿಯಲು ಹಿಂದೆ ಮುಂದೆ ಸ್ವೈಪ್ ಮಾಡಿ';

  @override
  String get controlsAuto => 'ಶತ್ರು ಹತ್ತಿರವಿದ್ದಾಗ ದಾಳಿ ತಾನಾಗಿಯೇ ನಡೆಯುತ್ತದೆ.';

  @override
  String get controlsSupplies =>
      'ಕೆಳಗಿನ ಚುಕ್ಕೆಗಳು ನಿಮ್ಮ ತಪ್ಪಿಸಿಕೊಳ್ಳುವ ಜಿಗಿತಗಳು. ನೀಲಿ ಪಟ್ಟಿ ವಿಶೇಷ ದಾಳಿಗಳ ಶಕ್ತಿ.';
}
