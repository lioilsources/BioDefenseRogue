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

import 'package:flame/components.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/config/balance.dart';
import 'package:immunorun/domain/biome.dart';
import 'package:immunorun/domain/hero.dart';
import 'package:immunorun/domain/meta_progress.dart';
import 'package:immunorun/game/components/enemies/enemy.dart';
import 'package:immunorun/game/components/enemies/flu_boss.dart';
import 'package:immunorun/game/components/enemies/mini_boss.dart';
import 'package:immunorun/game/components/player/gate_pointer.dart';
import 'package:immunorun/game/components/player/player.dart';
import 'package:immunorun/game/components/player/player_controller.dart';
import 'package:immunorun/game/immuno_game.dart';
import 'package:immunorun/ui/unlocks.dart';

const _runs  = int.fromEnvironment('RUNS', defaultValue: 100);
const _cards = bool.fromEnvironment('CARDS', defaultValue: true);
const _dt    = 1 / 30;
const _maxSeconds = 420.0;

/// Bot rozhoduje jednou za [react] s; hrozbě uhne s pravděpodobností [dodge].
class Bot {
  const Bot(this.name, {required this.react, required this.dodge, required this.bossRange});
  final String name;
  final double react;
  final double dodge;
  final double bossRange; // odstup, který drží od velkého nepřítele
}

const _bots = [
  Bot('začátečník',         react: 0.50, dodge: 0.45, bossRange: 170),
  Bot('zkušený',            react: 0.25, dodge: 0.80, bossRange: 170),
  Bot('zkušený, zdálky',    react: 0.25, dodge: 0.80, bossRange: 300),
];

typedef Result = ({bool won, int rooms, String cause, int? bossHp, double secs});

Future<Result> _play(ImmunoGame g, Bot bot, Random rng) async {
  final player = g.descendants().whereType<Player>().single;
  final input  = g.playerController;
  final world  = player.parent!;
  final hero   = player.hero;
  var think = 0.0, t = 0.0;
  var lastRoom = 0;
  int? bossHp;
  Vector2 move = Vector2.zero();

  for (; t < _maxSeconds; t += _dt) {
    final o = g.overlays;
    if (o.isActive('gameOver') || o.isActive('runWon')) break;
    if (o.isActive('upgradeChoice')) {
      g.chooseUpgrade(g.pendingUpgrades[rng.nextInt(g.pendingUpgrades.length)]);
    }
    if (o.isActive('roomChoice')) {
      g.chooseDoor(g.pendingChoices[rng.nextInt(g.pendingChoices.length)]);
    }

    final enemies = world.children.whereType<Enemy>().where((e) => !e.isDead).toList();
    if (enemies.any((e) => e.archetype.maxHp >= 300)) bossHp ??= player.hp;
    think -= _dt;
    if (think <= 0) {
      think = bot.react * (0.7 + 0.6 * rng.nextDouble());
      if (enemies.isEmpty) {
        // Vyčištěno: k bráně; mezi vlnami jen postává.
        final gate = nearestGate(player.position) - player.position;
        move = g.debugGateOpen ? gate.normalized() : Vector2.zero();
        if (g.debugGateOpen) input.pushAction(PlayerAction(PlayerActionKind.dash, move));
      } else {
        move = _decide(bot, rng, player, hero, input, enemies,
            world.children.whereType<BossProjectile>().toList());
      }
    }
    input.driftDelta = move.clone();
    g.update(_dt);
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

Vector2 _decide(Bot bot, Random rng, Player p, HeroDef hero,
    PlayerController input, List<Enemy> enemies, List<BossProjectile> shots) {
  double dist(PositionComponent c) => c.position.distanceTo(p.position);
  enemies.sort((a, b) => dist(a).compareTo(dist(b)));
  final near = enemies.first;
  final away = (p.position - near.position)..normalize();
  final side = Vector2(-away.y, away.x) * (rng.nextBool() ? 1.0 : -1.0);
  int within(double r) => enemies.where((e) => dist(e) < r).length;
  final big = near.archetype.maxHp >= 300;

  final threat = dist(near) < near.archetype.radius + Balance.playerRadius + 45 &&
      near.archetype.contactDamage > 0;
  final shot = shots.any((s) => dist(s) < 130 &&
      s.velocity.dot(p.position - s.position) > 0);
  if ((threat || shot) && rng.nextDouble() < bot.dodge) {
    input.pushAction(PlayerAction(
        PlayerActionKind.dash, shot && !threat ? side : (away + side * 0.5).normalized()));
  } else if (hero.circle == HeroCircle.nova && p.atp >= Balance.atpSpecialCost &&
      (within(220) >= 3 || big && dist(near) < 200)) {
    input.pushAction(const PlayerAction(PlayerActionKind.aoe));
  } else if (hero.circle == HeroCircle.burst && p.hp > 40 &&
      within(Balance.burstRadius) >= 3) {
    input.pushAction(const PlayerAction(PlayerActionKind.aoe));
  } else if (hero.flickBack == HeroReturn.net && p.atp >= Balance.netAtpCost &&
      within(Balance.netRadius) >= 3) {
    input.pushAction(const PlayerAction(PlayerActionKind.juke));
  }

  // Kruh kolem chřipkového bosse hlásí výboj: ven z něj, když si ho všimne.
  if (near is FluBoss && near.disguised &&
      dist(near) < Balance.fluShockRadius + Balance.playerRadius + 10 &&
      rng.nextDouble() < bot.dodge) {
    return away;
  }

  // Odstup: na dostřel, ale mimo dotyk; od velkého podle povahy bota.
  final want = min(big ? bot.bossRange : 220.0, hero.attackRange * 0.8);
  final d    = dist(near);
  if (d > want + 25) return -away;
  if (d < want - 25) return (away + side * 0.4).normalized();
  return side;
}

Future<void> _measure(Bot bot, HeroId hero, BiomeId biome) async {
  final c = ProviderContainer();
  c.read(heroUnlocksProvider.notifier).set(HeroId.values.toSet());
  c.read(biomeUnlocksProvider.notifier).set(BiomeId.values.toSet());
  final rng = Random(7);
  final g = ImmunoGame(
    providerContainer: c,
    initialMeta: MetaProgress(hero: hero, biome: biome, tutorialDone: true),
    random: rng,
  );
  for (final o in const ['mainMenu', 'hud', 'pause', 'gameOver', 'runWon',
      'roomChoice', 'upgradeChoice', 'transition', 'bookToast', 'gesture']) {
    g.overlays.addEntry(o, (_, _) => const SizedBox());
  }
  g.onGameResize(Vector2(390, 844));
  // ignore: invalid_use_of_internal_member
  await g.load();
  // ignore: invalid_use_of_internal_member
  g.mount();
  g.update(0);
  await g.ready();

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
      for (final bot in _bots) {
        test('${biome.name} ${hero.name} ${bot.name}', () {
          debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
          addTearDown(() => debugDefaultTargetPlatformOverride = null);
          // Přechody mezi místnostmi nečekají v reálném čase.
          return runZoned(
            () => _measure(bot, hero, biome),
            zoneSpecification: ZoneSpecification(
              createTimer: (self, parent, zone, _, f) =>
                  parent.createTimer(zone, Duration.zero, f),
            ),
          );
        }, timeout: const Timeout(Duration(minutes: 30)));
      }
    }
  }
}
