// Nákupy: balíček NEBO Ol1n Pass odemyká, stav přežije offline a bez obchodu
// se placený obsah vůbec neukáže. Obchod i Pass jsou falešné, síť žádná.

import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/domain/biome.dart';
import 'package:immunorun/domain/hero.dart';
import 'package:immunorun/domain/lore.dart';
import 'package:immunorun/domain/meta_progress.dart';
import 'package:immunorun/game/immuno_game.dart';
import 'package:immunorun/l10n/app_localizations.dart';
import 'package:immunorun/l10n/lore_l10n.dart';
import 'package:immunorun/shop/packs.dart';
import 'package:immunorun/shop/pass.dart';
import 'package:immunorun/shop/shop.dart';
import 'package:immunorun/shop/shop_observer.dart';
import 'package:immunorun/shop/store_backend.dart';
import 'package:immunorun/ui/overlays/main_menu_overlay.dart';
import 'package:immunorun/ui/overlays/pack_sheet.dart';
import 'package:immunorun/ui/unlocks.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:ol1n_pass/ol1n_pass.dart';
import 'package:ol1n_pass/ol1n_pass_testing.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FakeStore implements StoreBackend {
  final controller = StreamController<StoreEvent>.broadcast();
  Map<Pack, String> onSale = {for (final p in Pack.values) p: r'$0.99'};
  Set<Pack> restorable = {};
  bool broken = false;
  final calls = <String>[];

  void send(StoreStatus s, [Pack? pack]) => controller.add(StoreEvent(s,
      pack: pack, complete: () async => calls.add('complete:${pack?.name}')));

  void _check() {
    if (broken) throw StateError('offline');
  }

  @override
  Stream<StoreEvent> get events => controller.stream;

  @override
  Future<Map<Pack, String>> prices() async {
    calls.add('prices');
    _check();
    return onSale;
  }

  @override
  Future<void> buy(Pack pack) async {
    calls.add('buy:${pack.name}');
    _check();
  }

  @override
  Future<void> restore() async {
    calls.add('restore');
    _check();
    for (final p in restorable) {
      send(StoreStatus.owned, p);
    }
  }

  @override
  Future<void> sync() async => calls.add('sync');
}

class _Recorder implements ShopObserver {
  final calls = <String>[];
  bool broken = false;

  void _add(String call) {
    calls.add(call);
    if (broken) throw StateError('měření');
  }

  @override
  void lockedTapped(Pack pack) => _add('locked:${pack.name}');
  @override
  void purchaseStarted(ShopItem item) => _add('start:${item.name}');
  @override
  void purchaseEnded(ShopItem item, PurchaseEnd end) =>
      _add('end:${item.name}:${end.name}');
}

Future<(PassService, FakePassStore)> _pass() async {
  final store = FakePassStore(
      prices: const PassPrices(lifetime: r'$19.99', yearly: null));
  final pass = PassService.withDependencies(
    store:          store,
    localIdentity:  InMemoryIdentityStore('u1'),
    sharedIdentity: InMemoryIdentityStore(),
    catalogLoader:  CatalogLoader(
      remoteUrl: Uri.parse('https://example.invalid/pass.json'),
      timeout:   Duration.zero,
    ),
  );
  await pass.init(const PassConfig(
    appSlug:                 kPassSlug,
    revenueCatApiKeyIos:     'test',
    revenueCatApiKeyAndroid: 'test',
  ));
  await pumpEventQueue();
  return (pass, store);
}

ProviderContainer _container({StoreBackend? store, PassService? pass}) {
  final c = ProviderContainer(overrides: [
    storeBackendProvider.overrideWithValue(store),
    passServiceProvider.overrideWithValue(pass),
  ]);
  addTearDown(c.dispose);
  return c;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    Shop.restoreGrace = Duration.zero;
  });

  test('ID produktů jsou navždy a projdou v obou obchodech', () {
    expect(Pack.neutrofil.productId, 'com.ol1n.immunorun.pack.neutrofil');
    expect(Pack.plice.productId, 'com.ol1n.immunorun.pack.plice');
    for (final p in Pack.values) {
      expect(p.productId, matches(RegExp(r'^[a-z0-9][a-z0-9_.]*$')));
      expect(Pack.byProduct(p.productId), p);
      expect((p.hero == null) != (p.biome == null), isTrue);
    }
    expect(Pack.byProduct('com.ol1n.pass.lifetime.immunorun'), isNull);
  });

  test('každý placený hrdina a biom má balíček', () {
    for (final h in HeroId.values.skip(1)) {
      expect(Pack.byHero(h), isNotNull);
    }
    for (final b in BiomeId.values.skip(1)) {
      expect(Pack.byBiome(b), isNotNull);
    }
    expect(Pack.byHero(HeroId.macrophage), isNull);
    expect(Pack.byBiome(BiomeId.epithelium), isNull);
  });

  test('nákup odemkne jen svůj balíček, uloží se a pak se potvrdí', () async {
    final store = FakeStore();
    final c = _container(store: store);
    final shop = c.read(shopProvider.notifier);
    await shop.start();
    expect(c.read(shopProvider).offers(Pack.neutrofil), isTrue);

    await shop.buy(Pack.neutrofil);
    expect(c.read(shopProvider).phase, ShopPhase.busy);
    store.send(StoreStatus.owned, Pack.neutrofil);
    await pumpEventQueue();

    expect(c.read(shopProvider).phase, ShopPhase.idle);
    expect(c.read(heroUnlocksProvider), {HeroId.macrophage, HeroId.neutrophil});
    expect(c.read(biomeUnlocksProvider), {BiomeId.epithelium});
    expect(store.calls.last, 'complete:neutrofil');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getStringList('shop.bought'), ['neutrofil']);
  });

  test('koupené zůstane odemčené offline i bez obchodu', () async {
    SharedPreferences.setMockInitialValues({'shop.bought': ['plice', 'neznamy']});
    for (final store in [null, FakeStore()..broken = true]) {
      final c = _container(store: store);
      await c.read(shopProvider.notifier).start();
      expect(c.read(biomeUnlocksProvider), contains(BiomeId.lung));
      expect(c.read(heroUnlocksProvider), {HeroId.macrophage});
      expect(c.read(shopProvider).offers(Pack.neutrofil), isFalse);
    }
  });

  test('po startu offline se obchod zkusí znovu při návratu do menu', () async {
    final store = FakeStore()..broken = true;
    final c = _container(store: store);
    final shop = c.read(shopProvider.notifier);
    await shop.start();
    expect(c.read(shopProvider).prices, isEmpty);
    store.broken = false;
    await shop.refresh();
    expect(c.read(shopProvider).offers(Pack.plice), isTrue);
    final asked = store.calls.length;
    await shop.refresh();
    expect(store.calls, hasLength(asked), reason: 'ceny už zná');
  });

  test('čekající platba neodemkne, dokončená později ano', () async {
    final store = FakeStore();
    final c = _container(store: store);
    final shop = c.read(shopProvider.notifier);
    await shop.start();
    await shop.buy(Pack.plice);
    store.send(StoreStatus.pending, Pack.plice);
    await pumpEventQueue();
    expect(c.read(shopProvider).phase, ShopPhase.pending);
    expect(c.read(biomeUnlocksProvider), {BiomeId.epithelium});
    store.send(StoreStatus.owned, Pack.plice);
    await pumpEventQueue();
    expect(c.read(biomeUnlocksProvider), contains(BiomeId.lung));
  });

  test('zrušení a chyba bez ID produktu (Google Play) nákup ukončí', () async {
    final store = FakeStore();
    final c = _container(store: store);
    final shop = c.read(shopProvider.notifier);
    await shop.start();
    await shop.buy(Pack.plice);
    store.send(StoreStatus.canceled);
    await pumpEventQueue();
    expect(c.read(shopProvider).phase, ShopPhase.idle);

    await shop.buy(Pack.plice);
    store.send(StoreStatus.failed);
    await pumpEventQueue();
    expect(c.read(shopProvider).phase, ShopPhase.failed);
    shop.clearMessage();
    expect(c.read(shopProvider).phase, ShopPhase.idle);

    store.broken = true;
    await shop.buy(Pack.plice);
    expect(c.read(shopProvider).phase, ShopPhase.failed);
    expect(c.read(biomeUnlocksProvider), {BiomeId.epithelium});
  });

  test('obnovení vrátí nákup, nebo řekne, že není co', () async {
    final store = FakeStore();
    final c = _container(store: store);
    final shop = c.read(shopProvider.notifier);
    await shop.start();
    await shop.restore();
    expect(c.read(shopProvider).phase, ShopPhase.nothingToRestore);
    store.restorable = {Pack.neutrofil};
    await shop.restore();
    await pumpEventQueue();
    expect(c.read(shopProvider).bought, {Pack.neutrofil});
    expect(c.read(shopProvider).phase, ShopPhase.idle);
  });

  test('Ol1n Pass otevře vše, při ztrátě zůstane jen koupené', () async {
    final (pass, passStore) = await _pass();
    final store = FakeStore();
    final c = _container(store: store, pass: pass);
    final shop = c.read(shopProvider.notifier);
    await shop.start();
    expect(c.read(shopProvider).passPrice, r'$19.99');
    store.send(StoreStatus.owned, Pack.neutrofil);
    await pumpEventQueue();

    await shop.buyPass();
    expect(passStore.calls, contains('purchase:lifetime'));
    expect(c.read(shopProvider).hasPass, isTrue);
    expect(c.read(biomeUnlocksProvider), contains(BiomeId.lung));

    passStore.entitledUsers.clear();
    passStore.emit();
    expect(c.read(biomeUnlocksProvider), {BiomeId.epithelium});
    expect(c.read(heroUnlocksProvider), contains(HeroId.neutrophil));
  });

  test('zrušený nákup Passu není chyba', () async {
    final (pass, passStore) = await _pass();
    passStore.nextPurchase = const PassPurchaseResult.cancelled();
    final c = _container(store: FakeStore(), pass: pass);
    final shop = c.read(shopProvider.notifier);
    await shop.start();
    await shop.buyPass();
    expect(c.read(shopProvider).phase, ShopPhase.idle);
    passStore.nextPurchase = const PassPurchaseResult.error('x');
    await shop.buyPass();
    expect(c.read(shopProvider).phase, ShopPhase.failed);
    expect(c.read(shopProvider).hasPass, isFalse);
  });

  test('měření: každý nákup má jeden konec, obnovení a cizí zprávy nic', () async {
    final (pass, passStore) = await _pass();
    final store = FakeStore();
    final c = _container(store: store, pass: pass);
    final rec  = _Recorder();
    final shop = c.read(shopProvider.notifier)..observer = rec;
    await shop.start();

    Future<void> buy(StoreStatus s, [Pack? answer]) async {
      await shop.buy(Pack.plice);
      store.send(s, answer);
      await pumpEventQueue();
      shop.clearMessage();
    }

    await buy(StoreStatus.canceled);
    await buy(StoreStatus.failed);
    await buy(StoreStatus.pending, Pack.plice);
    store.broken = true;
    await shop.buy(Pack.plice);
    store.broken = false;
    shop.clearMessage();
    expect(rec.calls, [
      'start:plice', 'end:plice:cancel',
      'start:plice', 'end:plice:error',
      'start:plice', 'end:plice:pending',
      'start:plice', 'end:plice:error',
    ]);

    rec.calls.clear();
    store.restorable = {Pack.neutrofil};
    await shop.restore();
    await pumpEventQueue();
    expect(rec.calls, isEmpty);

    await shop.buy(Pack.plice);
    store.send(StoreStatus.owned, Pack.neutrofil); // opožděná zpráva
    await pumpEventQueue();
    expect(rec.calls, ['start:plice']);
    store
      ..send(StoreStatus.owned, Pack.plice)
      ..send(StoreStatus.owned, Pack.plice);
    await pumpEventQueue();
    expect(rec.calls, ['start:plice', 'end:plice:ok']);

    rec.calls.clear();
    passStore.nextPurchase = const PassPurchaseResult.cancelled();
    await shop.buyPass();
    passStore.nextPurchase = const PassPurchaseResult.error('x');
    await shop.buyPass();
    passStore.nextPurchase = const PassPurchaseResult.success();
    await shop.buyPass();
    expect(rec.calls, [
      'start:pass', 'end:pass:cancel',
      'start:pass', 'end:pass:error',
      'start:pass', 'end:pass:ok',
    ]);
  });

  test('rozbité měření nákup nezastaví', () async {
    final store = FakeStore();
    final c = _container(store: store);
    final shop = c.read(shopProvider.notifier)
      ..observer = (_Recorder()..broken = true);
    await shop.start();
    await shop.buy(Pack.neutrofil);
    store.send(StoreStatus.owned, Pack.neutrofil);
    await pumpEventQueue();
    expect(c.read(heroUnlocksProvider), contains(HeroId.neutrophil));
    expect(store.calls.last, 'complete:neutrofil');
  });

  test('Android: „restored“ u neproběhlé platby je pořád čekající', () {
    PurchaseDetails details(PurchaseStateWrapper state) =>
        GooglePlayPurchaseDetails.fromPurchase(PurchaseWrapper(
          orderId: 'o', packageName: 'p', purchaseTime: 0, purchaseToken: 't',
          signature: 's', products: [Pack.plice.productId],
          isAutoRenewing: false, originalJson: '', isAcknowledged: false,
          purchaseState: state,
        )).single
          ..status = PurchaseStatus.restored;
    expect(storeStatusOf(details(PurchaseStateWrapper.pending)),
        StoreStatus.pending);
    expect(storeStatusOf(details(PurchaseStateWrapper.purchased)),
        StoreStatus.owned);
  });

  Future<(ProviderContainer, ImmunoGame)> pumpMenu(
    WidgetTester tester, {
    required Size size,
    required String lang,
    StoreBackend? store,
    PassService? pass,
  }) async {
    loreLocale = lang;
    addTearDown(() => loreLocale = 'cs');
    tester.view.physicalSize     = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final c = _container(store: store, pass: pass);
    await c.read(shopProvider.notifier).start();
    final game = ImmunoGame(
      providerContainer: c,
      initialMeta: const MetaProgress(memoryCells: 9),
    );
    // Jako v appce: hra má vlastní kontejner pod Navigatorem.
    await tester.pumpWidget(MaterialApp(
      locale: Locale(lang),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: UncontrolledProviderScope(
        container: c,
        child: Scaffold(body: MainMenuOverlay(game: game)),
      ),
    ));
    await tester.pump();
    return (c, game);
  }

  testWidgets('bez obchodu a bez produktů menu nic zamčeného neukáže',
      (tester) async {
    for (final store in [null, FakeStore()..onSale = {}]) {
      await pumpMenu(tester,
          size: const Size(360, 640), lang: 'cs', store: store);
      expect(find.byType(LockBadge), findsNothing);
      expect(find.text('Neutrofil'), findsNothing);
      expect(find.text('Plíce'), findsNothing);
    }
  });

  testWidgets('v nabídce je jen to, co obchod zná', (tester) async {
    await pumpMenu(tester,
        size: const Size(360, 640),
        lang: 'cs',
        store: FakeStore()..onSale = {Pack.plice: '25 Kč'});
    expect(find.text('Neutrofil'), findsNothing);
    expect(find.text('Plíce'), findsOneWidget);
  });

  for (final lang in ['cs', 'de', 'ta', 'ar', 'hu']) {
    for (final size in const [Size(320, 568), Size(667, 375)]) {
      testWidgets('zámek → okno → nákup → vybráno ($lang, '
          '${size.width.toInt()}×${size.height.toInt()})', (tester) async {
        final (pass, _) = (await tester.runAsync(_pass))!;
        final store = FakeStore();
        final (c, game) = await pumpMenu(tester,
            size: size, lang: lang, store: store, pass: pass);
        expect(find.byType(LockBadge), findsNWidgets(2));
        expect(tester.takeException(), isNull);

        final rec = _Recorder();
        c.read(shopProvider.notifier).observer = rec;
        final name = lore.byRef(HeroId.neutrophil).name;
        await tester.tap(find.text(name));
        await tester.pumpAndSettle();
        expect(rec.calls, ['locked:neutrofil']);
        expect(tester.takeException(), isNull);
        expect(game.meta.hero, HeroId.macrophage, reason: 'zamčené nejde vybrat');

        final l10n = AppLocalizations.of(tester.element(find.byType(PackSheet)));
        final buy = find.text(l10n.shopBuy(r'$0.99'));
        expect(buy, findsOneWidget);
        expect(find.text('Ol1n Pass'), findsOneWidget);
        expect(find.text(l10n.shopBuy(r'$19.99')), findsOneWidget);
        expect(find.text(l10n.shopRestore), findsOneWidget);

        await tester.ensureVisible(buy);
        await tester.tap(buy);
        await tester.pump();
        expect(find.byType(CircularProgressIndicator), findsOneWidget);
        store.send(StoreStatus.owned, Pack.neutrofil);
        await tester.pumpAndSettle();
        expect(find.byType(PackSheet), findsNothing);
        expect(game.meta.hero, HeroId.neutrophil);
        expect(find.byType(LockBadge), findsOneWidget);
        expect(tester.takeException(), isNull);
      });
    }
  }
}
