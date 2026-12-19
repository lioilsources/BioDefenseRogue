import 'package:flutter_test/flutter_test.dart';
import 'package:immunorun/game/game_observer.dart';
import 'package:immunorun/liveops/review_prompt.dart';
import 'package:ol1n_liveops/ol1n_liveops.dart';

/// Nativní dialog se v testu nikdy nevolá; jen se počítá.
class _FakePlatform implements ReviewPlatform {
  int requests = 0;

  @override
  Future<bool> isAvailable() async => true;

  @override
  Future<void> requestReview() async => requests++;

  @override
  Future<void> openStoreListing({String? appStoreId}) async {}
}

/// Žádost o hodnocení: hra hlásí dohraný run, dialog jen po výhře
/// (pravidla, kdy se dialog ukáže, testuje balíček).
void main() {
  late List<String> sent;
  late _FakePlatform platform;

  setUp(() async {
    Ol1nLiveOps.resetForTest();
    sent     = [];
    platform = _FakePlatform();
    await initLiveOps(MemoryLiveOpsStore(),
        meter: (e, p) => sent.add('$e ${p.values.join(',')}'),
        platform: platform);
  });

  tearDown(Ol1nLiveOps.resetForTest);

  test('dohraný run (smrt i výhra) je core_action', () {
    reviewOnRunEnded(RunEnd.death);
    reviewOnRunEnded(RunEnd.won);
    expect(sent, ['core_action $kRunCompleted', 'core_action $kRunCompleted']);
  });

  test('restart a odchod do menu se nepočítají', () {
    reviewOnRunEnded(RunEnd.restart);
    reviewOnRunEnded(RunEnd.menu);
    expect(sent, isEmpty);
  });

  test('nová instalace po výhře dialog nedostane, po smrti nikdy', () async {
    for (var i = 0; i < 10; i++) {
      reviewOnRunEnded(RunEnd.death);
    }
    reviewOnRunEnded(RunEnd.won);
    await Future<void>.delayed(const Duration(seconds: 2));
    expect(platform.requests, 0);
    expect(sent.where((s) => s.startsWith('review_requested')), isEmpty);
  });
}
