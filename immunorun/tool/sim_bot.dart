// Společné části robotů, kteří hrají skutečnou hru (ImmunoGame) bez obrazu:
// tool/balance_sim.dart (obtížnost), test/chaos_bot_test.dart (hledání chyb).

// ignore_for_file: invalid_use_of_visible_for_testing_member

import 'dart:async';
import 'dart:math';

import 'package:flame/components.dart' hide Timer;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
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

/// Délka jednoho snímku simulace (s).
const simDt = 1 / 30;

/// Bot rozhoduje jednou za [react] s; hrozbě uhne s pravděpodobností [dodge].
class Bot {
  const Bot(this.name, {required this.react, required this.dodge, required this.bossRange});
  final String name;
  final double react;
  final double dodge;
  final double bossRange; // odstup, který drží od velkého nepřítele
}

const simBots = [
  Bot('začátečník',         react: 0.50, dodge: 0.45, bossRange: 170),
  Bot('zkušený',            react: 0.25, dodge: 0.80, bossRange: 170),
  Bot('zkušený, zdálky',    react: 0.25, dodge: 0.80, bossRange: 300),
];

/// Hra připravená v hlavním menu, všechny postavy a biomy odemčené.
Future<ImmunoGame> createSimGame({
  required HeroId hero,
  required BiomeId biome,
  required Random rng,
}) async {
  final c = ProviderContainer();
  c.read(heroUnlocksProvider.notifier).set(HeroId.values.toSet());
  c.read(biomeUnlocksProvider.notifier).set(BiomeId.values.toSet());
  final g = ImmunoGame(
    providerContainer: c,
    initialMeta: MetaProgress(hero: hero, biome: biome, tutorialDone: true),
    random: rng,
  );
  for (final o in const ['mainMenu', 'hud', 'pause', 'gameOver', 'runWon',
      'roomChoice', 'upgradeChoice', 'transition', 'book', 'bookToast',
      'gesture']) {
    g.overlays.addEntry(o, (_, _) => const SizedBox());
  }
  g.onGameResize(Vector2(390, 844));
  // ignore: invalid_use_of_internal_member
  await g.load();
  // ignore: invalid_use_of_internal_member
  g.mount();
  g.update(0);
  await g.ready();
  return g;
}

/// Hraje za hráče: pohyb, útoky, karty a dveře.
class BotPilot {
  BotPilot(this.game, this.bot, this.rng)
      : player = game.descendants().whereType<Player>().single;

  final ImmunoGame game;
  final Bot        bot;
  final Random     rng;
  final Player     player;

  double  _think = 0;
  Vector2 _move  = Vector2.zero();

  World get world => player.parent! as World;

  List<Enemy> get enemies =>
      world.children.whereType<Enemy>().where((e) => !e.isDead).toList();

  bool get bossAlive => enemies.any((e) => e.archetype.maxHp >= 300);

  /// Vybere kartu a dveře, když je hra nabízí.
  void choose() {
    final g = game;
    if (g.overlays.isActive('upgradeChoice')) {
      g.chooseUpgrade(g.pendingUpgrades[rng.nextInt(g.pendingUpgrades.length)]);
    }
    if (g.overlays.isActive('roomChoice')) {
      g.chooseDoor(g.pendingChoices[rng.nextInt(g.pendingChoices.length)]);
    }
  }

  /// Nastaví ovládání na další snímek.
  void steer(double dt) {
    final input = game.playerController;
    _think -= dt;
    if (_think <= 0) {
      _think = bot.react * (0.7 + 0.6 * rng.nextDouble());
      final alive = enemies;
      if (alive.isEmpty) {
        // Vyčištěno: k bráně; mezi vlnami jen postává.
        final gate = nearestGate(player.position) - player.position;
        _move = game.debugGateOpen ? gate.normalized() : Vector2.zero();
        if (game.debugGateOpen) {
          input.pushAction(PlayerAction(PlayerActionKind.dash, _move));
        }
      } else {
        _move = _decide(input, alive,
            world.children.whereType<BossProjectile>().toList());
      }
    }
    input.driftDelta = _move.clone();
  }

  Vector2 _decide(
      PlayerController input, List<Enemy> enemies, List<BossProjectile> shots) {
    final p    = player;
    final hero = p.hero;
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
}

/// Hodiny místo skutečného čekání (`runZoned(…, zoneSpecification: zone)`).
/// Dokud je [instant], časovače doběhnou hned; pak je posouvá [advance].
class SimClock {
  bool   instant = true;
  double _now    = 0;
  final List<_SimTimer> _timers = [];

  ZoneSpecification get zone => ZoneSpecification(
        createTimer: (self, parent, zone, duration, f) {
          if (instant || duration <= Duration.zero) {
            return parent.createTimer(zone, Duration.zero, f);
          }
          final t = _SimTimer(_now + duration.inMicroseconds / 1e6, f);
          _timers.add(t);
          return t;
        },
      );

  /// Zahodí čekající časovače a vrátí čas na nulu (před další nezávislou
  /// hrou; jinak by zaokrouhlení velkého času posouvalo časovače o snímek).
  void reset() {
    _now = 0;
    for (final t in _timers) {
      t.cancel();
    }
    _timers.clear();
  }

  void advance(double dt) {
    _now += dt;
    final due = _timers.where((t) => t.isActive && t.due <= _now).toList()
      ..sort((a, b) => a.due.compareTo(b.due));
    for (final t in due) {
      if (t.isActive) t.fire();
    }
    _timers.removeWhere((t) => !t.isActive);
  }
}

class _SimTimer implements Timer {
  _SimTimer(this.due, this._callback);

  final double due;
  final void Function() _callback;
  bool _active = true;

  void fire() {
    _active = false;
    _callback();
  }

  @override
  bool get isActive => _active;
  @override
  int get tick => _active ? 0 : 1;
  @override
  void cancel() => _active = false;
}
