// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Telugu (`te`).
class AppLocalizationsTe extends AppLocalizations {
  AppLocalizationsTe([String locale = 'te']) : super(locale);

  @override
  String get menuSubtitle => 'రోగనిరోధక కణం vs. ఇన్ఫెక్షన్';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp గరిష్ఠ HP';
  }

  @override
  String get menuStartRun => 'రన్ ప్రారంభించు';

  @override
  String get menuBook => 'నిఘంటువు';

  @override
  String get menuSoundOn => 'శబ్దం: ఆన్';

  @override
  String get menuSoundOff => 'శబ్దం: ఆఫ్';

  @override
  String get menuStatsOn => 'గణాంకాలు: ఆన్';

  @override
  String get menuStatsOff => 'గణాంకాలు: ఆఫ్';

  @override
  String get menuRate => 'గేమ్‌ను రేట్ చేయండి';

  @override
  String get pauseTitle => 'విరామం';

  @override
  String get pauseResume => 'కొనసాగించు';

  @override
  String get pauseRestart => 'రన్ మళ్లీ ప్రారంభించు';

  @override
  String get backToMenu => 'మెనూకి తిరిగి';

  @override
  String get gameOverTitle => 'ఆట ముగిసింది';

  @override
  String gameOverWaves(int count) {
    return 'తట్టుకున్న తరంగాలు: $count';
  }

  @override
  String get gameOverInstant => 'నువ్వు వెంటనే పడిపోయావు.';

  @override
  String get gameOverCause => 'నన్ను ఏది ఓడించింది?';

  @override
  String get gameOverRetry => 'మళ్లీ ప్రయత్నించు';

  @override
  String get runWonTitle => 'రోగనిరోధకత సాధించావు';

  @override
  String get runWonSubtitle => 'వ్యాధికారకం నాశనమైంది. ఆతిథేయి బతికింది.';

  @override
  String get runWonNewRun => 'కొత్త రన్';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count జ్ఞాపక కణాలు',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'తదుపరి సారి: రోగనిరోధకత — $enemy ($bonus నష్టం)';
  }

  @override
  String get roomChoiceTitle => 'దారి ఎంచుకో';

  @override
  String get upgradeChoiceTitle => 'సైటోకైన్ / గ్రాహకం ఎంచుకో';

  @override
  String get upgradeInfoTooltip => 'ఇది ఏమిటి? (నిఘంటువు)';

  @override
  String hudStartingIn(int secs) {
    return '$secs సెకన్లలో ప్రారంభం';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'తరంగం $wave — $secs సెకన్లలో';
  }

  @override
  String hudWave(String wave) {
    return 'తరంగం $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'తరంగం $wave — శుభ్రం!';
  }

  @override
  String bookToastOne(String name) {
    return 'పుస్తకంలో కొత్త పేజీ: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'పుస్తకంలో కొత్త పేజీలు: $name మరియు మరిన్ని ($count)';
  }

  @override
  String get tutorialMove => 'ఈదడానికి వేలితో లాగండి';

  @override
  String get tutorialDash => 'తప్పించుకోవడానికి వేగంగా స్వైప్ చేయండి';

  @override
  String get tutorialNova => 'చుట్టూ దాడికి వృత్తం గీయండి';

  @override
  String get tutorialGate =>
      'అంతా శుభ్రం! బాణాన్ని అనుసరించి ద్వారానికి వెళ్లండి';

  @override
  String shopBuy(String price) {
    return '$priceకు కొనండి';
  }

  @override
  String get shopOnce => 'ఒక్కసారి కొనుగోలు, సబ్‌స్క్రిప్షన్ లేదు.';

  @override
  String get shopRestore => 'కొనుగోళ్లను పునరుద్ధరించండి';

  @override
  String get shopPassInfo =>
      'ఒక్క కొనుగోలుతో Passకు సపోర్ట్ చేసే అన్ని Ol1n యాప్‌ల పెయిడ్ కంటెంట్ తెరుచుకుంటుంది.';

  @override
  String get shopPending =>
      'చెల్లింపు ఆమోదం కోసం వేచి ఉంది. పూర్తయ్యాక కంటెంట్ తెరుచుకుంటుంది.';

  @override
  String get shopFailed => 'కొనుగోలు పూర్తి కాలేదు. మళ్లీ ప్రయత్నించండి.';

  @override
  String get shopNothing => 'పునరుద్ధరించడానికి కొనుగోళ్లు లేవు.';

  @override
  String get shopLocked => 'లాక్ చేయబడింది';

  @override
  String get menuControls => 'నియంత్రణలు';

  @override
  String get tutorialCharge =>
      'శత్రువులను చీల్చుకెళ్లడానికి ఒకే దిశలో రెండుసార్లు వేగంగా స్వైప్ చేయండి';

  @override
  String get tutorialReturn =>
      'శత్రువులను నెట్టడానికి ముందుకు వెనక్కు స్వైప్ చేయండి';

  @override
  String get tutorialBurst =>
      'కొంచెం ఆరోగ్యంతో చుట్టూ పేలుడు కోసం వృత్తం గీయండి';

  @override
  String get tutorialNet =>
      'శత్రువులను వలలో పట్టడానికి ముందుకు వెనక్కు స్వైప్ చేయండి';

  @override
  String get controlsAuto => 'శత్రువు దగ్గరగా ఉంటే దాడి దానంతటదే జరుగుతుంది.';

  @override
  String get controlsSupplies =>
      'కింది చుక్కలు మీ తప్పించుకునే దూకులు. నీలి పట్టీ ప్రత్యేక దాడులకు శక్తి.';
}
