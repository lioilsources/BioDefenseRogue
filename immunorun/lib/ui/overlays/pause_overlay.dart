import 'package:flutter/material.dart';

import '../../game/immuno_game.dart';
import '../../l10n/app_localizations.dart';
import 'game_button.dart';

/// Pauza — Esc nebo tlačítko v HUD.
class PauseOverlay extends StatelessWidget {
  const PauseOverlay({super.key, required this.game});

  final ImmunoGame game;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return ColoredBox(
      color: Colors.black.withValues(alpha: 0.65),
      child: FitColumn(
        child: Container(
          padding:    const EdgeInsets.symmetric(horizontal: 36, vertical: 32),
          decoration: BoxDecoration(
            color:        Colors.black87,
            borderRadius: BorderRadius.circular(16),
            border:       Border.all(color: Colors.blueGrey.shade400, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.pauseTitle,
                style: const TextStyle(
                  color:      Colors.white,
                  fontSize:   30,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 4,
                ),
              ),
              const SizedBox(height: 28),
              GameButton(
                label:     l10n.pauseResume,
                color:     Colors.green.shade700,
                onPressed: game.resumeGame,
              ),
              const SizedBox(height: 12),
              GameButton(
                label:     l10n.menuBook,
                color:     Colors.teal.shade700,
                onPressed: game.openBook,
              ),
              const SizedBox(height: 12),
              if (game.hasControlsGuide) ...[
                GameButton(
                  label:     l10n.menuControls,
                  onPressed: game.openControls,
                ),
                const SizedBox(height: 12),
              ],
              GameButton(
                label:     l10n.pauseRestart,
                color:     Colors.orange.shade800,
                onPressed: game.restartRun,
              ),
              const SizedBox(height: 12),
              GameButton(
                label:     l10n.backToMenu,
                onPressed: game.returnToMenu,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
