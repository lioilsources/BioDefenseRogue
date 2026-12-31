---
id: 07-cytokiny
title: "Signály: cytokiny a chemotaxe"
part: 3
palette: peach
hero: 07-cytokiny-hero.webp
lore:
  - upgrade.treg
  - upgrade.interferon
  - upgrade.chemotaxe
quiz:
  - question: Co jsou cytokiny?
    answers:
      - text: Zprávy, které si posílají buňky.
        correct: true
      - text: Malé bakterie, které žijí v krvi.
      - text: Drobné kousky kostí v kloubech těla.
    why: Cytokiny jsou drobné bílkoviny, kterými si buňky říkají, co se děje a co mají dělat.
  - question: Jak obránce najde infekci?
    answers:
      - text: Jde tam, kde je zpráva nejsilnější.
        correct: true
      - text: Bloudí náhodně, dokud do ní nenarazí.
      - text: Jde za světlem, které infekce vydává.
    why: Čím blíž k infekci, tím víc zpráv, a obránce jde po nich jako ty za vůní.
  - question: Proč obrana potřebuje brzdu?
    answers:
      - text: Aby nepoškodila vlastní tělo.
        correct: true
      - text: Aby jí zbylo víc protilátek na zimu.
      - text: Aby bakterie stihly utéct z těla ven.
    why: Obrana, která se nezastaví, poškodí i vlastní tkáně, a proto ji tlumí třeba regulační T buňky.
---

## Cytokiny {#cytokiny}

Ve hře máš karty {{lore.upgrade.pyrogen}} a {{lore.upgrade.treg}}. V závorce mají zkratky IL-6
a IL-10. To nejsou vymyšlená jména. Jsou to skutečné zprávy, které si posílají buňky.

Takovým zprávám se říká **cytokiny|cytokin**. Jsou to drobné bílkoviny. Jedna buňka je vypustí
a jiná je zachytí na svém povrchu. Tak se dozví, co se děje a co má dělat.
<!-- TODO-FACT: JANEWAY – cytokiny jako signální bílkoviny, receptory na povrchu buněk -->

Velkou skupinu cytokinů tvoří **interleukiny|interleukin**, zkráceně IL. Mají čísla. Název
znamená zhruba „zpráva mezi bílými krvinkami“. Zpráva
{{lore.upgrade.interferon}} pomáhá makrofágu ničit pohlcené bakterie.
<!-- TODO-FACT: JANEWAY – interleukiny, původ názvu (inter + leukocyt), číslování -->
<!-- TODO-FACT: JANEWAY – IFN-gama, aktivace makrofágů -->

---

## Chemotaxe {#chemotaxe}

Ve hře nepřátelé přicházejí za tebou a karta {{lore.upgrade.chemotaxe}} k tobě přitáhne ATP. V těle to bývá naopak: obránci hledají nepřítele.

Kde je infekce, tam buňky vypouštějí zprávy. Čím blíž k infekci, tím je zpráv víc. Obránce jde
tam, kde je zpráva nejsilnější, až dorazí na místo. Tomu se říká **chemotaxe**.
<!-- TODO-FACT: JANEWAY – chemotaxe leukocytů po koncentračním spádu chemokinů -->

![Jedna buňka vysílá vlnu drobných teček a druhá buňka po nich putuje směrem k ní.](07-cytokiny-schema-1.webp)

> [!vedel]
> Obránce hledá infekci podobně jako ty kuchyň podle vůně. Čím je vůně silnější, tím jsi blíž.
> Buňka přitom nemá nos. Zprávu zachytí na svém povrchu a pozná, z které strany jí přichází víc.
<!-- TODO-FACT: JANEWAY – rozpoznání koncentračního spádu receptory na povrchu buňky -->

---

## Plyn a brzda {#brzda}

Některé zprávy obranu zesilují. Například IL-6 pomáhá zapnout horečku. Funguje to jako plyn v autě.
<!-- TODO-FACT: JANEWAY – IL-6 jako prozánětlivý cytokin a pyrogen -->

Jiné zprávy obranu tlumí. Takovou brzdou je IL-10. Obráncům říká: už stačí, zpomalte.
<!-- TODO-FACT: JANEWAY – IL-10 jako protizánětlivý cytokin -->

Obrana potřebuje obojí. Bez plynu by se nepřítel rozmnožil. Bez brzdy by obránci bojovali dál,
i když je po všem. Poškodili by tak vlastní tělo.
<!-- TODO-FACT: HOREJSI – rovnováha prozánětlivých a protizánětlivých signálů, poškození tkáně -->

---

## Regulační T buňky {#treg}

Ve hře má karta {{lore.upgrade.treg}} jednu práci. Horečka s ní klesá o
{{balance.tregDecayBonus|degC}}/s rychleji.

Doopravdy je Treg zkratka pro **regulační T buňku|treg**. Je to druh T buňky, který hlídá, aby
obrana nepřestřelila. Ostatní obránce tlumí, mimo jiné pomocí IL-10.
<!-- TODO-FACT: HOREJSI – regulační T buňky, tlumení odpovědi, IL-10 -->

Regulační T buňky mají ještě jednu práci. Brání tomu, aby obrana útočila na vlastní tělo.
<!-- TODO-FACT: HOREJSI – regulační T buňky a tolerance vlastních tkání -->

> [!doopravdy]
> Ve hře Treg jen rychleji chladí horečku. Doopravdy to žádný chladič není. Regulační T buňky tlumí
> celou obranu, aby nepoškodila tělo. Když se zánět uklidní, klesne časem i horečka. Je to tedy
> vedlejší účinek, ne hlavní práce.
<!-- TODO-FACT: HOREJSI – Treg a IL-10 tlumí zánět, horečku ovlivňují jen nepřímo -->

---

## Proč umět zastavit {#proc-zastavit}

Zastavit je stejně důležité jako začít. Zánět i horečka stojí tělo hodně energie. Když je nepřítel
pryč, tělo boj ukončí a začne opravovat, co se poškodilo.
<!-- TODO-FACT: HOREJSI – ukončení imunitní odpovědi a hojení -->

Většinou to funguje samo a ani o tom nevíš. Po nemoci se obránci uklidní a tkáň se zahojí.
<!-- TODO-FACT: HOREJSI – návrat imunitního systému do klidu po infekci -->

> [!zvedave]
> Vzácně brzda nestačí. Buňky vypustí tolik zpráv, že se navzájem burcují dál a dál. Lékaři tomu
> říkají cytokinová bouře. Patří do nemocnice, kde lékaři umějí obranu zklidnit. U běžné rýmy se
> nestává.
<!-- TODO-FACT: JANEWAY – cytokinová bouře, kdy vzniká, léčba v nemocnici -->
