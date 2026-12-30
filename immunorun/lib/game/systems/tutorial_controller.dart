// Čistý Dart — návod v první místnosti: tažení, švih, kruh, cesta k bráně.
// Dokud hráč zkouší gesta, vlna nezačne; kdo gesto nenajde, jde po chvíli dál.

import '../../config/balance.dart';

enum TutorialStep { move, dash, nova, gate, done }

class TutorialController {
  TutorialController({required bool done})
      : _step = done ? TutorialStep.done : TutorialStep.move;

  TutorialStep _step;
  double _elapsed = 0;
  double _moved   = 0;

  TutorialStep get step => _step;

  /// Gesta se zkouší v klidu, první vlna čeká.
  bool get holdsWave => _step.index < TutorialStep.gate.index;

  void update(double dt, {required bool moving}) {
    if (!holdsWave) return;
    _elapsed += dt;
    if (_step == TutorialStep.move && moving) {
      _moved += dt;
      if (_moved >= Balance.tutorialMoveSeconds) return _next();
    }
    if (_elapsed >= Balance.tutorialStepTimeout) _next();
  }

  void onDash() {
    if (_step == TutorialStep.dash) _next();
  }

  void onNova() {
    if (_step == TutorialStep.nova) _next();
  }

  /// Hráč odešel bránou. Vrátí true, když tím návod skončil (uložit do mety).
  bool onRoomLeft() {
    if (_step == TutorialStep.done) return false;
    _step = TutorialStep.done;
    return true;
  }

  /// Co ukázat v HUD; k bráně posílá až po vyčištění místnosti.
  TutorialStep? hint({required bool roomCleared}) => switch (_step) {
        TutorialStep.done => null,
        TutorialStep.gate => roomCleared ? TutorialStep.gate : null,
        final s           => s,
      };

  void _next() {
    _step    = TutorialStep.values[_step.index + 1];
    _elapsed = 0;
  }
}
