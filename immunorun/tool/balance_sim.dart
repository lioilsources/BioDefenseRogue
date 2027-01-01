// Simulace obtížnosti: bot hraje skutečnou hru (ImmunoGame) bez obrazu.
//
//   flutter test tool/balance_sim.dart [--dart-define=RUNS=200] [--dart-define=CARDS=false]
//
// Není v bráně (leží mimo test/). Stejné semínko dá stejný výsledek. Čísla
// slouží k porovnání variant mezi sebou, ne k odhadu, jak často vyhraje člověk:
// na poloze bota u bosse záleží víc než na číslech v balance.dart.

// ignore_for_file: invalid_use_of_visible_for_testing_member

import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/domain/biome.dart';
import 'package:immunorun/domain/hero.dart';
import 'package:immunorun/game/immuno_game.dart';

import 'sim_bot.dart';

const _runs  = int.fromEnvironment('RUNS', defaultValue: 100);
const _cards = bool.fromEnvironment('CARDS', defaultValue: true);
const _maxSeconds = 420.0;

typedef Result = ({bool won, int rooms, String cause, int? bossHp, double secs});

Future<Result> _play(ImmunoGame g, Bot bot, Random rng) async {
  final pilot = BotPilot(g, bot, rng);
  var t = 0.0;
  var lastRoom = 0;
  int? bossHp;

  for (; t < _maxSeconds; t += simDt) {
    final o = g.overlays;
    if (o.isActive('gameOver') || o.isActive('runWon')) break;
    pilot.choose();
    if (pilot.bossAlive) bossHp ??= pilot.player.hp;
    pilot.steer(simDt);
    g.update(simDt);
    await Future<void>.delayed(Duration.zero); // načtení nepřátel, přechody
    lastRoom = g.debugRoomNumber;
  }
  final won = g.overlays.isActive('runWon');
  return (
    won: won,
    rooms: lastRoom,
    cause: won ? '-' : (t >= _maxSeconds ? 'čas' : g.meta.lastKilledByType ?? '?'),
    bossHp: bossHp,
    secs: t,
  );
}

Future<void> _measure(Bot bot, HeroId hero, BiomeId biome) async {
  final rng = Random(7);
  final g   = await createSimGame(hero: hero, biome: biome, rng: rng);

  final out = <Result>[];
  for (var i = 0; i < _runs; i++) {
    g.meta = g.initialMeta; // každý run jako první: bez buněk a vakcinace
    g.debugOfferCards = _cards;
    g.resetGame();
    g.startRun();
    out.add(await _play(g, bot, rng));
  }
  final wins   = out.where((r) => r.won).length;
  final deaths = <String, int>{};
  for (final r in out.where((r) => !r.won)) {
    final k = 'm${r.rooms + 1} ${r.cause}';
    deaths[k] = (deaths[k] ?? 0) + 1;
  }
  final boss = out.map((r) => r.bossHp).nonNulls.toList();
  final top  = deaths.entries.toList()..sort((a, b) => b.value - a.value);
  debugPrint('SIM ${biome.name.padRight(10)} ${hero.name.padRight(10)} '
      '${bot.name.padRight(16)} výhra ${(100 * wins / out.length).round()} %  '
      'k bossovi ${(100 * boss.length / out.length).round()} % '
      's ${boss.isEmpty ? 0 : (boss.reduce((a, b) => a + b) / boss.length).round()} HP  '
      'run ${(out.map((r) => r.secs).reduce((a, b) => a + b) / out.length).round()} s  '
      '${top.take(4).map((e) => '${e.key}: ${e.value}').join(', ')}');
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  for (final biome in BiomeId.values) {
    for (final hero in HeroId.values) {
      for (final bot in simBots) {
        test('${biome.name} ${hero.name} ${bot.name}', () {
          debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
          addTearDown(() => debugDefaultTargetPlatformOverride = null);
          // Přechody mezi místnostmi nečekají v reálném čase.
          return runZoned(
            () => _measure(bot, hero, biome),
            zoneSpecification: SimClock().zone,
          );
        }, timeout: const Timeout(Duration(minutes: 30)));
      }
    }
  }
}
