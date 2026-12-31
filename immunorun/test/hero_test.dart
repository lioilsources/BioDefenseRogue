// Druhá postava (neutrofil): čísla, zámek a mechaniky. Makrofág se nezměnil.

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/config/balance.dart';
import 'package:immunorun/domain/hero.dart';
import 'package:immunorun/domain/meta_progress.dart';
import 'package:immunorun/domain/status_effects.dart';
import 'package:immunorun/domain/upgrade.dart';
import 'package:immunorun/game/components/enemies/enemy.dart';
import 'package:immunorun/game/components/enemies/mini_boss.dart';
import 'package:immunorun/game/components/enemies/tank.dart';
import 'package:immunorun/game/components/net_zone.dart';
import 'package:immunorun/game/components/player/player.dart';
import 'package:immunorun/game/components/player/player_controller.dart';
import 'package:immunorun/game/components/projectile.dart';
import 'package:immunorun/game/immuno_game.dart';
import 'package:immunorun/game/systems/fever_controller.dart';
import 'package:immunorun/game/systems/upgrade_controller.dart';
import 'package:immunorun/ui/hero_unlocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('data', () {
    test('makrofág má původní čísla hry', () {
      expect(macrophageHero.maxHp, Balance.playerMaxHp);
      expect(macrophageHero.speedMulti, 1.0);
      expect(macrophageHero.attackRate, Balance.primaryFireRate);
      expect(macrophageHero.attackRange, Balance.primaryRange);
      expect(macrophageHero.attackDamage, Balance.projectileDamage);
      expect(macrophageHero.circle, HeroCircle.nova);
      expect(macrophageHero.flickBack, HeroReturn.pulse);
    });

    test('neutrofil je rychlejší, křehčí a útočí zblízka', () {
      expect(neutrophilHero.maxHp, lessThan(macrophageHero.maxHp));
      expect(neutrophilHero.speedMulti, greaterThan(1));
      expect(neutrophilHero.attackRange, lessThan(macrophageHero.attackRange));
      expect(neutrophilHero.attackRate, greaterThan(macrophageHero.attackRate));
    });

    test('uložené jméno postavy', () {
      for (final id in HeroId.values) {
        expect(heroIdFromName(id.name), id);
        expect(heroDef(id).id, id);
      }
      expect(heroIdFromName(null), HeroId.macrophage);
      expect(heroIdFromName('neznámá'), HeroId.macrophage);
    });
  });

  group('zámek', () {
    ImmunoGame game(ProviderContainer c, HeroId hero) => ImmunoGame(
        providerContainer: c, initialMeta: MetaProgress(hero: hero));

    test('výchozí stav: jen makrofág, vybraný neutrofil se nepoužije', () {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      expect(c.read(heroUnlocksProvider), {HeroId.macrophage});
      expect(game(c, HeroId.neutrophil).activeHero, HeroId.macrophage);
    });

    test('po odemčení platí volba hráče a makrofág zůstává', () {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      c.read(heroUnlocksProvider.notifier).set({HeroId.neutrophil});
      expect(c.read(heroUnlocksProvider), HeroId.values.toSet());
      expect(game(c, HeroId.neutrophil).activeHero, HeroId.neutrophil);
      expect(game(c, HeroId.macrophage).activeHero, HeroId.macrophage);
    });

    test('volba se uloží jednou', () {
      final c = ProviderContainer();
      addTearDown(c.dispose);
      final saved = <HeroId>[];
      final g = ImmunoGame(
          providerContainer: c, onMetaChanged: (m) => saved.add(m.hero));
      g..selectHero(HeroId.neutrophil)..selectHero(HeroId.neutrophil);
      expect(saved, [HeroId.neutrophil]);
    });
  });

  group('mechaniky', () {
    late FlameGame game;
    late World world;
    late PlayerController input;
    late Player player;

    setUp(() async {
      game  = FlameGame();
      world = World();
      game.onGameResize(Vector2(800, 600));
      // ignore: invalid_use_of_internal_member
      await game.load();
      // ignore: invalid_use_of_internal_member
      game.mount();
      game.update(0);
      await game.add(world);
      input  = PlayerController();
      player = Player(controller: input)
        ..hero     = neutrophilHero
        ..maxHp    = neutrophilHero.maxHp
        ..upgrades = UpgradeController()
        ..position = Vector2(1000, 1000)
        ..reset();
      await world.addAll([input, player]);
      await game.ready();
    });

    Future<Tank> tankAt(double distance) async {
      final t = Tank(player: player, onPlayerContact: () {})
        ..position = player.position + Vector2(distance, 0);
      await world.add(t);
      await game.ready();
      return t;
    }

    void act(PlayerActionKind kind) {
      input.pushAction(PlayerAction(kind));
      game.update(1 / 60);
      game.update(0); // připojí přidané komponenty
    }

    test('kouše jen v dosahu a bez střely', () async {
      final far = await tankAt(Balance.biteRange + 40);
      game.update(1 / 60);
      expect(far.hp, far.archetype.maxHp);

      final near = await tankAt(Balance.biteRange - 40);
      game.update(1 / 60);
      game.update(0);
      expect(near.hp, near.archetype.maxHp - Balance.biteDamage.round());
      expect(world.children.whereType<Projectile>(), isEmpty);
    });

    test('kousnutí nese statusy karet', () async {
      player.upgrades!.acquire(UpgradeId.histamin);
      final t = await tankAt(100);
      game.update(1 / 60);
      expect(t.hasStatus(StatusEffect.slowed), isTrue);
    });

    test('pyrogen topí za sekundu stejně jako u makrofága', () async {
      player.upgrades!.acquire(UpgradeId.pyrogen);
      var rise = 0.0;
      player.onFeverRise = (d) => rise += d;
      await tankAt(100);
      game.update(1 / 60);
      expect(rise * Balance.biteRate,
          closeTo(Balance.pyrogenFeverPerShot * Balance.primaryFireRate, 1e-9));
    });

    test('vzplanutí zraní okolí, stojí zdraví a zvedá horečku', () async {
      var ability = 0;
      player.onAbilityUsed = () => ability++;
      final atp  = player.atp;
      final near = await tankAt(Balance.burstRadius - 30); // mimo kousnutí
      final far  = await tankAt(Balance.burstRadius + 60);
      act(PlayerActionKind.aoe);
      expect(near.hp, near.archetype.maxHp - Balance.burstDamage.round());
      expect(far.hp, far.archetype.maxHp);
      expect(player.hp, neutrophilHero.maxHp - Balance.burstHpCost);
      expect(player.isInvulnerable, isFalse);
      expect(player.atp, atp);
      expect(ability, 1);

      act(PlayerActionKind.aoe); // ještě se neobnovilo
      expect(ability, 1);
    });

    test('vzplanutí hráče nezabije', () {
      player.drainHp(player.hp - Balance.burstHpCost);
      act(PlayerActionKind.aoe);
      expect(player.hp, Balance.burstHpCost);
    });

    test('karta NADPH zesílí vzplanutí', () async {
      player.upgrades!.acquire(UpgradeId.nadph);
      final t = await tankAt(Balance.burstRadius - 30);
      act(PlayerActionKind.aoe);
      expect(t.hp, t.archetype.maxHp -
          (Balance.burstDamage * Balance.nadphPulseMulti).round());
    });

    test('síť stojí ATP, drží nepřítele a pak ho pustí', () async {
      final t   = await tankAt(Balance.netRadius - 20);
      final hp  = player.hp;
      final seen = <StatusEffect>[];
      t.onStatusApplied = seen.add;
      act(PlayerActionKind.juke);
      expect(player.atp, closeTo(Balance.atpMax - Balance.netAtpCost, 0.2));
      expect(player.hp, hp);
      expect(world.children.whereType<NetZone>(), hasLength(1));

      game.update(1 / 60);
      final held = t.position.clone();
      for (var i = 0; i < 60; i++) {
        game.update(1 / 60); // kousnutí ho neodhodí
      }
      expect(t.position.distanceTo(held), lessThan(0.5));
      expect(seen, [StatusEffect.trapped], reason: 'obnovení se nehlásí');

      player.position = Vector2(2000, 1000);
      for (var i = 0; i < 60 * 4; i++) {
        game.update(1 / 60);
      }
      expect(world.children.whereType<NetZone>(), isEmpty);
      expect(t.hasStatus(StatusEffect.trapped), isFalse);
      expect(t.position.distanceTo(held), greaterThan(10));
    });

    test('bez ATP síť nevznikne', () {
      for (var i = 0; i < 5; i++) {
        act(PlayerActionKind.juke);
      }
      expect(world.children.whereType<NetZone>(),
          hasLength(Balance.atpMax ~/ Balance.netAtpCost));
    });

    test('bosse síť nechytí', () {
      final Enemy boss = MiniBoss(
        player:          player,
        feverGetter:     () => FeverController().snapshot,
        onPlayerContact: () {},
      )..applyStatus(StatusEffect.trapped);
      expect(boss.hasStatus(StatusEffect.trapped), isFalse);
    });

    test('změna postavy vymění sprite za jediný jiný', () async {
      player.hero = macrophageHero;
      await Future<void>.delayed(const Duration(milliseconds: 50));
      await game.ready();
      game.update(0);
      final sprites = player.children.whereType<SpriteComponent>();
      expect(sprites, hasLength(1));
      expect(sprites.single.size.y, Balance.playerSpriteHeight);
    });
  });
}
