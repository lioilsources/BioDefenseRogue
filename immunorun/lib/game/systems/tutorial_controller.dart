// Čistý Dart — návod v první místnosti: všech pět pohybů prstem a cesta k bráně.
// Dokud hráč zkouší gesta, vlna nezačne; kdo gesto nenajde, jde po chvíli dál.

import '../../config/balance.dart';

/// charge = dvojitý švih stejným směrem, flickBack = švih tam a zpět.
enum TutorialStep { move, dash, charge, flickBack, nova, gate, done }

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

  void onDash()      => _did(TutorialStep.dash);
  void onCharge()    => _did(TutorialStep.charge);
  void onFlickBack() => _did(TutorialStep.flickBack);
  void onNova()      => _did(TutorialStep.nova);

  void _did(TutorialStep gesture) {
    if (_step == gesture) _next();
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
