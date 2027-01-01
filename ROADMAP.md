# ROADMAP — BioDefenseRogue

Imunio: Flutter/Flame roguelite o imunitním systému s knihou Lexikon zdraví.

Rozdíl mezi plánem a skutečným stavem k **1. 1. 2027**, ověřeno proti hlavní větvi repa. Co z repa ověřit nejde, je označené „neověřeno“.

## Stav

- Stav: aktivní (v1.1.0 vydáno, 1.2 se staví)
- Poslední commit 2027-01-01
- Sdílené balíčky: Ol1n Pass, telemetrie, žádost o hodnocení

## Zbývá

- [x] 1.2, kód a grafika: hrdina Neutrofil, prostředí Plíce s vlastní grafikou, obchod a Ol1n Pass v appce, statistika (PR #70–#73, #76, #77)
- [x] Robot „chaotik“ při každém PR (`immunorun/test/chaos_bot_test.dart`): pauza, restart a menu v nejhorší chvíli; opravená výhra po smrti a starý přechod v novém runu
- [ ] iOS 1.1.0 do App Store: Apple chce video z iPhonu a odpověď na dotazy (`fastlane/review-notes.md`)
- [ ] Vydání 1.2: založit produkty v obchodech a RevenueCat, vyzkoušet nákup a hru na telefonu, zveřejnit nové texty privacy/support těsně před odesláním (`Prompts/10-TEXTY_1.2_NAKUPY.md`)
- [ ] Kniha k veřejnému vydání: garant ověří 248 položek `TODO-FACT`, čtenářský test se 3 dětmi, release checklist (`Prompts/05-kniha/garant-todo-fact.md`, `03-redakcni-standard.md`)
- [ ] Grafika G1/G3/G4: ikony místností, FX místo kruhů, pozadí menu, obrazovky konce runu (`Prompts/04-PLAN-grafika.md`, `07-PLAN-dalsi-kroky.md` §3; stav k 11/2026, neověřeno)
- [ ] Gameplay: 26 záznamů `planned` v `lore.dart` (patra, nepřátelé, Th polarizace) jen na zadání vlastníka (`Prompts/architecture/IMMUNE_ROGUELIKE_PLAN.md` §11)
- [ ] Překlady knihy: zatím jen česky (`Prompts/05-kniha/02-plan.md`)
- [ ] Sync/cloud: plán `Prompts/06-sync/02-plan.md` (stav neověřen)
- [ ] Screenshoty 1.1/1.2 pro obchody přes MacBook (`Prompts/08-SCREENSHOTS_HANDOFF.md`, `09-SCREENSHOTS_1.1_HANDOFF.md`)

## Údržba

Po milníku odškrtni hotové, doplň nové a oprav datum. Podrobnosti patří do plánů, tady je jen výtah.
