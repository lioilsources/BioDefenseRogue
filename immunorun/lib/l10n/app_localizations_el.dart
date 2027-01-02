// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Modern Greek (`el`).
class AppLocalizationsEl extends AppLocalizations {
  AppLocalizationsEl([String locale = 'el']) : super(locale);

  @override
  String get menuSubtitle => 'Ανοσοκύτταρο εναντίον λοίμωξης';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp μέγ. HP';
  }

  @override
  String get menuStartRun => 'ΕΝΑΡΞΗ RUN';

  @override
  String get menuBook => 'ΛΕΞΙΚΟ';

  @override
  String get menuSoundOn => 'ΗΧΟΣ: ΝΑΙ';

  @override
  String get menuSoundOff => 'ΗΧΟΣ: ΟΧΙ';

  @override
  String get menuStatsOn => 'ΣΤΑΤΙΣΤΙΚΑ: ΝΑΙ';

  @override
  String get menuStatsOff => 'ΣΤΑΤΙΣΤΙΚΑ: ΟΧΙ';

  @override
  String get menuRate => 'ΑΞΙΟΛΟΓΗΣΗ';

  @override
  String get pauseTitle => 'ΠΑΥΣΗ';

  @override
  String get pauseResume => 'ΣΥΝΕΧΕΙΑ';

  @override
  String get pauseRestart => 'ΕΠΑΝΕΚΚΙΝΗΣΗ RUN';

  @override
  String get backToMenu => 'ΠΙΣΩ ΣΤΟ ΜΕΝΟΥ';

  @override
  String get gameOverTitle => 'ΤΕΛΟΣ ΠΑΙΧΝΙΔΙΟΥ';

  @override
  String gameOverWaves(int count) {
    return 'Κύματα που επέζησες: $count';
  }

  @override
  String get gameOverInstant => 'Έπεσες αμέσως.';

  @override
  String get gameOverCause => 'ΤΙ ΜΕ ΣΚΟΤΩΣΕ;';

  @override
  String get gameOverRetry => 'ΞΑΝΑ';

  @override
  String get runWonTitle => 'ΑΝΟΣΙΑ ΕΠΙΤΕΥΧΘΗΚΕ';

  @override
  String get runWonSubtitle => 'Το παθογόνο καταστράφηκε. Ο ξενιστής επέζησε.';

  @override
  String get runWonNewRun => 'ΝΕΟ RUN';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count κύτταρα μνήμης',
      one: '+$count κύτταρο μνήμης',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'Την επόμενη φορά: ανοσία — $enemy ($bonus ζημιά)';
  }

  @override
  String get roomChoiceTitle => 'ΔΙΑΛΕΞΕ ΔΡΟΜΟ';

  @override
  String get upgradeChoiceTitle => 'ΔΙΑΛΕΞΕ ΚΥΤΤΑΡΟΚΙΝΗ / ΥΠΟΔΟΧΕΑ';

  @override
  String get upgradeInfoTooltip => 'Τι είναι αυτό; (Λεξικό)';

  @override
  String hudStartingIn(int secs) {
    return 'ΞΕΚΙΝΑΜΕ ΣΕ $secs δ';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'ΚΥΜΑ $wave ΣΕ $secs δ';
  }

  @override
  String hudWave(String wave) {
    return 'ΚΥΜΑ $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'ΚΥΜΑ $wave — ΚΑΘΑΡΙΣΕ!';
  }

  @override
  String bookToastOne(String name) {
    return 'Νέα σελίδα στο βιβλίο: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Νέες σελίδες στο βιβλίο: $name και άλλες ($count)';
  }

  @override
  String get tutorialMove => 'Σύρε το δάχτυλο για να κολυμπήσεις';

  @override
  String get tutorialDash => 'Σύρε γρήγορα για να ξεφύγεις';

  @override
  String get tutorialNova => 'Σχεδίασε κύκλο για βολή προς όλες τις πλευρές';

  @override
  String get tutorialGate => 'Καθαρά! Ακολούθησε το βέλος ως την πύλη';

  @override
  String shopBuy(String price) {
    return 'ΑΓΟΡΑ ΜΕ $price';
  }

  @override
  String get shopOnce => 'Εφάπαξ αγορά, χωρίς συνδρομή.';

  @override
  String get shopRestore => 'ΕΠΑΝΑΦΟΡΑ ΑΓΟΡΩΝ';

  @override
  String get shopPassInfo =>
      'Μία αγορά ξεκλειδώνει το επί πληρωμή περιεχόμενο σε όλες τις εφαρμογές Ol1n που υποστηρίζουν το Pass.';

  @override
  String get shopPending =>
      'Η πληρωμή περιμένει έγκριση. Το περιεχόμενο θα ξεκλειδωθεί μόλις ολοκληρωθεί.';

  @override
  String get shopFailed => 'Η αγορά δεν ολοκληρώθηκε. Δοκίμασε ξανά.';

  @override
  String get shopNothing => 'Δεν υπάρχουν αγορές για επαναφορά.';

  @override
  String get shopLocked => 'Κλειδωμένο';

  @override
  String get menuControls => 'ΧΕΙΡΙΣΜΟΣ';

  @override
  String get tutorialCharge =>
      'Σύρε γρήγορα δύο φορές προς την ίδια κατεύθυνση για να διαπεράσεις τους εχθρούς';

  @override
  String get tutorialReturn => 'Σύρε μπρος πίσω για να απωθήσεις τους εχθρούς';

  @override
  String get tutorialBurst =>
      'Σχεδίασε κύκλο για έκρηξη γύρω σου με λίγη υγεία';

  @override
  String get tutorialNet => 'Σύρε μπρος πίσω για να πιάσεις εχθρούς σε δίχτυ';

  @override
  String get controlsAuto =>
      'Επιτίθεσαι αυτόματα όταν ένας εχθρός είναι κοντά.';

  @override
  String get controlsSupplies =>
      'Οι τελείες κάτω είναι οι ελιγμοί σου. Η μπλε μπάρα είναι ενέργεια για ειδικές επιθέσεις.';
}
