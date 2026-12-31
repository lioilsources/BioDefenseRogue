// Zásah a ztráta zdraví horečkou se chovají jinak: horečka nedává
// neporazitelnost ani ji nerespektuje.

import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/config/balance.dart';
import 'package:immunorun/domain/upgrade.dart';
import 'package:immunorun/game/components/player/player.dart';
import 'package:immunorun/game/components/player/player_controller.dart';
import 'package:immunorun/game/systems/fever_controller.dart';
import 'package:immunorun/game/systems/upgrade_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Player player() => Player(controller: PlayerController());

  test('horečka ubírá i během neporazitelnosti a sama ji nespustí', () {
    final p = player();
    p.drainHp(2);
    expect(p.hp, Balance.playerMaxHp - 2);
    expect(p.isInvulnerable, isFalse);

    p.takeDamage(8);
    expect(p.isInvulnerable, isTrue);
    p.takeDamage(8); // neporazitelnost po zásahu
    p.drainHp(3);
    expect(p.hp, Balance.playerMaxHp - 2 - 8 - 3);
  });

  test('drainHp hlásí smrt jen jednou', () {
    final p = player();
    expect(p.drainHp(Balance.playerMaxHp - 1), isFalse);
    expect(p.drainHp(1), isTrue);
    expect(p.isDead, isTrue);
    expect(p.drainHp(1), isFalse);
  });

  test('léčení mrtvého hráče neoživí', () {
    final p = player()..drainHp(Balance.playerMaxHp);
    p.heal(Balance.hojeniHealPerWave);
    expect(p.isDead, isTrue);
  });

  test('nesmrtelnost pro screenshoty platí i na horečku', () {
    final p = player()..debugImmortal = true;
    expect(p.drainHp(500), isFalse);
    expect(p.hp, Balance.playerMaxHp);
  });

  test('neutralizace zmenší zásah, ne ztrátu horečkou', () {
    final p = player()
      ..upgrades = (UpgradeController()..acquire(UpgradeId.neutralizace));
    p.takeDamage(15);
    final hit = (15 * Balance.neutralizaceDamageMulti).round();
    expect(p.hp, Balance.playerMaxHp - hit);
    p.drainHp(10);
    expect(p.hp, Balance.playerMaxHp - hit - 10);
  });

  test('chemotaxe zvětší dosah sběru', () {
    final p = player();
    expect(p.pickupMagnetRadius, Balance.pickupMagnetRadius);
    p.upgrades = UpgradeController()..acquire(UpgradeId.chemotaxe);
    expect(p.pickupMagnetRadius,
        Balance.pickupMagnetRadius * Balance.chemotaxeMagnetMulti);
  });

  test('vysoká horečka ubere za 3 s správný počet HP při 60 fps', () {
    final f = FeverController()..riseBy(Balance.feverHyperStart + 1 - Balance.feverMin);
    var lost = 0;
    for (var i = 0; i < 180; i++) {
      f.update(1 / 60);
      lost += f.takeHpDrain();
    }
    expect(f.snapshot.zone, FeverZone.hyper);
    expect(lost, inInclusiveRange(
        (3 * Balance.feverHpDrainHyper).floor() - 1,
        (3 * Balance.feverHpDrainHyper).floor()));
  });

  test('mírná horečka zdraví neubírá a reset smaže zbytek', () {
    final f = FeverController()..riseBy(Balance.feverFebrilStart + 1 - Balance.feverMin);
    for (var i = 0; i < 120; i++) {
      f.update(1 / 60);
    }
    expect(f.takeHpDrain(), 0);

    f.riseBy(10);
    f.update(1 / Balance.feverHpDrainHyper);
    f.reset();
    expect(f.takeHpDrain(), 0);
  });
}
