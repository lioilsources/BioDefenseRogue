// HUD a menu na úzkém i nízkém telefonu: nic se nepřekrývá ani nepřetéká.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/domain/biome.dart';
import 'package:immunorun/domain/hero.dart';
import 'package:immunorun/domain/meta_progress.dart';
import 'package:immunorun/domain/lore.dart';
import 'package:immunorun/game/immuno_game.dart';
import 'package:immunorun/game/systems/tutorial_controller.dart';
import 'package:immunorun/game/systems/wave_controller.dart';
import 'package:immunorun/l10n/app_localizations.dart';
import 'package:immunorun/l10n/lore_l10n.dart';
import 'package:immunorun/ui/unlocks.dart';
import 'package:immunorun/ui/hud/hud_overlay.dart';
import 'package:immunorun/ui/hud/thermometer.dart';
import 'package:immunorun/ui/overlays/main_menu_overlay.dart';
import 'package:immunorun/ui/overlays/pause_overlay.dart';
import 'package:immunorun/ui/overlays/run_end_overlays.dart';

Future<ProviderContainer> _pump(
    WidgetTester tester, Size size, Widget child, String lang) async {
  tester.view.physicalSize     = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final container = ProviderContainer();
  addTearDown(container.dispose);
  await tester.pumpWidget(UncontrolledProviderScope(
    container: container,
    child: MaterialApp(
      locale: Locale(lang),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  ));
  await tester.pump();
  return container;
}

void main() {
  for (final lang in ['cs', 'de', 'ar']) {
    testWidgets('HUD 360×640 ($lang): pauza, teplota a vlna se nepřekrývají',
        (tester) async {
      final c = await _pump(
          tester, const Size(360, 640), HudOverlay(onPause: () {}), lang);
      c.read(waveProvider.notifier).set(const WaveSnapshot(
          wave: 1, phase: WavePhase.cleared, timeRemaining: 0));
      c.read(tutorialProvider.notifier).set(TutorialStep.gate);
      await tester.pump();
      expect(tester.takeException(), isNull);

      final pause  = tester.getRect(find.byType(IconButton));
      final thermo = tester.getRect(find.byType(Thermometer));
      expect(pause.overlaps(thermo), isFalse);
      final l10n = AppLocalizations.of(tester.element(find.byType(HudOverlay)));
      final wave = tester.getRect(find.text(l10n.hudWaveCleared(1)));
      expect(wave.overlaps(pause), isFalse);
      expect(wave.overlaps(tester.getRect(find.text('HP'))), isFalse);
      expect(find.text(l10n.tutorialGate), findsOneWidget);
      expect(find.textContaining('[E]'), findsNothing);
    });
  }

  testWidgets('HUD ukazuje, kolikátá vlna z kolika běží', (tester) async {
    final c = await _pump(tester, const Size(360, 640), const HudOverlay(), 'cs');
    c.read(waveProvider.notifier).set(const WaveSnapshot(
        wave: 1, waves: 2, phase: WavePhase.active, timeRemaining: 0));
    await tester.pump();
    expect(find.text('VLNA 1/2'), findsOneWidget);
    c.read(waveProvider.notifier).set(const WaveSnapshot(
        wave: 1, phase: WavePhase.active, timeRemaining: 0));
    await tester.pump();
    expect(find.text('VLNA 1'), findsOneWidget);
  });

  for (final lang in ['cs', 'de', 'ta']) {
    for (final size in const [Size(360, 640), Size(667, 375)]) {
      testWidgets('volba postavy ($lang, ${size.width.toInt()}×${size.height.toInt()}): '
          'zamčená se neukáže, odemčená se vejde', (tester) async {
        loreLocale = lang;
        addTearDown(() => loreLocale = 'cs');
        final game = ImmunoGame(
          providerContainer: ProviderContainer(),
          initialMeta: const MetaProgress(memoryCells: 9),
        );
        final c = await _pump(tester, size, MainMenuOverlay(game: game), lang);
        final names = [
          for (final id in HeroId.values) lore.byRef(id).name,
        ];
        for (final n in names) {
          expect(find.text(n), findsNothing);
        }

        c.read(heroUnlocksProvider.notifier).set({HeroId.neutrophil});
        await tester.pump();
        expect(tester.takeException(), isNull);
        for (final n in names) {
          final r = tester.getRect(find.text(n));
          expect((Offset.zero & size).contains(r.topLeft), isTrue);
          expect((Offset.zero & size).contains(r.bottomRight), isTrue);
        }
        await tester.tap(find.text(names.last));
        expect(game.meta.hero, HeroId.neutrophil);
      });
    }
  }

  for (final lang in ['cs', 'de', 'ta', 'ar', 'fi']) {
    for (final size in const [Size(320, 568), Size(360, 640), Size(667, 375)]) {
      testWidgets('postava i biom ($lang, ${size.width.toInt()}×${size.height.toInt()}): '
          'menu se vejde a volba platí', (tester) async {
        loreLocale = lang;
        addTearDown(() => loreLocale = 'cs');
        final game = ImmunoGame(
          providerContainer: ProviderContainer(),
          initialMeta: const MetaProgress(memoryCells: 9),
        );
        final c = await _pump(tester, size, MainMenuOverlay(game: game), lang);
        final lung = lore.byRef(BiomeId.lung).name;
        expect(find.text(lung), findsNothing);

        c.read(heroUnlocksProvider.notifier).set({HeroId.neutrophil});
        c.read(biomeUnlocksProvider.notifier).set({BiomeId.lung});
        await tester.pump();
        expect(tester.takeException(), isNull);
        final parts = [
          for (final id in HeroId.values) find.text(lore.byRef(id).name),
          for (final id in BiomeId.values) find.text(lore.byRef(id).name),
          for (final e in find.byType(FilledButton).evaluate())
            find.byWidget(e.widget),
        ];
        for (final p in parts) {
          final r = tester.getRect(p);
          final screen = (Offset.zero & size).inflate(0.5); // zaokrouhlení
          expect(screen.contains(r.topLeft), isTrue, reason: '$r');
          expect(screen.contains(r.bottomRight), isTrue, reason: '$r');
        }
        // Zmenšené menu se pořád dá trefit prstem.
        expect(tester.getRect(parts.last).height, greaterThan(32));
        await tester.tap(find.text(lung));
        expect(game.meta.biome, BiomeId.lung);
      });
    }
  }

  final screens = <String, Widget Function(ImmunoGame)>{
    'menu':  (g) => MainMenuOverlay(game: g),
    'pauza': (g) => PauseOverlay(game: g),
    'konec': (g) => GameOverOverlay(game: g),
    'výhra': (g) => RunWonOverlay(game: g),
  };
  for (final MapEntry(key: name, value: build) in screens.entries) {
    for (final size in const [Size(360, 640), Size(667, 375)]) {
      testWidgets('$name se vejde na ${size.width.toInt()}×${size.height.toInt()}',
          (tester) async {
        final game = ImmunoGame(
          providerContainer: ProviderContainer(),
          initialMeta: const MetaProgress(memoryCells: 9, lastKilledByType: 'tank'),
        );
        await _pump(tester, size, build(game), 'cs');
        expect(tester.takeException(), isNull);
        for (final e in find.byType(FilledButton).evaluate()) {
          final r = tester.getRect(find.byWidget(e.widget));
          final screen = (Offset.zero & size).inflate(0.5); // zaokrouhlení
          expect(screen.contains(r.topLeft), isTrue, reason: '$r');
          expect(screen.contains(r.bottomRight), isTrue, reason: '$r');
        }
      });
    }
  }
}
