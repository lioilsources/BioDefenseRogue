// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get menuSubtitle => 'Иммунная клетка против инфекции';

  @override
  String menuMemoryCells(String name, int count, int hp) {
    return '$name: $count  ·  +$hp к макс. HP';
  }

  @override
  String get menuStartRun => 'НАЧАТЬ ЗАБЕГ';

  @override
  String get menuBook => 'ЛЕКСИКОН';

  @override
  String get menuSoundOn => 'ЗВУК: ВКЛ';

  @override
  String get menuSoundOff => 'ЗВУК: ВЫКЛ';

  @override
  String get menuStatsOn => 'СТАТИСТИКА: ВКЛ';

  @override
  String get menuStatsOff => 'СТАТИСТИКА: ВЫКЛ';

  @override
  String get menuRate => 'ОЦЕНИТЬ ИГРУ';

  @override
  String get pauseTitle => 'ПАУЗА';

  @override
  String get pauseResume => 'ПРОДОЛЖИТЬ';

  @override
  String get pauseRestart => 'ЗАНОВО';

  @override
  String get backToMenu => 'В МЕНЮ';

  @override
  String get gameOverTitle => 'ИГРА ОКОНЧЕНА';

  @override
  String gameOverWaves(int count) {
    return 'Пережито волн: $count';
  }

  @override
  String get gameOverInstant => 'Ты пал сразу.';

  @override
  String get gameOverCause => 'ЧТО МЕНЯ УБИЛО?';

  @override
  String get gameOverRetry => 'ЕЩЁ РАЗ';

  @override
  String get runWonTitle => 'ИММУНИТЕТ ДОСТИГНУТ';

  @override
  String get runWonSubtitle => 'Патоген уничтожен. Хозяин выжил.';

  @override
  String get runWonNewRun => 'НОВЫЙ ЗАБЕГ';

  @override
  String metaCellsEarned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '+$count клетки памяти',
      many: '+$count клеток памяти',
      few: '+$count клетки памяти',
      one: '+$count клетка памяти',
    );
    return '$_temp0';
  }

  @override
  String metaVaccinationHint(String enemy, String bonus) {
    return 'В следующий раз: иммунитет — $enemy ($bonus урона)';
  }

  @override
  String get roomChoiceTitle => 'ВЫБЕРИ ПУТЬ';

  @override
  String get upgradeChoiceTitle => 'ВЫБЕРИ ЦИТОКИН / РЕЦЕПТОР';

  @override
  String get upgradeInfoTooltip => 'Что это? (Лексикон)';

  @override
  String hudStartingIn(int secs) {
    return 'СТАРТ ЧЕРЕЗ $secs с';
  }

  @override
  String hudWaveIn(int wave, int secs) {
    return 'ВОЛНА $wave ЧЕРЕЗ $secs с';
  }

  @override
  String hudWave(String wave) {
    return 'ВОЛНА $wave';
  }

  @override
  String hudWaveCleared(int wave) {
    return 'ВОЛНА $wave — ЗАЧИЩЕНО!';
  }

  @override
  String bookToastOne(String name) {
    return 'Новая страница в книге: $name';
  }

  @override
  String bookToastMany(String name, int count) {
    return 'Новые страницы в книге: $name и другие ($count)';
  }

  @override
  String get tutorialMove => 'Веди пальцем, чтобы плыть';

  @override
  String get tutorialDash => 'Резко смахни, чтобы увернуться';

  @override
  String get tutorialNova => 'Нарисуй круг: удар во все стороны';

  @override
  String get tutorialGate => 'Чисто! Плыви по стрелке к воротам';

  @override
  String shopBuy(String price) {
    return 'КУПИТЬ ЗА $price';
  }

  @override
  String get shopOnce => 'Разовая покупка, без подписки.';

  @override
  String get shopRestore => 'ВОССТАНОВИТЬ ПОКУПКИ';

  @override
  String get shopPassInfo =>
      'Одна покупка открывает платный контент во всех приложениях Ol1n с поддержкой Pass.';

  @override
  String get shopPending =>
      'Платёж ожидает подтверждения. После этого контент откроется.';

  @override
  String get shopFailed => 'Покупка не удалась. Попробуй ещё раз.';

  @override
  String get shopNothing => 'Нет покупок для восстановления.';

  @override
  String get shopLocked => 'Закрыто';

  @override
  String get menuControls => 'УПРАВЛЕНИЕ';

  @override
  String get tutorialCharge =>
      'Дважды смахни в одну сторону, чтобы пробить врагов';

  @override
  String get tutorialReturn => 'Смахни туда и обратно, чтобы оттолкнуть врагов';

  @override
  String get tutorialBurst =>
      'Нарисуй круг: взрыв вокруг тебя ценой части здоровья';

  @override
  String get tutorialNet =>
      'Смахни туда и обратно, чтобы поймать врагов в сеть';

  @override
  String get controlsAuto => 'Ты атакуешь автоматически, когда враг рядом.';

  @override
  String get controlsSupplies =>
      'Точки внизу — запас рывков. Синяя полоса — энергия для особых атак.';
}
