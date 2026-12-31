import 'dart:async';
import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

import 'packs.dart';

enum StoreStatus { owned, pending, failed, canceled }

/// Zpráva obchodu. [pack] je null, když obchod neřekl, čeho se týká: Google
/// Play u zrušeného a nepovedeného nákupu ID produktu neposílá.
class StoreEvent {
  const StoreEvent(this.status, {this.pack, this.complete});

  final StoreStatus status;
  final Pack?       pack;

  /// Potvrdí obchodu převzetí; volá se až po uložení nákupu.
  final Future<void> Function()? complete;
}

/// Obchod za nákupy; v testech falešný.
abstract class StoreBackend {
  Stream<StoreEvent> get events;

  /// Ceny produktů, které obchod zná. Prázdné = nic se nenabízí.
  Future<Map<Pack, String>> prices();

  /// Otevře nákup; výsledek přijde v [events].
  Future<void> buy(Pack pack);
  Future<void> restore();

  /// Tiché dorovnání nákupů bez přihlašovacího okna.
  Future<void> sync();
}

/// Android vrací z restorePurchases všechno jako „restored“, i platbu, která
/// ještě neproběhla. Rozhoduje proto stav samotného nákupu.
@visibleForTesting
StoreStatus storeStatusOf(PurchaseDetails d) {
  if (d is GooglePlayPurchaseDetails &&
      d.billingClientPurchase.purchaseState == PurchaseStateWrapper.pending) {
    return StoreStatus.pending;
  }
  return switch (d.status) {
    PurchaseStatus.purchased ||
    PurchaseStatus.restored => StoreStatus.owned,
    PurchaseStatus.pending  => StoreStatus.pending,
    PurchaseStatus.canceled => StoreStatus.canceled,
    PurchaseStatus.error    => StoreStatus.failed,
  };
}

/// App Store a Google Play.
class MobileStoreBackend implements StoreBackend {
  static bool get supported =>
      !kIsWeb && (Platform.isIOS || Platform.isAndroid);

  InAppPurchase get _iap => InAppPurchase.instance;
  final Map<Pack, ProductDetails> _products = {};

  @override
  Stream<StoreEvent> get events => _iap.purchaseStream.expand((list) sync* {
        for (final d in list) {
          final pack   = Pack.byProduct(d.productID);
          final status = storeStatusOf(d);
          // Cizí transakce (Ol1n Pass) dokončuje RevenueCat, ne hra.
          if (pack == null &&
              (d.productID.isNotEmpty || status == StoreStatus.owned)) {
            continue;
          }
          yield StoreEvent(
            status,
            pack: pack,
            complete: status == StoreStatus.owned && d.pendingCompletePurchase
                ? () => _iap.completePurchase(d)
                : null,
          );
        }
      });

  @override
  Future<Map<Pack, String>> prices() async {
    if (!await _iap.isAvailable()) return const {};
    final r = await _iap
        .queryProductDetails({for (final p in Pack.values) p.productId});
    for (final d in r.productDetails) {
      final pack = Pack.byProduct(d.id);
      if (pack != null) _products[pack] = d;
    }
    return {for (final e in _products.entries) e.key: e.value.price};
  }

  @override
  Future<void> buy(Pack pack) async {
    final product = _products[pack];
    if (product == null) throw StateError('${pack.productId} není v obchodě');
    final opened = await _iap.buyNonConsumable(
        purchaseParam: PurchaseParam(productDetails: product));
    if (!opened) throw StateError('obchod nákup neotevřel');
  }

  @override
  Future<void> restore() => _iap.restorePurchases();

  /// Na iOS by obnovení chtělo heslo; transakce tam chodí samy.
  @override
  Future<void> sync() async {
    if (Platform.isAndroid) await _iap.restorePurchases();
  }
}
