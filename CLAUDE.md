# BioDefenseRogue (Imunio)

## Účel
Flutter/Flame roguelite `immunorun` (hráčský název **Imunio**, dřív ImmunoRun; interně zůstává `immunorun`):
imunitní buňky bojují s patogeny v procedurálních místnostech. Projekt je v podsložce `immunorun/`.

## Build a test
```
cd immunorun
flutter pub get
flutter analyze && flutter test      # gate před pushem
flutter run --dart-define=UNLOCK_PAID=true   # placené postavy a biomy odemčené (jen vývoj)
```
Další příkazy, screenshoty obchodů a pin verze Flutteru: `docs/prikazy.md`.
Flutter je připnutý v `immunorun/pubspec.yaml`; zvedá se jen tam, s novým `pubspec.lock` a goldeny knihy z macOS.

## Mapa (`immunorun/lib/`)
- `config/balance.dart` — všechna laditelná čísla
- `domain/` — čistý Dart bez Flame (lore, hrdinové, biomy, upgrady, meta)
- `book/` — kniha Lexikon zdraví (model, parser, validace); texty `assets/book/cs/`
- `game/` — Flame: `immuno_game.dart`, `components/`, `rooms/`, `systems/`, `world/`
- `shop/` nákupy a Ol1n Pass (zámky `ui/unlocks.dart`), `telemetry/` anonymní statistiky
- `ui/` — Flutter overlaye a HUD (Riverpod v3 `Notifier`), `l10n/` ARB a tabulky pojmů
- `docs/` — GitHub Pages (privacy, support), `hra-kniha.md`, `telemetry.md`; `Prompts/` plány; `art/` generování obrázků

## Invarianty
- Žádná laditelná čísla mimo `config/balance.dart`; `domain/` nesmí importovat Flame.
- Každý nový pojem jde nejdřív přes registr `domain/lore.dart` (jediný zdroj názvů a vět pro hru i knihu).
- Nové tvrzení o těle má `src` nebo `TODO-FACT` s klíčem ze `Prompts/05-kniha/sources.md`; `TODO-FACT` neodstraňuj z hlavy.
- Změna kapitoly knihy = řádek v `immunorun/assets/book/CHANGELOG.md`; nový obrázek nebo zvuk = řádek v `immunorun/assets/CREDITS.md`.
- Hra z `game_observer.dart` nic nečte (jen háčky pro měření).
- Imunio nejde do Apple Kids ani Google Play Families.

## Odchylky
- Odchylka od lang.md: komentáře česky. UI texty česky (zdroj `lib/l10n/app_cs.arb`), kód a identifikátory anglicky.

## Kam dál
- `docs/architektura.md` — celá struktura `lib/` a konvence kódu
- `docs/hra-kniha.md` — synchronizace hra ↔ kniha, placeholdery `{{balance.…}}`, redakční standard
- `docs/telemetry.md`, `docs/prikazy.md`; `Prompts/07-PLAN-dalsi-kroky.md` — stav a pořadí práce
