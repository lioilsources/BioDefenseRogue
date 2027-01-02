// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Dutch Flemish (`nl`).
class AppLocalizationsNl extends AppLocalizations {
  AppLocalizationsNl([String locale = 'nl']) : super(locale);

  @override
  String get menuSubtitle => 'Immuuncel tegen infectie';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp max HP';
  }

  @override
  String get menuStartRun => 'RUN STARTEN';

  @override
  String get menuBook => 'LEXICON';

  @override
  String get menuSoundOn => 'GELUID: AAN';

  @override
  String get menuSoundOff => 'GELUID: UIT';

  @override
  String get menuStatsOn => 'STATISTIEKEN: AAN';

  @override
  String get menuStatsOff => 'STATISTIEKEN: UIT';

  @override
  String get menuRate => 'BEOORDEEL DE GAME';

  @override
  String get pauseTitle => 'PAUZE';

  @override
  String get pauseResume => 'DOORGAAN';

  @override
  String get pauseRestart => 'RUN OPNIEUW';

  @override
  String get backToMenu => 'TERUG NAAR MENU';

  @override
  String get gameOverTitle => 'GAME OVER';

  @override
  String gameOverWaves(int count) {
    return 'Golven overleefd: $count';
  }

  @override
  String get gameOverInstant => 'Je ging meteen neer.';

  @override
  String get gameOverCause => 'WAT HEEFT ME GEDOOD?';

  @override
  String get gameOverRetry => 'OPNIEUW PROBEREN';

  @override
  String get runWonTitle => 'IMMUNITEIT BEREIKT';

  @override
  String get runWonSubtitle =>
      'Ziekteverwekker vernietigd. De gastheer heeft het overleefd.';

  @override
  String get runWonNewRun => 'NIEUWE RUN';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count geheugencellen',
      one: '+1 geheugencel',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'Volgende keer: immuun voor $enemy ($bonus schade)';
  }

  @override
  String get roomChoiceTitle => 'KIES JE PAD';

  @override
  String get upgradeChoiceTitle => 'KIES CYTOKINE / RECEPTOR';

  @override
  String get upgradeInfoTooltip => 'Wat is dit? (Lexicon)';

  @override
  String hudStartingIn(int secs) {
    return 'START OVER $secs s';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'GOLF $wave OVER $secs s';
  }

  @override
  String hudWave(String wave) {
    return 'GOLF $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'GOLF $wave — OPGERUIMD!';
  }

  @override
  String bookToastOne(String name) {
    return 'Nieuwe pagina in het boek: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Nieuwe pagina\'s in het boek: $name en meer ($count)';
  }

  @override
  String get tutorialMove => 'Sleep om te zwemmen';

  @override
  String get tutorialDash => 'Veeg snel om te ontwijken';

  @override
  String get tutorialNova => 'Teken een cirkel om rondom te schieten';

  @override
  String get tutorialGate => 'Alles schoon! Volg de pijl naar de poort';

  @override
  String shopBuy(String price) {
    return 'KOOP VOOR $price';
  }

  @override
  String get shopOnce => 'Eenmalige aankoop, geen abonnement.';

  @override
  String get shopRestore => 'AANKOPEN HERSTELLEN';

  @override
  String get shopPassInfo =>
      'Eén aankoop ontgrendelt de betaalde inhoud in alle Ol1n-apps die de Pass ondersteunen.';

  @override
  String get shopPending =>
      'De betaling wacht op goedkeuring. Daarna wordt de inhoud ontgrendeld.';

  @override
  String get shopFailed => 'De aankoop is niet gelukt. Probeer het opnieuw.';

  @override
  String get shopNothing => 'Geen aankopen om te herstellen.';

  @override
  String get shopLocked => 'Vergrendeld';

  @override
  String get menuControls => 'BESTURING';

  @override
  String get tutorialCharge =>
      'Veeg twee keer snel dezelfde kant op om door vijanden te breken';

  @override
  String get tutorialReturn => 'Veeg heen en terug om vijanden weg te duwen';

  @override
  String get tutorialBurst =>
      'Teken een cirkel om rondom te ontploffen voor wat gezondheid';

  @override
  String get tutorialNet =>
      'Veeg heen en terug om vijanden in een net te vangen';

  @override
  String get controlsAuto =>
      'Je valt automatisch aan als een vijand dichtbij is.';

  @override
  String get controlsSupplies =>
      'De stippen onderin zijn je ontwijkingen. De blauwe balk is energie voor speciale aanvallen.';
}
