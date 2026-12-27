# 08 — Screenshoty do obchodů (handoff pro MacBook)

Appka se teď jmenuje **Imunio** (menu ukazuje IMUNIO) a má novou ikonu (#54, #55).
Stávající iOS screenshoty jsou se starým názvem a pro Android žádné nejsou.
Simulátory a emulátory běží jen na MacBooku, proto tenhle handoff.

## Co udělat

Na `main` (od #56 výš):

```bash
cd immunorun
flutter pub get
tool/store_screenshots.sh ios-phone ios-tablet android-phone android-tablet
```

Skript projde 6 scén (`integration_test/store_screenshots_test.dart`) v cs a en a uloží:

| Zařízení | Rozměr | Kam |
|---|---|---|
| iPhone 6,9" | 1320×2868 | `fastlane/metadata/ios/<cs\|en-US>/screenshots/iphone69_<n>_<scéna>.png` |
| iPad 13" | 2064×2752 | `fastlane/metadata/ios/<cs\|en-US>/screenshots/ipad13_<n>_<scéna>.png` |
| Android telefon | 1080×1920 | `fastlane/metadata/android/<cs-CZ\|en-US>/images/phoneScreenshots/` |
| Android 10" tablet | 1600×2560 | `fastlane/metadata/android/<cs-CZ\|en-US>/images/tenInchScreenshots/` |

## Kontrola

- V menu je nápis IMUNIO, ne IMMUNORUN.
- Na žádném snímku není debug banner, notifikace ani cizí hodiny (skript zapíná demo režim).
- Všech 6 scén v obou jazycích, u každého zařízení.

## Odevzdání

Commit jen PNG soubory výše (jmenovitě, žádné `git add -A`) do větve `store/screenshots-imunio`
a PR do `main`. Do obchodů nic nenahrávej. Nahraje je session na M2
(`python3 tool/upload_store_screenshots.py ios|android`) po schválení.
