// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Catalan Valencian (`ca`).
class AppLocalizationsCa extends AppLocalizations {
  AppLocalizationsCa([String locale = 'ca']) : super(locale);

  @override
  String get menuSubtitle => 'Cèl·lula immunitària contra infecció';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp PV màx.';
  }

  @override
  String get menuStartRun => 'COMENÇAR PARTIDA';

  @override
  String get menuBook => 'LÈXIC';

  @override
  String get menuSoundOn => 'SO: SÍ';

  @override
  String get menuSoundOff => 'SO: NO';

  @override
  String get menuStatsOn => 'ESTADÍSTIQUES: SÍ';

  @override
  String get menuStatsOff => 'ESTADÍSTIQUES: NO';

  @override
  String get menuRate => 'VALORA L’APP';

  @override
  String get pauseTitle => 'PAUSA';

  @override
  String get pauseResume => 'CONTINUAR';

  @override
  String get pauseRestart => 'REINICIAR PARTIDA';

  @override
  String get backToMenu => 'TORNAR AL MENÚ';

  @override
  String get gameOverTitle => 'FI DEL JOC';

  @override
  String gameOverWaves(int count) {
    return 'Onades superades: $count';
  }

  @override
  String get gameOverInstant => 'Has caigut de seguida.';

  @override
  String get gameOverCause => 'QUÈ M\'HA MATAT?';

  @override
  String get gameOverRetry => 'TORNA-HO A PROVAR';

  @override
  String get runWonTitle => 'IMMUNITAT ASSOLIDA';

  @override
  String get runWonSubtitle => 'Patogen destruït. L\'hoste ha sobreviscut.';

  @override
  String get runWonNewRun => 'NOVA PARTIDA';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count cèl·lules de memòria',
      one: '+1 cèl·lula de memòria',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'La propera vegada: immunitzat contra $enemy ($bonus de dany)';
  }

  @override
  String get roomChoiceTitle => 'TRIA EL CAMÍ';

  @override
  String get upgradeChoiceTitle => 'TRIA CITOCINA / RECEPTOR';

  @override
  String get upgradeInfoTooltip => 'Què és això? (Lèxic)';

  @override
  String hudStartingIn(int secs) {
    return 'COMENCEM D\'AQUÍ A $secs s';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'ONADA $wave D\'AQUÍ A $secs s';
  }

  @override
  String hudWave(String wave) {
    return 'ONADA $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'ONADA $wave — NETEJADA!';
  }

  @override
  String bookToastOne(String name) {
    return 'Pàgina nova al llibre: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Pàgines noves al llibre: $name i més ($count)';
  }

  @override
  String get tutorialMove => 'Arrossega el dit per nedar';

  @override
  String get tutorialDash => 'Llisca ràpid per esquivar';

  @override
  String get tutorialNova => 'Dibuixa un cercle per disparar a tot arreu';

  @override
  String get tutorialGate => 'Tot net! Segueix la fletxa fins a la porta';

  @override
  String shopBuy(String price) {
    return 'COMPRA PER $price';
  }

  @override
  String get shopOnce => 'Compra única, sense subscripció.';

  @override
  String get shopRestore => 'RESTAURA LES COMPRES';

  @override
  String get shopPassInfo =>
      'Una sola compra desbloqueja el contingut de pagament de totes les apps d\'Ol1n compatibles amb el Pass.';

  @override
  String get shopPending =>
      'El pagament està pendent d\'aprovació. El contingut es desbloquejarà quan es completi.';

  @override
  String get shopFailed => 'La compra no s\'ha completat. Torna-ho a provar.';

  @override
  String get shopNothing => 'No hi ha cap compra per restaurar.';

  @override
  String get shopLocked => 'Bloquejat';

  @override
  String get menuControls => 'CONTROLS';

  @override
  String get tutorialCharge =>
      'Llisca ràpid dos cops en la mateixa direcció per travessar els enemics';

  @override
  String get tutorialReturn =>
      'Llisca endavant i enrere per apartar els enemics';

  @override
  String get tutorialBurst =>
      'Dibuixa un cercle per esclatar al teu voltant a canvi d’una mica de salut';

  @override
  String get tutorialNet =>
      'Llisca endavant i enrere per atrapar els enemics en una xarxa';

  @override
  String get controlsAuto =>
      'Ataques automàticament quan hi ha un enemic a prop.';

  @override
  String get controlsSupplies =>
      'Els punts de baix són les teves esquivades. La barra blava és energia per als atacs especials.';
}
