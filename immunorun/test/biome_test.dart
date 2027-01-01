// Plíce: data, zámek, šíření viru přes buňky a boss chřipka. Kůže se nezměnila.

import 'package:flame/components.dart';
import 'package:flame/game.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/config/balance.dart';
import 'package:immunorun/domain/biome.dart';
import 'package:immunorun/domain/enemy_archetype.dart';
import 'package:immunorun/domain/lore.dart';
import 'package:immunorun/domain/meta_progress.dart';
import 'package:immunorun/domain/room_type.dart';
import 'package:immunorun/domain/status_effects.dart';
import 'package:immunorun/game/components/enemies/flu_boss.dart';
import 'package:immunorun/game/components/enemies/infected_cell.dart';
import 'package:immunorun/game/components/enemies/mini_boss.dart';
import 'package:immunorun/game/components/enemies/virus.dart';
import 'package:immunorun/game/components/host_cell.dart';
import 'package:immunorun/game/components/player/player.dart';
import 'package:immunorun/game/components/player/player_controller.dart';
import 'package:immunorun/game/immuno_game.dart';
import 'package:immunorun/game/systems/swarmer_pool.dart';
import 'package:immunorun/game/systems/wave_composition.dart';
import 'package:immunorun/game/systems/wave_controller.dart';
import 'package:immunorun/game/world/arena.dart';
import 'package:immunorun/game/world/background.dart';
import 'package:immunorun/ui/unlocks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('data', () {
    test('kůže nemá viry, plíce nemají biofilm', () {
      for (final room in [RoomType.combat, RoomType.elite]) {
        for (var d = 0; d < 4; d++) {
          final skin = composeWave(roomType: room, difficulty: d);
          expect(skin.viruses, 0);
          final lung =
              composeWave(roomType: room, difficulty: d, biome: lungBiome);
          expect(lung.tanks, 0);
          expect(lung.viruses, greaterThan(0));
        }
      }
      expect(epitheliumBiome.boss, EnemyType.shooter);
      expect(lungBiome.boss, EnemyType.fluBoss);
    });

    test('první místnost plic jsou jen viry, pak se přidají bakterie', () {
      expect(composeWave(roomType: RoomType.combat, difficulty: 0,
          biome: lungBiome).swarmers, 0);
      expect(composeWave(roomType: RoomType.combat, difficulty: 1,
          biome: lungBiome).swarmers, greaterThan(0));
    });

    test('každý nepřítel má klíč zabijáka, vakcinaci a 3. pád', () {
      for (final t in EnemyType.values) {
        expect(vaccinationTarget(killedByKey(t)), t);
        expect(killedByLabelCz(killedByKey(t)), isNotNull, reason: t.name);
      }
      expect(loreForKilledBy('fluBoss')!.id, 'enemy.boss.flu');
      expect(lore.byRef(EnemyType.virus).id, 'enemy.virus');
    });

    test('uložený biom', () {
      for (final id in BiomeId.values) {
        expect(biomeIdFromName(id.name), id);
        expect(biomeDef(id).id, id);
        expect(MetaProgress.fromMap(MetaProgress(biome: id).toMap()).biome, id);
      }
      expect(biomeIdFromName(null), BiomeId.epithelium);
      expect(MetaProgress.fromMap(const {}).biome, BiomeId.epithelium);
    });
  });

  test('zámek: vybrané plíce se bez odemčení nepoužijí', () {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    expect(c.read(biomeUnlocksProvider), {BiomeId.epithelium});
    final game = ImmunoGame(
        providerContainer: c,
        initialMeta: const MetaProgress(biome: BiomeId.lung));
    expect(game.activeBiome, BiomeId.epithelium);
    c.read(biomeUnlocksProvider.notifier).set({BiomeId.lung});
    expect(c.read(biomeUnlocksProvider), BiomeId.values.toSet());
    expect(game.activeBiome, BiomeId.lung);
  });

  test('zdravé buňky leží nad arénou a pod hráčem', () {
    final cell = HostCell(center: Vector2.zero()).priority;
    expect(BackgroundLayer().priority, lessThan(ArenaComponent().priority));
    expect(cell, greaterThan(ArenaComponent().priority));
    expect(cell, lessThan(Player(controller: PlayerController()).priority));
  });

  group('mechaniky', () {
    late FlameGame game;
    late World world;
    late Player player;
    late WaveController waves;
    late List<EnemyType> hits;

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
      // Hráč ve světě není, takže nestřílí; nepřátelé z něj čtou jen polohu.
      player = Player(controller: PlayerController())
        ..position = Vector2(1000, 1000);
      hits  = [];
      waves = WaveController(
        player:          player,
        world:           world,
        onPlayerContact: hits.add,
        swarmerPool:     SwarmerPool(onPlayerContact: () {}),
      )
        ..biome = lungBiome
        ..setRoom(RoomType.combat)
        ..hold = true; // vlna jen v testu, který ji chce
      await world.add(waves);
      await game.ready();
    });

    Future<void> run(double seconds) async {
      for (var t = 0.0; t < seconds; t += 1 / 30) {
        game.update(1 / 30);
        await game.ready();
      }
    }

    Iterable<T> all<T extends Component>() => world.children.whereType<T>();

    test('vlna v plicích připraví buňky na dostřel a uvnitř arény', () async {
      waves.hold = false;
      player.position = Vector2(40, 40); // roh: buňky nesmí být za zdí
      await run(Balance.waveCountdown + 0.2);
      expect(all<HostCell>(), hasLength(Balance.lungHostCells));
      for (final c in all<HostCell>()) {
        expect(c.x, inInclusiveRange(0, Balance.arenaWidth));
        expect(c.y, inInclusiveRange(0, Balance.arenaHeight));
      }
      expect(all<Virus>(), isNotEmpty);
    });

    test('virus nakazí bližší buňku a z ní vylezou další viry', () async {
      await world.add(HostCell(center: Vector2(2000, 1000)));
      waves.spawnVirus(Vector2(2100, 1000));
      await game.ready();
      await run(1);
      expect(all<Virus>(), isEmpty);
      expect(all<HostCell>(), isEmpty);
      expect(all<InfectedCell>(), hasLength(1));

      await run(Balance.infectedCellBurstTime + 0.1);
      expect(all<InfectedCell>(), isEmpty);
      expect(all<Virus>(), hasLength(Balance.infectedCellBurstCount));
    });

    test('zničená nakažená buňka už viry nepustí', () async {
      await world.add(HostCell(center: Vector2(2000, 1000)));
      waves.spawnVirus(Vector2(2060, 1000));
      await game.ready();
      await run(1);
      all<InfectedCell>().single.takeDamage(infectedCellArchetype.maxHp);
      await run(Balance.infectedCellBurstTime + 1);
      expect(all<InfectedCell>(), isEmpty);
      expect(all<Virus>(), isEmpty);
    });

    test('bližšího hráče virus napadne a hlásí se jako virus', () async {
      await world.add(HostCell(center: Vector2(2000, 1000)));
      waves.spawnVirus(Vector2(1080, 1000));
      await game.ready();
      final hp = player.hp;
      await run(1);
      expect(hits, contains(EnemyType.virus));
      expect(player.hp, lessThan(hp));
    });

    group('boss chřipka', () {
      late FluBoss boss;
      late int buds;

      setUp(() async {
        buds = 0;
        boss = FluBoss(
          player:          player,
          onPlayerContact: () => hits.add(EnemyType.fluBoss),
          onBud:           (_) => buds++,
        )..position = Vector2(1800, 1000);
        await world.add(boss);
        await game.ready();
      });

      test('pluje za hráčem a síť ho nechytí', () async {
        final d = boss.position.distanceTo(player.position);
        boss.applyStatus(StatusEffect.trapped);
        await run(1);
        expect(boss.position.distanceTo(player.position), lessThan(d - 50));
      });

      test('změna povrchu setřese značky, chrání a vypustí kruh', () async {
        boss.applyStatus(StatusEffect.opsonized);
        while (!boss.disguised) {
          await run(0.1);
          if (!boss.disguised) boss.applyStatus(StatusEffect.opsonized);
        }
        expect(boss.hasStatus(StatusEffect.opsonized), isFalse);
        expect(all<BossProjectile>(), hasLength(Balance.fluRingCount));
        final hp = boss.hp;
        boss.takeDamage(20);
        expect(hp - boss.hp, (20 * Balance.fluDisguiseDamageMulti).round());

        await run(Balance.fluDisguiseDuration + 0.1);
        expect(boss.disguised, isFalse);
        expect(buds, 0, reason: 'viry pučí až ve druhé fázi');
      });

      test('stojící hráč je v mezeře kruhu', () async {
        while (!boss.disguised) {
          await run(0.1);
        }
        boss.removeFromParent();
        final toPlayer = player.position - all<BossProjectile>().first.position;
        await run(toPlayer.length / Balance.fluRingSpeed + 0.5);
        expect(hits, isEmpty);
      });

      test('změna povrchu končí výbojem: zblízka zraní, zdálky ne', () async {
        for (final near in [false, true]) {
          while (!boss.disguised) {
            boss.position = Vector2(1800, 1000); // ať se hráče nedotkne
            await run(0.05);
          }
          for (final p in all<BossProjectile>().toList()) {
            p.removeFromParent();
          }
          final reach = Balance.fluShockRadius + Balance.playerRadius;
          final hp    = player.hp;
          while (boss.disguised) {
            boss.position =
                player.position + Vector2(near ? reach - 20 : reach + 40, 0);
            await run(0.05);
          }
          expect(hp - player.hp, near ? Balance.fluShockDamage : 0);
        }
      });

      test('pod polovinou zdraví začne pučet', () async {
        var shift = 0;
        boss.onPhaseShift = () => shift++;
        boss.takeDamage(boss.hp ~/ 2 + 1);
        await run(0.2);
        expect(boss.phase, 2);
        expect(shift, 1);
        expect(buds, Balance.fluBudCount);
      });
    });
  });
}
