// Háčky obchodu pro vrstvu appky (anonymní statistiky, docs/telemetry.md).
// Obchod sem jen hlásí, nic z nich nečte: měření neřídí ani nezdrží nákup.

import 'packs.dart';

/// Co jde koupit: balíčky a Ol1n Pass.
enum ShopItem {
  neutrofil,
  plice,
  pass;

  static ShopItem of(Pack pack) => switch (pack) {
        Pack.neutrofil => neutrofil,
        Pack.plice     => plice,
      };
}

/// Jak pokus o nákup dopadl. Bez ceny, čísla transakce a účtenky.
enum PurchaseEnd {
  ok,
  cancel,

  /// Platba čeká na schválení; její pozdější dokončení se už nehlásí.
  pending,
  error,
}

abstract interface class ShopObserver {
  /// Klepnutí na zamčenou postavu nebo prostředí v menu.
  void lockedTapped(Pack pack);

  /// Hráč klepl na koupit. Obnovení nákupů se nehlásí.
  void purchaseStarted(ShopItem item);
  void purchaseEnded(ShopItem item, PurchaseEnd end);
}
