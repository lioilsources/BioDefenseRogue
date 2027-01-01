import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ol1n_pass/ol1n_pass.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ui/unlocks.dart';
import 'packs.dart';
import 'pass.dart';
import 'shop_observer.dart';
import 'store_backend.dart';

/// Co se s nákupem děje. [pending] = platba čeká na schválení (rodič, banka).
enum ShopPhase { idle, busy, pending, failed, nothingToRestore }

@immutable
class ShopState {
  const ShopState({
    this.bought    = const {},
    this.prices    = const {},
    this.hasPass   = false,
    this.passPrice,
    this.passApps  = const [],
    this.phase     = ShopPhase.idle,
  });

  /// Balíčky koupené v téhle hře (uložené i pro hraní offline).
  final Set<Pack>         bought;
  final Map<Pack, String> prices;   // cena přímo z obchodu
  final bool              hasPass;
  final String?           passPrice; // null = Pass se tady nenabízí
  final List<String>      passApps;  // další appky, které Pass otevře
  final ShopPhase         phase;

  bool owns(Pack p) => bought.contains(p) || hasPass;

  /// Zamčené a k mání: jen tohle se v menu ukáže se zámkem.
  bool offers(Pack p) => !owns(p) && prices.containsKey(p);

  ShopState copyWith({
    Set<Pack>?         bought,
    Map<Pack, String>? prices,
    ShopPhase?         phase,
  }) =>
      ShopState(
        bought:    bought ?? this.bought,
        prices:    prices ?? this.prices,
        hasPass:   hasPass,
        passPrice: passPrice,
        passApps:  passApps,
        phase:     phase ?? this.phase,
      );

  ShopState withPass(PassService pass) => ShopState(
        bought:    bought,
        prices:    prices,
        hasPass:   pass.hasPass.value,
        passPrice: pass.state.value.supported
            ? pass.state.value.lifetimePrice
            : null,
        passApps: [
          for (final a in pass.catalog?.appsWithPass ?? const <PassApp>[])
            if (a.slug != kPassSlug) a.name,
        ],
        phase:     phase,
      );
}

final storeBackendProvider = Provider<StoreBackend?>(
    (_) => MobileStoreBackend.supported ? MobileStoreBackend() : null);

final passServiceProvider = Provider<PassService?>((_) => startPass());

final shopProvider = NotifierProvider<Shop, ShopState>(Shop.new);

/// Nákupy balíčků a Ol1n Pass. Odemčeno = vlastní nákup NEBO Pass; výsledek
/// posílá do heroUnlocksProvider a biomeUnlocksProvider. Hra na obchod nikdy
/// nečeká a bez něj se chová, jako by placený obsah nebyl.
class Shop extends Notifier<ShopState> {
  static const _kBought = 'shop.bought';

  /// iOS doručí obnovené nákupy až chvíli po konci obnovení.
  @visibleForTesting
  static Duration restoreGrace = const Duration(seconds: 1);

  StreamSubscription<StoreEvent>? _sub;
  StoreBackend? _store;
  PassService?  _pass;
  bool _started = false;
  bool _asking  = false;

  /// Háčky pro měření. Obchod z nich nic nečte.
  ShopObserver? observer;
  ShopItem?     _buying; // rozdělaný nákup, jehož výsledek se má nahlásit

  /// Chyba v měření nesmí shodit nákup.
  void _report(void Function(ShopObserver o) hook) {
    final o = observer;
    if (o == null) return;
    try {
      hook(o);
    } catch (e) {
      debugPrint('Shop: měření: $e');
    }
  }

  void _begin(ShopItem item) {
    _buying = item;
    _report((o) => o.purchaseStarted(item));
  }

  /// Nahlásí výsledek rozdělaného nákupu, jednou.
  void _ended(PurchaseEnd end) {
    final item = _buying;
    if (item == null) return;
    _buying = null;
    _report((o) => o.purchaseEnded(item, end));
  }

  /// Týká se zpráva obchodu rozdělaného nákupu? Zrušení a chyba na Google
  /// Play ID produktu nemají. Ol1n Pass má výsledek z [buyPass].
  bool _isBuying(Pack? pack) {
    final item = _buying;
    return item != null &&
        item != ShopItem.pass &&
        (pack == null || ShopItem.of(pack) == item);
  }

  /// Klepnutí na zamčený obsah v menu.
  void lockedTapped(Pack pack) => _report((o) => o.lockedTapped(pack));

  @override
  ShopState build() {
    ref.onDispose(() {
      _sub?.cancel();
      _pass?.state.removeListener(_onPass);
    });
    return const ShopState();
  }

  /// Jednou po startu appky: uložené nákupy, pak Pass a obchod.
  Future<void> start() async {
    if (_started) return;
    _started = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getStringList(_kBought) ?? const [];
      if (!ref.mounted) return;
      _set(state.copyWith(bought: {
        ...state.bought,
        for (final p in Pack.values)
          if (saved.contains(p.name)) p,
      }));
    } catch (e) {
      debugPrint('Shop: uložené nákupy nejdou načíst: $e');
    }
    if (!ref.mounted) return;

    _pass = ref.read(passServiceProvider);
    _pass?.state.addListener(_onPass);
    if (_pass != null) _onPass();

    _store = ref.read(storeBackendProvider);
    _sub = _store?.events.listen(_onEvent, onError: (Object e) {
      debugPrint('Shop: $e');
      if (_isBuying(null)) _ended(PurchaseEnd.error);
      _failed();
    });
    await refresh();
  }

  /// Zeptá se obchodu na ceny, dokud je nezná (start, návrat do menu).
  Future<void> refresh() async {
    final store = _store;
    if (store == null || _asking || state.prices.isNotEmpty) return;
    _asking = true;
    try {
      final prices = await store.prices();
      if (!ref.mounted || prices.isEmpty) return;
      _set(state.copyWith(prices: prices));
      await store.sync();
    } catch (e) {
      debugPrint('Shop: obchod neodpovídá: $e');
    } finally {
      _asking = false;
    }
  }

  Future<void> buy(Pack pack) async {
    final store = _store;
    if (store == null || state.phase == ShopPhase.busy || state.owns(pack)) {
      return;
    }
    _phase(ShopPhase.busy);
    _begin(ShopItem.of(pack));
    try {
      await store.buy(pack);
    } catch (e) {
      debugPrint('Shop: $e');
      _ended(PurchaseEnd.error);
      _failed();
    }
  }

  Future<void> buyPass() async {
    final pass = _pass;
    if (pass == null || state.phase == ShopPhase.busy || state.hasPass) return;
    _phase(ShopPhase.busy);
    _begin(ShopItem.pass);
    try {
      final r = await pass.buyLifetime();
      _ended(switch (r.status) {
        PassPurchaseStatus.success   => PurchaseEnd.ok,
        PassPurchaseStatus.cancelled => PurchaseEnd.cancel,
        PassPurchaseStatus.error     => PurchaseEnd.error,
      });
      if (!ref.mounted) return;
      _phase(r.isError ? ShopPhase.failed : ShopPhase.idle);
    } catch (e) {
      debugPrint('Shop: $e');
      _ended(PurchaseEnd.error);
      if (ref.mounted) _phase(ShopPhase.failed);
    }
  }

  /// Jedno tlačítko pro balíčky i Pass.
  Future<void> restore() async {
    if (state.phase == ShopPhase.busy) return;
    _phase(ShopPhase.busy);
    var failed = false;
    Future<void> attempt(Future<Object?>? f) async {
      try {
        await f;
      } catch (e) {
        debugPrint('Shop: obnovení: $e');
        failed = true;
      }
    }

    await attempt(_store?.restore());
    await attempt(_pass?.restore());
    await Future<void>.delayed(restoreGrace);
    if (!ref.mounted || state.phase != ShopPhase.busy) return;
    final any = state.hasPass || state.bought.isNotEmpty;
    _phase(any
        ? ShopPhase.idle
        : failed
            ? ShopPhase.failed
            : ShopPhase.nothingToRestore);
  }

  /// Panel se otevřel: stará hláška pryč, rozdělaný nákup zůstává.
  void clearMessage() {
    if (state.phase == ShopPhase.failed ||
        state.phase == ShopPhase.nothingToRestore) {
      _phase(ShopPhase.idle);
    }
  }

  Future<void> _onEvent(StoreEvent e) async {
    switch (e.status) {
      case StoreStatus.owned:
        final pack = e.pack;
        if (pack == null) return;
        _set(state.copyWith(
            bought: {...state.bought, pack}, phase: ShopPhase.idle));
        if (_isBuying(pack)) _ended(PurchaseEnd.ok);
        // Teprve uložený nákup se obchodu potvrdí; jinak ho pošle znovu.
        try {
          await _save();
          await e.complete?.call();
        } catch (err) {
          debugPrint('Shop: nákup nepotvrzen: $err');
        }
      case StoreStatus.pending:
        _phase(ShopPhase.pending);
        if (_isBuying(e.pack)) _ended(PurchaseEnd.pending);
      case StoreStatus.canceled:
        if (state.phase == ShopPhase.busy) _phase(ShopPhase.idle);
        if (_isBuying(e.pack)) _ended(PurchaseEnd.cancel);
      case StoreStatus.failed:
        if (_isBuying(e.pack)) _ended(PurchaseEnd.error);
        _failed();
    }
  }

  void _failed() {
    if (!ref.mounted || state.phase != ShopPhase.busy) return;
    _phase(ShopPhase.failed);
    // „Už vlastníš“ hlásí Google Play jako chybu: dorovnat nákupy.
    unawaited(_store?.sync().catchError((Object _) {}));
  }

  Future<void> _save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(
        _kBought, [for (final p in state.bought) p.name]..sort());
  }

  void _onPass() => _set(state.withPass(_pass!));

  void _phase(ShopPhase p) => _set(state.copyWith(phase: p));

  void _set(ShopState next) {
    state = next;
    ref.read(heroUnlocksProvider.notifier).set({
      for (final p in Pack.values)
        if (next.owns(p)) ?p.hero,
    });
    ref.read(biomeUnlocksProvider.notifier).set({
      for (final p in Pack.values)
        if (next.owns(p)) ?p.biome,
    });
  }
}
