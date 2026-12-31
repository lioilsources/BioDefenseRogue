# Architektura Imunia (immunorun)

Přesunuto z CLAUDE.md beze změny obsahu. Flutter projekt je v `immunorun/`.

## Struktura `immunorun/lib/`

```
immunorun/lib/
├── main.dart                # boot: async meta load → GameWidget + overlay mapa
├── config/
│   └── balance.dart         # VŠECHNA laditelná čísla — žádné magic numbers jinde
├── domain/                  # čistý Dart, bez Flame importů, unit-testované
│   ├── lore.dart            # registr pojmů: jediný zdroj názvů a vět pro hru i knihu
│   ├── lore_text.dart       # render placeholderů {{balance.X|fmt}} a {{lore.id}}
│   ├── damage.dart          # DamageType, DamageResult
│   ├── enemy_archetype.dart # datové archetypy (swarmer, tank, boss)
│   ├── hero.dart            # postavy jako data (makrofág, neutrofil); zámek v ui/unlocks.dart
│   ├── biome.dart           # prostředí jako data (kůže, plíce): vlny, boss, barvy
│   ├── meta_progress.dart   # paměťové buňky, vakcinace (meta-progrese)
│   ├── room_type.dart       # RoomType enum + RoomNode
│   ├── status_effects.dart  # StatusEffect + multiplikátory
│   └── upgrade.dart         # definice in-run upgradů (receptory/cytokiny)
├── book/                    # kniha Lexikon zdraví: model, parser, validace, report (čistý Dart)
│   ├── model/ parser/       # Markdown z assets/book/cs/ → Chapter/BookPage/Block
│   ├── validation/          # redakční standard + BookSync (kniha ↔ registr ↔ balance)
│   └── book_repository.dart # načtení z AssetManifestu
├── data/
│   └── meta_repository.dart # persistence mety (shared_preferences + in-memory)
├── game/
│   ├── immuno_game.dart     # FlameGame root — orchestrátor (menu/pauza, room graf, wiring)
│   ├── components/          # Flame komponenty (player/, enemies/, projectile, pickup, …)
│   ├── rooms/               # room_graph.dart — generátor runu
│   ├── systems/             # herní logika: fever, combat_resolver, waves, upgrady, audio, pooly
│   ├── world/               # arena.dart, background.dart
│   └── game_observer.dart   # háčky pro appku (měření); hra z nich nic nečte
├── shop/                    # nákupy balíčků a Ol1n Pass → ui/unlocks.dart (texty pro 1.2: Prompts/10)
├── telemetry/               # anonymní statistiky (ol1n_telemetry), slovník v docs/telemetry.md
└── ui/                      # Flutter overlay UI
    ├── hud/                 # HUD + Riverpod notifiery (fever, hp, wave, atp)
    ├── input/               # gesture pad (mobil)
    ├── overlays/            # menu, pauza, room/upgrade choice, game over/run won
    └── meta_providers.dart  # Riverpod provider mety
```

## Konvence

- Flame `PositionComponent` hierarchy for all game objects
- Domain types in `domain/` — pure Dart, no Flame imports; systems in `game/systems/` testable without render
- All tuning numbers live in `config/balance.dart`
- Rooms are self-contained — room type drives enemy spawning and layout (`wave_composition.dart`)
- UI state via Riverpod v3 `Notifier` API; game publishes snapshots per frame
- l10n: UI hry v ARB (`lib/l10n/app_cs.arb` je zdroj, ostatní jazyky překlady), názvy pojmů v UI přes
  `lore_l10n.dart` (`entry.name`, `entry.inGame`, tabulky `lib/l10n/lore/`). Kniha je zatím jen česky.
