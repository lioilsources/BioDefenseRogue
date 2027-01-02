// Persistence meta-progrese. V1 = shared_preferences (pár skalárů);
// rozhraní umožní pozdější výměnu za Drift, až přijde mutační systém.

import 'package:shared_preferences/shared_preferences.dart';

import '../domain/biome.dart';
import '../domain/hero.dart';
import '../domain/meta_progress.dart';

abstract class MetaRepository {
  Future<MetaProgress> load();
  Future<void> save(MetaProgress progress);
}

class SharedPrefsMetaRepository implements MetaRepository {
  static const _kCells    = 'meta.memoryCells';
  static const _kRuns     = 'meta.totalRuns';
  static const _kWins     = 'meta.wins';
  static const _kKilledBy = 'meta.lastKilledByType';
  static const _kFontStep = 'meta.bookFontStep';
  static const _kSeenLore = 'meta.seenLore';
  static const _kLastChap = 'meta.lastChapter';
  static const _kQuizDone = 'meta.quizDone';
  // v2: návod učí i dvojitý švih a švih tam a zpět, proto ho jednou uvidí
  // i ten, kdo prošel první verzí nebo hrál před ní.
  static const _kTutorial = 'meta.tutorialDone.v2';
  static const _kHero     = 'meta.hero';
  static const _kBiome    = 'meta.biome';

  @override
  Future<MetaProgress> load() async {
    final prefs = await SharedPreferences.getInstance();
    return MetaProgress(
      memoryCells:      prefs.getInt(_kCells) ?? 0,
      totalRuns:        prefs.getInt(_kRuns) ?? 0,
      wins:             prefs.getInt(_kWins) ?? 0,
      lastKilledByType: prefs.getString(_kKilledBy),
      bookFontStep:     prefs.getInt(_kFontStep) ?? 0,
      seenLore:         {...?prefs.getStringList(_kSeenLore)},
      lastChapter:      prefs.getString(_kLastChap),
      quizDone:         {...?prefs.getStringList(_kQuizDone)},
      tutorialDone:     prefs.getBool(_kTutorial) ?? false,
      hero:             heroIdFromName(prefs.getString(_kHero)),
      biome:            biomeIdFromName(prefs.getString(_kBiome)),
    );
  }

  @override
  Future<void> save(MetaProgress progress) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_kCells, progress.memoryCells);
    await prefs.setInt(_kRuns, progress.totalRuns);
    await prefs.setInt(_kWins, progress.wins);
    await prefs.setInt(_kFontStep, progress.bookFontStep);
    await prefs.setStringList(_kSeenLore, progress.seenLore.toList()..sort());
    await prefs.setStringList(_kQuizDone, progress.quizDone.toList()..sort());
    await prefs.setBool(_kTutorial, progress.tutorialDone);
    await prefs.setString(_kHero, progress.hero.name);
    await prefs.setString(_kBiome, progress.biome.name);
    final last = progress.lastChapter;
    if (last == null) {
      await prefs.remove(_kLastChap);
    } else {
      await prefs.setString(_kLastChap, last);
    }
    final killedBy = progress.lastKilledByType;
    if (killedBy == null) {
      await prefs.remove(_kKilledBy);
    } else {
      await prefs.setString(_kKilledBy, killedBy);
    }
  }
}

/// Fallback / testy — nic neukládá na disk.
class InMemoryMetaRepository implements MetaRepository {
  MetaProgress _current = MetaProgress.empty;

  @override
  Future<MetaProgress> load() async => _current;

  @override
  Future<void> save(MetaProgress progress) async => _current = progress;
}
