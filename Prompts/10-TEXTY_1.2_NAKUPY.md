# Texty pro 1.2 (nákupy a Ol1n Pass): NÁVRH

Dnešní texty říkají „žádné nákupy“. To platí pro 1.0.5 a 1.1.0, ne pro 1.2. **Zveřejnit až těsně
před odesláním 1.2** a dřív, než vyjde první build s klíčem RevenueCat (platí i pro testery):
`docs/` se publikuje z `main` hned po merge. Schvaluje vlastník.

## docs/privacy.html

Datum „Last updated“ změnit na den zveřejnění.

**Overview** – věta „We do not collect personal information.“ →

> We do not collect your name, e-mail or any account. The app sends anonymous gameplay statistics,
> which you can turn off at any time, and on iPhone, iPad and Android (the Google Play version) it
> uses a random ID to check whether you own Ol1n Pass. Both are described below.

**Anonymous Gameplay Statistics → What is sent** – za „which upgrade card or door was picked,“ doplnit:

> which hero and environment a run was played with, which locked hero or environment was tapped, which
> pack or Ol1n Pass a purchase was started for and how it ended (completed, cancelled, waiting for
> approval or failed) and how many seconds it took,

a za větu „Nothing from inside the book is sent: …“:

> About purchases, no price, payment detail, transaction number or receipt is sent.

**No Identifiers** (oddíl o statistikách) zůstává beze změny. Statistiky ID Passu nenesou.

**Nový oddíl před „Data We Do Not Collect“: Purchases and Ol1n Pass**

> The game offers optional one-time purchases: packs with more content and the Ol1n Pass. They are
> processed by Apple (App Store) or Google (Google Play). We receive no payment details. Which packs
> you own is stored on your device.
>
> Ol1n Pass is one purchase that unlocks the paid content in every Ol1n app that supports it. On
> iPhone, iPad and Android (the Google Play version) the service RevenueCat checks for us whether you
> own it. The app creates a random ID, not linked to your name, e-mail or account, keeps it in storage
> shared by Ol1n apps on your device, and sends it to RevenueCat when it starts, together with your
> purchase history in the app and technical details such as the app version, system version, device
> model and country. RevenueCat also sees your IP address, as with any internet connection. This is
> used only to unlock the Pass and restore purchases, never for advertising or tracking. To have it
> deleted, write to business@olin.now. See RevenueCat's privacy policy:
> https://www.revenuecat.com/privacy

**Data We Do Not Collect** – řádek „Device identifiers, the advertising ID or the exact device model“ →
„The advertising ID“ (RevenueCat dostává model zařízení). Řádek „Personal identifiers (…)“ zůstává.

**Third-Party Services** →

> Imunio contains no advertising or tracking SDKs and no accounts. The anonymous statistics go only to
> the developer's own server. The only third-party service is RevenueCat, for Ol1n Pass, as described
> above. Purchases are processed by Apple or Google.

Totéž doplnit do dalších jazykových částí stránky, pokud je v té době má.

## docs/support.html

Nová otázka v „Časté dotazy“:

> **Koupil jsem balíček a je zamčený.** Klepni v menu na zamčenou postavu nebo prostředí a zvol
> OBNOVIT NÁKUPY. Musíš být přihlášený stejným účtem App Storu nebo Google Play. Funguje to i po
> přeinstalování a na novém zařízení se stejným systémem.

V odstavci Soukromí za větu o statistikách:

> Kvůli Ol1n Passu si appka drží náhodné ID bez vazby na tvoje jméno nebo účet. / For Ol1n Pass the app
> keeps a random ID that is not linked to your name or account.

## fastlane/privacy-answers.md

App Privacy, dva řádky navíc (ověřit proti aktuálnímu návodu RevenueCat k App Privacy):

| Category → type | Linked to the user? | Used for tracking? | Purpose |
|---|---|---|---|
| Purchases → **Purchase History** | **No** (ID je náhodné) | **No** | **App Functionality** |
| Identifiers → **User ID** | **No** | **No** | **App Functionality** |

Data safety (Play), oba typy *Collected*, *not shared* (RevenueCat je zpracovatel), *Required*:
Financial info → **Purchase history**, Personal info → **User IDs**; účel **App functionality**.
„Users can request deletion“ → **Yes** (business@olin.now). Věta „appka nemá nákupy“ a seznam
„Nesbírá se“ se podle toho zkrátí. Před vyplněním porovnat s odpověďmi, které už mají
sourozenci s Passem (Kirian, Mirror Booth), ať jsou stejné.

**Statistiky o nákupech (schváleno 1. 1. 2027).** Začátek a výsledek nákupu a klepnutí na zamčený
obsah jdou na vlastní server vývojáře, bez ceny a bez ID. Typy navíc pokrývají nejpřísnější výklad
formulářů:

- App Privacy: u **Purchase History** zaškrtnout vedle App Functionality i **Analytics**. Not linked
  a No tracking platí dál. Hrdina, prostředí a klepnutí na zamčené patří pod dnešní Product Interaction.
- Data safety: u **Purchase history** zaškrtnout vedle App functionality i **Analytics**. Celý typ
  zůstává *Required*, protože ověření Passu vypnout nejde; vypnout jde jen statistika.
- K řádku *Product Interaction* v `privacy-answers.md` doplnit: hrdina, prostředí, klepnutí na zamčený
  obsah, začátek a výsledek nákupu.
- `PrivacyInfo.xcprivacy` (iOS i macOS) před vydáním 1.2 srovnat s formulářem: doplnit Purchase History
  (Analytics, App Functionality). Zatím tam není.

## fastlane/review-notes.md

Bod 1, poslední věta: „The app has no accounts and no user-generated content. The recording shows
opening a locked pack, buying it in the sandbox and playing it.“ Nové video tedy musí nákup ukázat.

Bod 4: doplnit „RevenueCat verifies the Ol1n Pass purchase. Payments are processed only by Apple
In-App Purchase.“ a škrtnout „no payment processors“.

Bod 7:

> 7. In-App Purchase
> Two non-consumable packs: Neutrophil (a second playable hero) and Lungs (a second environment with
> new enemies and a boss). Tap the locked hero or environment in the main menu to open the purchase
> window, which also has Restore Purchases. The window also offers Ol1n Pass, a non-consumable
> purchased via In-App Purchase that unlocks the paid content in our own apps that support it; the
> entitlement is shared across our own apps via our server (RevenueCat). The rest of the game is free.
