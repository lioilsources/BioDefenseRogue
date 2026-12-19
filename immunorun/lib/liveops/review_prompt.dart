// Žádost o hodnocení v obchodě přes ol1n_liveops (nativní dialog iOS/Android).
// Hra jen hlásí úspěch; kdy se dialog ukáže, rozhoduje balíček (limity,
// pauzy po aktualizaci, nejvýš 3× za rok). Vlastní hvězdičkový dialog,
// předotázka ani odměna za hodnocení nejsou povolené.

import 'package:flutter/foundation.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';
import 'package:ol1n_telemetry/ol1n_telemetry.dart';

import '../game/game_observer.dart';
import '../telemetry/telemetry.dart';

/// Číselné id v App Storu (`apple_id` v `apps.yaml` ve StoreMetrics). Dokud
/// není známé, tlačítko „Ohodnotit“ se na iOS neukáže; nativní dialog
/// po výhře funguje i bez něj.
const String? kAppStoreId = null;

/// Hlavní akce hry (`core_action`): dohraný run, výhrou i smrtí.
const kRunCompleted = 'run_completed';

/// Šťastná chvíle: poražený boss. Po prohře se o hodnocení nežádá.
const kRunWon = 'run_won';

/// Při startu appky. `kids: false` odpovídá `apps.yaml` (ImmunoRun není
/// v dětské kategorii, 07-PLAN R7).
/// [meter] a [platform] mění jen testy.
Future<void> initLiveOps(
  LiveOpsStore store, {
  LiveOpsMeter meter = Telemetry.track,
  ReviewPlatform? platform,
}) =>
    Ol1nLiveOps.init(
      LiveOpsConfig(
        app:        kTelemetryApp,
        appVersion: kAppVersion,
        appStoreId: kAppStoreId,
        store:      store,
        meter:      meter,
      ),
      platform:         platform,
      observeLifecycle: platform == null,
    );

/// Konec runu z [GameObserver.runEnded]: dohraný run se počítá, dialog
/// se zkusí jen po výhře (balíček počká 1,5 s na animaci obrazovky výhry).
void reviewOnRunEnded(RunEnd end) {
  if (end != RunEnd.death && end != RunEnd.won) return;
  Ol1nLiveOps.coreAction(kRunCompleted);
  if (end == RunEnd.won) Ol1nLiveOps.review.happyMoment(kRunWon);
}

/// Jde otevřít stránku hry v obchodě? Android podle balíčku, iOS jen s id.
bool get canRateGame => switch (defaultTargetPlatform) {
      TargetPlatform.android => true,
      TargetPlatform.iOS     => kAppStoreId != null,
      _                      => false,
    };
