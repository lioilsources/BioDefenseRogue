// Přehled ovládání: vejde se na malý telefon a mluví podle postavy.

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/data/meta_repository.dart';
import 'package:immunorun/domain/hero.dart';
import 'package:immunorun/domain/meta_progress.dart';
import 'package:immunorun/game/immuno_game.dart';
import 'package:immunorun/game/systems/tutorial_controller.dart';
import 'package:immunorun/l10n/app_localizations.dart';
import 'package:immunorun/ui/hud/tutorial_hint.dart';
import 'package:immunorun/ui/overlays/controls_overlay.dart';
import 'package:immunorun/ui/overlays/main_menu_overlay.dart';
import 'package:immunorun/ui/overlays/pause_overlay.dart';
import 'package:immunorun/ui/unlocks.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<AppLocalizations> _pump(
    WidgetTester tester, Size size, String lang, Widget child) async {
  tester.view.physicalSize     = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ProviderScope(
    child: MaterialApp(
      locale: Locale(lang),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  ));
  await tester.pump();
  return lookupAppLocalizations(Locale(lang));
}

void main() {
  for (final lang in ['cs', 'de', 'ta', 'ar']) {
    for (final size in const [Size(320, 568), Size(667, 375), Size(1024, 768)]) {
      testWidgets('přehled ovládání ($lang, ${size.width.toInt()}×${size.height.toInt()})',
          (tester) async {
        final l10n = await _pump(tester, size, lang,
            ControlsOverlay(game: ImmunoGame(providerContainer: ProviderContainer())));
        await tester.pump(const Duration(milliseconds: 700));
        expect(tester.takeException(), isNull);
        expect(find.byType(GestureDemo), findsNWidgets(5));
        expect(tester.getRect(find.byType(CloseButton)).top,
            greaterThanOrEqualTo(0));
        await tester.ensureVisible(find.text(l10n.controlsSupplies));
        await tester.pump();
        expect(tester.getRect(find.text(l10n.controlsSupplies)).bottom,
            lessThanOrEqualTo(size.height));
      });
    }
  }

  testWidgets('neutrofil má vlastní kruh a švih tam a zpět', (tester) async {
    final c = ProviderContainer();
    addTearDown(c.dispose);
    c.read(heroUnlocksProvider.notifier).set({HeroId.neutrophil});
    final l10n = await _pump(tester, const Size(390, 844), 'cs', ControlsOverlay(
      game: ImmunoGame(
        providerContainer: c,
        initialMeta: const MetaProgress(hero: HeroId.neutrophil),
      ),
    ));
    expect(find.text(l10n.tutorialNet), findsOneWidget);
    expect(find.text(l10n.tutorialBurst), findsOneWidget);
    expect(find.text(l10n.tutorialNova), findsNothing);
  });

  for (final size in const [Size(320, 568), Size(667, 375)]) {
    testWidgets('menu a pauza mají tlačítko (${size.width.toInt()}×${size.height.toInt()})',
        (tester) async {
      final game = ImmunoGame(providerContainer: ProviderContainer())
        ..overlays.addEntry('controls', (_, _) => const SizedBox());
      for (final screen in [MainMenuOverlay(game: game), PauseOverlay(game: game)]) {
        final l10n = await _pump(tester, size, 'cs', screen);
        expect(tester.takeException(), isNull);
        await tester.tap(find.text(l10n.menuControls));
        expect(game.overlays.isActive('controls'), isTrue);
        game.closeControls();
        expect(game.overlays.isActive('controls'), isFalse);
      }
    });
  }

  testWidgets('každý krok návodu má větu pro obě postavy', (tester) async {
    final l10n = lookupAppLocalizations(const Locale('cs'));
    for (final id in HeroId.values) {
      for (final s in TutorialStep.values) {
        expect(gestureText(l10n, s, heroDef(id)).isEmpty, s == TutorialStep.done);
      }
    }
  });

  test('starý příznak návodu neplatí, nový se uloží', () async {
    SharedPreferences.setMockInitialValues(
        {'meta.tutorialDone': true, 'meta.totalRuns': 5});
    final repo = SharedPrefsMetaRepository();
    final meta = await repo.load();
    expect(meta.tutorialDone, isFalse);
    await repo.save(meta.copyWith(tutorialDone: true));
    expect((await repo.load()).tutorialDone, isTrue);
  });
}
