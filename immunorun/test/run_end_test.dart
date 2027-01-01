// Konec runu a přechod mezi místnostmi: jeden výsledek na run a starý přechod
// nezasáhne do nového runu. Robot, který tyhle chvíle hledá: chaos_bot_test.dart.

import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/domain/biome.dart';
import 'package:immunorun/domain/hero.dart';
import 'package:immunorun/game/immuno_game.dart';
import 'package:immunorun/game/rooms/room_graph.dart';
import 'package:immunorun/game/systems/wave_controller.dart';

import '../tool/sim_bot.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => debugDefaultTargetPlatformOverride = TargetPlatform.macOS);
  tearDown(() => debugDefaultTargetPlatformOverride = null);

  late SimClock       clock;
  late ImmunoGame     g;
  late BotPilot       pilot;
  late WaveController waves;

  /// Hra běží [seconds]; hráč stojí. V pauze běží jen časovače.
  Future<void> run(double seconds) async {
    for (var t = 0.0; t < seconds; t += simDt) {
      if (!g.paused) g.update(simDt);
      clock.advance(simDt);
      await Future<void>.delayed(Duration.zero);
    }
  }

  void killEnemies() {
    for (final e in pilot.enemies) {
      e.takeDamage(1 << 20);
    }
  }

  bool on(String overlay) => g.overlays.isActive(overlay);

  void gameTest(String name, Future<void> Function() body) {
    test(name, () {
      clock = SimClock();
      return runZoned(() async {
        g = await createSimGame(
            hero: HeroId.macrophage, biome: BiomeId.epithelium, rng: Random(1));
        clock.instant = false;
        pilot = BotPilot(g, simBots.first, Random(1));
        waves = g.descendants().whereType<WaveController>().single;
        g.startRun();
        await body();
      }, zoneSpecification: clock.zone);
    });
  }

  gameTest('boss dobitý po smrti hráče už nepřidá výhru', () async {
    g.chooseDoor(RoomNode(99, RoomType.boss));
    await run(6); // přechod a odpočet vlny
    expect(pilot.bossAlive, isTrue);

    pilot.player.drainHp(1 << 20);
    await run(0.5);
    expect(on('gameOver'), isTrue);

    killEnemies();
    await run(1);
    expect(waves.phase, WavePhase.cleared);
    expect(on('runWon'), isFalse);
    expect(g.meta.totalRuns, 1);
    expect(g.meta.wins, 0);
  });

  gameTest('místnost dočištěná po smrti nenabídne kartu a nezastaví hru', () async {
    await run(4);
    expect(pilot.enemies, isNotEmpty);
    pilot.player.drainHp(1 << 20);
    for (var i = 0; i < 20 && waves.phase != WavePhase.cleared; i++) {
      killEnemies();
      await run(0.5);
    }
    expect(waves.phase, WavePhase.cleared);
    expect(on('gameOver'), isTrue);
    expect(on('upgradeChoice'), isFalse);
    expect(g.paused, isFalse);
  });

  gameTest('po výhře už nepřijde smrt', () async {
    g.debugWinRun();
    pilot.player.drainHp(1 << 20);
    await run(1);
    expect(on('runWon'), isTrue);
    expect(on('gameOver'), isFalse);
    expect(g.meta.totalRuns, 1);
    expect(g.meta.wins, 1);
  });

  for (final (name, leave) in [
    ('restart', () => g.restartRun()),
    ('menu', () => g.returnToMenu()),
  ]) {
    gameTest('$name během přechodu: starý přechod nový run neposune', () async {
      g.chooseDoor(RoomNode(99, RoomType.combat));
      await run(0.2);
      expect(on('transition'), isTrue);
      g.pauseGame();
      expect(on('pause'), isTrue);

      leave();
      await run(2);
      if (on('mainMenu')) g.startRun();
      await run(0.5);
      expect(g.debugRoomNumber, 0);
      expect(on('transition'), isFalse);
    });
  }
}
