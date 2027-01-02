// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Slovenian (`sl`).
class AppLocalizationsSl extends AppLocalizations {
  AppLocalizationsSl([String locale = 'sl']) : super(locale);

  @override
  String get menuSubtitle => 'Imunska celica proti okužbi';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp maks. HP';
  }

  @override
  String get menuStartRun => 'ZAČNI RUN';

  @override
  String get menuBook => 'LEKSIKON';

  @override
  String get menuSoundOn => 'ZVOK: VKLOP';

  @override
  String get menuSoundOff => 'ZVOK: IZKLOP';

  @override
  String get menuStatsOn => 'STATISTIKA: VKLOP';

  @override
  String get menuStatsOff => 'STATISTIKA: IZKLOP';

  @override
  String get menuRate => 'OCENI IGRO';

  @override
  String get pauseTitle => 'PREMOR';

  @override
  String get pauseResume => 'NADALJUJ';

  @override
  String get pauseRestart => 'ZNOVA ZAČNI RUN';

  @override
  String get backToMenu => 'NAZAJ V MENI';

  @override
  String get gameOverTitle => 'KONEC IGRE';

  @override
  String gameOverWaves(int count) {
    return 'Preživeti valovi: $count';
  }

  @override
  String get gameOverInstant => 'Takoj si padel.';

  @override
  String get gameOverCause => 'KAJ ME JE UBILO?';

  @override
  String get gameOverRetry => 'POSKUSI ZNOVA';

  @override
  String get runWonTitle => 'IMUNOST DOSEŽENA';

  @override
  String get runWonSubtitle => 'Patogen uničen. Gostitelj je preživel.';

  @override
  String get runWonNewRun => 'NOV RUN';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count spominskih celic',
      few: '+$count spominske celice',
      two: '+$count spominski celici',
      one: '+$count spominska celica',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'Naslednjič: imunost – $enemy ($bonus škode)';
  }

  @override
  String get roomChoiceTitle => 'IZBERI POT';

  @override
  String get upgradeChoiceTitle => 'IZBERI CITOKIN / RECEPTOR';

  @override
  String get upgradeInfoTooltip => 'Kaj je to? (Leksikon)';

  @override
  String hudStartingIn(int secs) {
    return 'ZAČNEMO ČEZ $secs s';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'VAL $wave ČEZ $secs s';
  }

  @override
  String hudWave(String wave) {
    return 'VAL $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'VAL $wave — POČIŠČENO!';
  }

  @override
  String bookToastOne(String name) {
    return 'Nova stran v knjigi: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Nove strani v knjigi: $name in druge ($count)';
  }

  @override
  String get tutorialMove => 'Povleci s prstom za plavanje';

  @override
  String get tutorialDash => 'Hitro podrsaj za izmik';

  @override
  String get tutorialNova => 'Nariši krog za udar na vse strani';

  @override
  String get tutorialGate => 'Čisto! Sledi puščici do vrat';

  @override
  String shopBuy(String price) {
    return 'KUPI ZA $price';
  }

  @override
  String get shopOnce => 'Enkraten nakup, brez naročnine.';

  @override
  String get shopRestore => 'OBNOVI NAKUPE';

  @override
  String get shopPassInfo =>
      'En nakup odklene plačljivo vsebino v vseh aplikacijah Ol1n, ki podpirajo Pass.';

  @override
  String get shopPending =>
      'Plačilo čaka na potrditev. Vsebina se bo nato odklenila.';

  @override
  String get shopFailed => 'Nakup ni uspel. Poskusi znova.';

  @override
  String get shopNothing => 'Ni nakupov za obnovitev.';

  @override
  String get shopLocked => 'Zaklenjeno';

  @override
  String get menuControls => 'UPRAVLJANJE';

  @override
  String get tutorialCharge =>
      'Dvakrat hitro podrsaj v isto smer in prebij sovražnike';

  @override
  String get tutorialReturn => 'Podrsaj tja in nazaj, da odrineš sovražnike';

  @override
  String get tutorialBurst =>
      'Nariši krog: eksplozija okoli tebe za malo zdravja';

  @override
  String get tutorialNet =>
      'Podrsaj tja in nazaj, da ujameš sovražnike v mrežo';

  @override
  String get controlsAuto => 'Napadaš samodejno, ko je sovražnik blizu.';

  @override
  String get controlsSupplies =>
      'Pike spodaj so tvoji izmiki. Modra vrstica je energija za posebne napade.';
}
