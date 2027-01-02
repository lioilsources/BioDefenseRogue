import 'package:flame/components.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/config/balance.dart';
import 'package:immunorun/domain/meta_progress.dart';
import 'package:immunorun/game/components/player/gate_pointer.dart';
import 'package:immunorun/game/systems/tutorial_controller.dart';

void main() {
  test('kroky: tažení → švih → dvojšvih → tam a zpět → kruh → brána → hotovo', () {
    final t = TutorialController(done: false);
    expect(t.hint(roomCleared: false), TutorialStep.move);
    t.onDash(); // gesto mimo pořadí krok nepřeskočí
    expect(t.step, TutorialStep.move);
    t.update(Balance.tutorialMoveSeconds, moving: true);
    expect(t.step, TutorialStep.dash);
    t.onDash();
    expect(t.step, TutorialStep.charge);
    t.onDash(); // jeden švih na průraz nestačí
    expect(t.step, TutorialStep.charge);
    t.onCharge();
    expect(t.step, TutorialStep.flickBack);
    t.onFlickBack();
    expect(t.holdsWave, isTrue);
    t.onNova();
    expect(t.holdsWave, isFalse);
    expect(t.hint(roomCleared: false), isNull);
    expect(t.hint(roomCleared: true), TutorialStep.gate);
    expect(t.onRoomLeft(), isTrue);
    expect(t.hint(roomCleared: true), isNull);
    expect(t.onRoomLeft(), isFalse);
  });

  test('kdo gesto nenajde, po limitu pokračuje a vlna začne', () {
    final t = TutorialController(done: false);
    for (var i = 0; i < 5; i++) {
      expect(t.holdsWave, isTrue);
      t.update(Balance.tutorialStepTimeout, moving: false);
    }
    expect(t.holdsWave, isFalse);
  });

  test('hotový návod nic nedrží ani neukazuje', () {
    final t = TutorialController(done: true);
    expect(t.holdsWave, isFalse);
    expect(t.hint(roomCleared: true), isNull);
  });

  test('meta: návod uvidí jednou i ten, kdo už hrál', () {
    expect(MetaProgress.fromMap({'totalRuns': 2}).tutorialDone, isFalse);
    expect(MetaProgress.fromMap({}).tutorialDone, isFalse);
    final done = const MetaProgress().copyWith(tutorialDone: true);
    expect(MetaProgress.fromMap(done.toMap()).tutorialDone, isTrue);
  });

  test('nejbližší brána', () {
    const w = Balance.arenaWidth, h = Balance.arenaHeight;
    expect(nearestGate(Vector2(w / 2, 100)), Vector2(w / 2, 0));
    expect(nearestGate(Vector2(w - 50, h / 2)), Vector2(w, h / 2));
  });
}
