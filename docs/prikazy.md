# Příkazy a screenshoty obchodů (immunorun)

Přesunuto z CLAUDE.md beze změny obsahu. Spouští se v `immunorun/`.

```bash
cd immunorun

flutter pub get
flutter run                  # debug (connected device)
flutter run -d ios
flutter run -d android
flutter run --dart-define=UNLOCK_PAID=true  # placené postavy a biomy odemčené (jen vývoj)
flutter build apk
flutter build ios
flutter analyze
flutter test
```

## Roboti, kteří hrají hru

Hrají skutečnou hru bez obrazu, společný základ je `tool/sim_bot.dart`.

```bash
flutter test test/chaos_bot_test.dart                      # chaotik, jede i v běžném `flutter test`
GAME_BOT_RUNS=2000 flutter test test/chaos_bot_test.dart   # dlouhý běh
GAME_BOT_SEED=17 flutter test test/chaos_bot_test.dart     # zopakování jednoho semínka
flutter test tool/balance_sim.dart                         # obtížnost, není v bráně
```

Chaotik hledá chyby: hraje celé runy a v nejhorší chvíli (přechod, smrt nepřítele, začátek
vlny, boss, konec runu) dává pauzu, restart a návrat do menu. Hlídá nejvýš jeden výsledek na run,
východ z každé místnosti, čistý stav po restartu a konečná čísla. Nález i pokrytí vypíše
na řádcích `GAME_BOT {json}`.

## Screenshoty do obchodů

Cs + en, iPhone 6,9", iPad 13", Android telefon a 10" tablet:

```bash
tool/store_screenshots.sh [ios-phone ios-tablet android-phone android-tablet]  # → fastlane/metadata/…
python3 tool/upload_store_screenshots.py ios|android [--dry-run]               # nahradí screenshoty v obchodě
```

Scény řídí `integration_test/store_screenshots_test.dart` přes `debug*` metody `ImmunoGame`.

## Verze Flutteru

Verze Flutteru je připnutá v `immunorun/pubspec.yaml` (`environment.flutter`); CI i release
workflow ji čtou odtud (`flutter-version-file`). Zvedá se jen tam, s novým `pubspec.lock`
a goldeny knihy přegenerovanými na macOS.
