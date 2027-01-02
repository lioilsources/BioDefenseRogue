import 'package:cute_kid_fonts/cute_kid_fonts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:ol1n_telemetry/ol1n_telemetry.dart';

import '../../domain/lore.dart';
import '../../game/immuno_game.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/lore_l10n.dart';
import '../../liveops/review_prompt.dart';
import '../meta_providers.dart';
import 'game_button.dart';
import 'screen_background.dart';

/// Hlavní menu — overlay, ne route (viz UX doc §12).
class MainMenuOverlay extends StatefulWidget {
  const MainMenuOverlay({super.key, required this.game});

  final ImmunoGame game;

  @override
  State<MainMenuOverlay> createState() => _MainMenuOverlayState();
}

class _MainMenuOverlayState extends State<MainMenuOverlay> {
  @override
  Widget build(BuildContext context) {
    final game = widget.game;
    final l10n = AppLocalizations.of(context);
    return ScreenBackground(
      asset: ScreenImages.menu,
      child: FitColumn(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Stejné písmo jako kniha.
            const BubbleText('IMUNIO', palette: KidPalette.mint, size: 64),
            const SizedBox(height: 8),
            Text(
              l10n.menuSubtitle,
              style: const TextStyle(color: Colors.white70, fontSize: 15),
            ),
            const SizedBox(height: 16),
            Consumer(
              builder: (context, ref, _) {
                final meta = ref.watch(metaProvider);
                if (meta.memoryCells == 0) return const SizedBox.shrink();
                return Text(
                  l10n.menuMemoryCells(lore.byId('meta.memoryCells').name,
                      meta.memoryCells, meta.bonusStartHp),
                  style: const TextStyle(
                    color:    Color(0xFF5DADE2),
                    fontSize: 14,
                    letterSpacing: 1,
                  ),
                );
              },
            ),
            const SizedBox(height: 24),
            GameButton(
              fontSize:  20,
              label:     l10n.menuStartRun,
              color:     Colors.green.shade700,
              onPressed: game.startRun,
            ),
            const SizedBox(height: 14),
            // Kniha a ovládání vedle sebe: další řádek by menu na malém telefonu
            // zmenšil tak, že se špatně trefuje.
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                GameButton(
                  width:     game.hasControlsGuide ? 125 : 260,
                  label:     l10n.menuBook,
                  color:     Colors.teal.shade700,
                  onPressed: game.openBook,
                ),
                if (game.hasControlsGuide) ...[
                  const SizedBox(width: 10),
                  GameButton(
                    width:     125,
                    label:     l10n.menuControls,
                    color:     Colors.teal.shade700,
                    onPressed: game.openControls,
                  ),
                ],
              ],
            ),
            const SizedBox(height: 14),
            GameButton(
              label: game.audio.enabled ? l10n.menuSoundOn : l10n.menuSoundOff,
              onPressed: () {
                final on = !game.audio.enabled;
                if (!on) Telemetry.feature('sound_off');
                setState(() => game.audio.enabled = on);
              },
            ),
            // Anonymní statistiky: jen v buildu, který je umí posílat.
            // Vypnutí hned smaže frontu.
            if (Telemetry.isConfigured) ...[
              const SizedBox(height: 14),
              GameButton(
                label: Telemetry.isEnabled ? l10n.menuStatsOn : l10n.menuStatsOff,
                onPressed: () async {
                  await Telemetry.setEnabled(!Telemetry.isEnabled);
                  if (mounted) setState(() {});
                },
              ),
            ],
            // Hodnocení: vždy jen stránka hry v obchodě, nikdy nativní dialog.
            if (canRateGame) ...[
              const SizedBox(height: 14),
              GameButton(
                label:     l10n.menuRate,
                onPressed: Ol1nLiveOps.review.openStorePage,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
