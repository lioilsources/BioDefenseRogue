import 'package:flutter/material.dart';

import '../../config/balance.dart';
import '../../domain/hero.dart';
import '../../game/immuno_game.dart';
import '../../game/systems/tutorial_controller.dart';
import '../../l10n/app_localizations.dart';
import '../hud/tutorial_hint.dart';

/// Přehled ovládání (menu a pauza): každý pohyb prstem s ukázkou a větou.
/// Čte stejné věty jako návod v první místnosti.
class ControlsOverlay extends StatelessWidget {
  const ControlsOverlay({super.key, required this.game});

  final ImmunoGame game;

  static const _gestures = [
    TutorialStep.move,
    TutorialStep.dash,
    TutorialStep.charge,
    TutorialStep.flickBack,
    TutorialStep.nova,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final hero = heroDef(game.activeHero);
    const note = TextStyle(color: Colors.white70, fontSize: 14);
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, _) => game.closeControls(),
      child: Stack(
        children: [
          ModalBarrier(color: Colors.black87, onDismiss: game.closeControls),
          SafeArea(
            child: Center(
              child: Card(
                color:  const Color(0xFF14261A),
                margin: const EdgeInsets.all(Balance.overlayScreenMargin),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 440),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 8, 0),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                l10n.menuControls,
                                style: const TextStyle(
                                  color:         Colors.white,
                                  fontSize:      20,
                                  fontWeight:    FontWeight.bold,
                                  letterSpacing: 2,
                                ),
                              ),
                            ),
                            CloseButton(
                              color:     Colors.white70,
                              onPressed: game.closeControls,
                            ),
                          ],
                        ),
                      ),
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              for (final g in _gestures)
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 6),
                                  child: Row(
                                    children: [
                                      GestureDemo(
                                          step: g, size: const Size(104, 62)),
                                      const SizedBox(width: 14),
                                      Expanded(
                                        child: Text(
                                          gestureText(l10n, g, hero),
                                          style: const TextStyle(
                                            color:      Colors.white,
                                            fontSize:   16,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              const SizedBox(height: 8),
                              Text(l10n.controlsAuto, style: note),
                              const SizedBox(height: 6),
                              Text(l10n.controlsSupplies, style: note),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
