// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Swedish (`sv`).
class AppLocalizationsSv extends AppLocalizations {
  AppLocalizationsSv([String locale = 'sv']) : super(locale);

  @override
  String get menuSubtitle => 'Immuncell mot infektion';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp max HP';
  }

  @override
  String get menuStartRun => 'STARTA RUN';

  @override
  String get menuBook => 'LEXIKON';

  @override
  String get menuSoundOn => 'LJUD: PÅ';

  @override
  String get menuSoundOff => 'LJUD: AV';

  @override
  String get menuStatsOn => 'STATISTIK: PÅ';

  @override
  String get menuStatsOff => 'STATISTIK: AV';

  @override
  String get menuRate => 'BETYGSÄTT SPELET';

  @override
  String get pauseTitle => 'PAUS';

  @override
  String get pauseResume => 'FORTSÄTT';

  @override
  String get pauseRestart => 'STARTA OM RUN';

  @override
  String get backToMenu => 'TILLBAKA TILL MENYN';

  @override
  String get gameOverTitle => 'GAME OVER';

  @override
  String gameOverWaves(int count) {
    return 'Överlevda vågor: $count';
  }

  @override
  String get gameOverInstant => 'Du föll direkt.';

  @override
  String get gameOverCause => 'VAD DÖDADE MIG?';

  @override
  String get gameOverRetry => 'FÖRSÖK IGEN';

  @override
  String get runWonTitle => 'IMMUNITET UPPNÅDD';

  @override
  String get runWonSubtitle => 'Patogenen är förintad. Värden överlevde.';

  @override
  String get runWonNewRun => 'NY RUN';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count minnesceller',
      one: '+1 minnescell',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'Nästa gång: immun mot $enemy ($bonus skada)';
  }

  @override
  String get roomChoiceTitle => 'VÄLJ VÄG';

  @override
  String get upgradeChoiceTitle => 'VÄLJ CYTOKIN / RECEPTOR';

  @override
  String get upgradeInfoTooltip => 'Vad är det här? (Lexikon)';

  @override
  String hudStartingIn(int secs) {
    return 'START OM $secs s';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'VÅG $wave OM $secs s';
  }

  @override
  String hudWave(String wave) {
    return 'VÅG $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'VÅG $wave — RENSAD!';
  }

  @override
  String bookToastOne(String name) {
    return 'Ny sida i boken: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Nya sidor i boken: $name med flera ($count)';
  }

  @override
  String get tutorialMove => 'Dra för att simma';

  @override
  String get tutorialDash => 'Svep snabbt för att väja';

  @override
  String get tutorialNova => 'Rita en cirkel för att skjuta åt alla håll';

  @override
  String get tutorialGate => 'Rensat! Följ pilen till porten';

  @override
  String shopBuy(String price) {
    return 'KÖP FÖR $price';
  }

  @override
  String get shopOnce => 'Engångsköp, ingen prenumeration.';

  @override
  String get shopRestore => 'ÅTERSTÄLL KÖP';

  @override
  String get shopPassInfo =>
      'Ett köp låser upp betalt innehåll i alla Ol1n-appar som stöder Pass.';

  @override
  String get shopPending =>
      'Betalningen väntar på godkännande. Innehållet låses upp när den gått igenom.';

  @override
  String get shopFailed => 'Köpet gick inte igenom. Försök igen.';

  @override
  String get shopNothing => 'Inga köp att återställa.';

  @override
  String get shopLocked => 'Låst';

  @override
  String get menuControls => 'KONTROLLER';

  @override
  String get tutorialCharge =>
      'Svep snabbt två gånger åt samma håll för att slå igenom fiender';

  @override
  String get tutorialReturn =>
      'Svep fram och tillbaka för att knuffa bort fiender';

  @override
  String get tutorialBurst =>
      'Rita en cirkel för att explodera runt dig mot lite hälsa';

  @override
  String get tutorialNet =>
      'Svep fram och tillbaka för att fånga fiender i ett nät';

  @override
  String get controlsAuto => 'Du anfaller automatiskt när en fiende är nära.';

  @override
  String get controlsSupplies =>
      'Prickarna längst ner är dina undanmanövrer. Den blå mätaren är energi till specialattacker.';
}
