// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Gujarati (`gu`).
class AppLocalizationsGu extends AppLocalizations {
  AppLocalizationsGu([String locale = 'gu']) : super(locale);

  @override
  String get menuSubtitle => 'રોગપ્રતિકારક કોષ વિરુદ્ધ ચેપ';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp મહત્તમ HP';
  }

  @override
  String get menuStartRun => 'રન શરૂ કરો';

  @override
  String get menuBook => 'શબ્દકોશ';

  @override
  String get menuSoundOn => 'અવાજ: ચાલુ';

  @override
  String get menuSoundOff => 'અવાજ: બંધ';

  @override
  String get menuStatsOn => 'આંકડા: ચાલુ';

  @override
  String get menuStatsOff => 'આંકડા: બંધ';

  @override
  String get menuRate => 'ગેમને રેટ કરો';

  @override
  String get pauseTitle => 'વિરામ';

  @override
  String get pauseResume => 'ચાલુ રાખો';

  @override
  String get pauseRestart => 'રન ફરી શરૂ કરો';

  @override
  String get backToMenu => 'મેનૂ પર પાછા';

  @override
  String get gameOverTitle => 'રમત પૂરી';

  @override
  String gameOverWaves(int count) {
    return 'ટકી રહેલા મોજાં: $count';
  }

  @override
  String get gameOverInstant => 'તમે તરત જ પડી ગયા.';

  @override
  String get gameOverCause => 'મને કોણે હરાવ્યો?';

  @override
  String get gameOverRetry => 'ફરી પ્રયાસ કરો';

  @override
  String get runWonTitle => 'રોગપ્રતિકારકતા મળી';

  @override
  String get runWonSubtitle => 'રોગાણુ નાશ પામ્યો. યજમાન બચી ગયો.';

  @override
  String get runWonNewRun => 'નવો રન';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count સ્મૃતિ કોષ',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'આગલી વખતે: રોગપ્રતિકારકતા — $enemy ($bonus નુકસાન)';
  }

  @override
  String get roomChoiceTitle => 'રસ્તો પસંદ કરો';

  @override
  String get upgradeChoiceTitle => 'સાયટોકાઇન / રિસેપ્ટર પસંદ કરો';

  @override
  String get upgradeInfoTooltip => 'આ શું છે? (શબ્દકોશ)';

  @override
  String hudStartingIn(int secs) {
    return '$secs સેકન્ડમાં શરૂ';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'મોજું $wave — $secs સેકન્ડમાં';
  }

  @override
  String hudWave(String wave) {
    return 'મોજું $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'મોજું $wave — સાફ!';
  }

  @override
  String bookToastOne(String name) {
    return 'પુસ્તકમાં નવું પાનું: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'પુસ્તકમાં નવાં પાનાં: $name અને વધુ ($count)';
  }

  @override
  String get tutorialMove => 'તરવા માટે આંગળી ખેંચો';

  @override
  String get tutorialDash => 'ઝડપથી ખસવા ઝટકો આપો';

  @override
  String get tutorialNova => 'ચારે બાજુ હુમલો કરવા વર્તુળ દોરો';

  @override
  String get tutorialGate => 'બધું સાફ! તીરને અનુસરી દરવાજે જાઓ';

  @override
  String shopBuy(String price) {
    return '$price માં ખરીદો';
  }

  @override
  String get shopOnce => 'એક વખતની ખરીદી, કોઈ સબ્સ્ક્રિપ્શન નહીં.';

  @override
  String get shopRestore => 'ખરીદી પુનઃસ્થાપિત કરો';

  @override
  String get shopPassInfo =>
      'એક ખરીદીથી Pass ને સપોર્ટ કરતી બધી Ol1n ઍપનું પેઇડ કન્ટેન્ટ ખૂલે છે.';

  @override
  String get shopPending =>
      'ચુકવણી મંજૂરીની રાહ જુએ છે. પૂર્ણ થતાં કન્ટેન્ટ ખૂલી જશે.';

  @override
  String get shopFailed => 'ખરીદી પૂર્ણ થઈ નહીં. ફરી પ્રયાસ કરો.';

  @override
  String get shopNothing => 'પુનઃસ્થાપિત કરવા માટે કોઈ ખરીદી નથી.';

  @override
  String get shopLocked => 'લૉક કરેલું';

  @override
  String get menuControls => 'નિયંત્રણો';

  @override
  String get tutorialCharge => 'દુશ્મનોને ભેદવા એક જ દિશામાં બે વાર ઝટકો આપો';

  @override
  String get tutorialReturn => 'દુશ્મનોને દૂર ધકેલવા આગળ-પાછળ ઝટકો આપો';

  @override
  String get tutorialBurst =>
      'થોડા સ્વાસ્થ્યના બદલામાં આસપાસ વિસ્ફોટ કરવા વર્તુળ દોરો';

  @override
  String get tutorialNet => 'દુશ્મનોને જાળમાં ફસાવવા આગળ-પાછળ ઝટકો આપો';

  @override
  String get controlsAuto => 'દુશ્મન નજીક હોય ત્યારે હુમલો આપોઆપ થાય છે.';

  @override
  String get controlsSupplies =>
      'નીચેનાં ટપકાં તમારા ઝટકા છે. વાદળી પટ્ટી ખાસ હુમલા માટેની ઊર્જા છે.';
}
