---
id: 04-fagocytoza
title: "Sežrat nepřítele: fagocytóza"
part: 2
palette: sky
hero: 04-fagocytoza-hero.webp
lore:
  - ability.phagocytosis
  - ability.oxidativeBurst
  - ability.lysozymeBurst
  - upgrade.nadph
quiz:
  - question: Co znamená fagocytóza?
    answers:
      - text: Buňka pohltí a rozloží nepřítele.
        correct: true
      - text: Buňka vystřelí na nepřítele ostrý šíp.
      - text: Buňka se rozdělí na dvě stejné buňky.
    why: Fagocyt nepřítele obejme, uzavře do váčku a uvnitř ho rozloží.
  - question: Kde všude najdeš lysozym?
    answers:
      - text: Ve slzách a slinách.
        correct: true
      - text: Jen uvnitř kostí a zubů.
      - text: Jen v bakteriích, které ho vyrábějí.
    why: Lysozym hlídá i místa, kudy se bakterie často dostávají dovnitř, třeba oči a ústa.
  - question: Proč makrofág drží ROS hlavně uvnitř váčku?
    answers:
      - text: Poškodily by i tělo.
        correct: true
      - text: Venku by se rychle vypařily do vzduchu.
      - text: Venku nefungují, potřebují úplnou tmu.
    why: Kyslíkové radikály ničí bakterie, ale stejně snadno by poškodily i vlastní buňky.
---

## Fagocytóza {#fagocytoza}

Ve hře makrofág sám střílí na nejbližší nepřátele. Ty uhýbáš a on pálí dál. Vypadá to jako
přestřelka.

Doopravdy makrofág nestřílí. Nepřítele sní. Tomu se říká **fagocytóza**. Slovo pochází z řečtiny
a znamená zhruba „požírání buňkou“. Buňkám, které to umějí, se říká fagocyty.
<!-- TODO-FACT: JANEWAY – makrofág jako fagocyt; etymologie slova fagocytóza (řec. fagein + kytos) -->

Proč tedy hra střílí? Protože střelba se na mobilu dobře hraje. Tahle kapitola ti ukáže, jak
skutečné jídlo makrofága probíhá krok za krokem.

---

## Uvnitř makrofágu {#uvnitr-makrofagu}

Makrofág narazí na bakterii a natáhne k ní výběžky. Obejme ji ze všech stran, podobně jako když
dlaněmi uzavřeš kuličku. Výběžky se pak spojí a bakterie je uvnitř.
<!-- TODO-FACT: JANEWAY – pohlcení: výběžky obklopí částici a membrána se uzavře -->

Bakterie teď sedí v malém váčku, kterému se říká **fagozom**. K němu připluje další váček,
**lysozom**. Ten je plný trávicích látek. Oba váčky splynou v jeden a bakterie se v něm rozloží na
drobné kousky.
<!-- TODO-FACT: JANEWAY – fagozom, splynutí s lysozomem (fagolyzozom), štěpení enzymy -->

![Tři kroky: buňka obtéká bakterii, uzavře ji do váčku a váček splyne s menším váčkem.](04-fagocytoza-schema-1.webp)

> [!zvedave]
> Kousky snědené bakterie makrofág nevyhodí. Část z nich vystaví na svém povrchu a ukáže je
> dalším obráncům. Tak se o nepříteli dozvědí i T buňky. Víc o tom najdeš v kapitole 11.
<!-- TODO-FACT: JANEWAY – makrofág jako buňka prezentující antigen T lymfocytům -->

---

## Kyslíkové radikály {#ros}

Ve hře švihneš prstem tam a zpět a kolem tebe projde pulz. Na {{balance.jukeIframes|s}} tě nic
nezraní. Hra tomu říká oxidativní vzplanutí. Karta {{lore.upgrade.nadph}} dá pulzu
{{balance.nadphPulseMulti|pctDelta}} poškození.

Doopravdy makrofág umí z kyslíku vyrobit velmi reaktivní látky. Jsou to **kyslíkové
radikály|ros**, zkráceně ROS (anglicky reactive oxygen species). Rozbijí skoro všechno, na co
narazí, i obal bakterie.
<!-- TODO-FACT: JANEWAY – oxidativní vzplanutí, tvorba ROS ve fagocytech, poškození bakterií -->

Stejně snadno by ale poškodily i tvoje vlastní buňky. Proto je makrofág vypouští hlavně dovnitř
fagozomu. Tam zasáhnou jen pohlcenou bakterii.
<!-- TODO-FACT: JANEWAY – ROS převážně do fagozomu; riziko poškození vlastní tkáně -->

> [!zvedave]
> ROS vyrábí zvláštní enzym ve stěně fagozomu, NADPH oxidáza. Z kyslíku udělá nestálou molekulu a z ní vznikají
> další, třeba peroxid vodíku. Při silném zánětu může část ROS uniknout ven. Pak trochu poškodí
> i okolní tkáň.
<!-- TODO-FACT: JANEWAY – NADPH oxidáza, superoxid, peroxid vodíku; únik ROS a poškození tkáně -->

---

## Lysozym {#lysozym}

Ve hře nakreslíš prstem kruh a do všech stran vyletí {{balance.aoeNovaCount|int}} střel. Stojí to
ATP.

Doopravdy je **lysozym** bílkovina, která rozkládá stěnu bakterií. Takovým pracovitým bílkovinám
se říká enzymy. Bez stěny bakterie praskne. Lysozym nelétá jako střela. Je rozpuštěný v tekutině
kolem buněk.
<!-- TODO-FACT: JANEWAY – lysozym štěpí peptidoglykan buněčné stěny; lýza bakterie; sekrece makrofágy -->

Na viry lysozym nepůsobí, protože viry žádnou buněčnou stěnu nemají. Ani na všechny bakterie
nefunguje stejně dobře.
<!-- TODO-FACT: JANEWAY – lysozym neúčinný na viry; rozdílná citlivost bakterií -->

> [!vedel]
> Lysozym nemají jen obranné buňky. Máš ho ve slzách, ve slinách i v hlenu v nose. Hlídá tak
> místa, kudy se bakterie do těla dostávají nejčastěji.
<!-- TODO-FACT: JANEWAY – lysozym ve slzách, slinách a hlenu -->

---

## Mečnikov a trn {#mecnikov}

Fagocytózu objevil ruský zoolog Ilja Mečnikov. V roce 1882 zkoumal průhledné larvy mořských
hvězdic. Jednou do larvy zapíchl trn z růže. Druhý den ráno byl trn obklopený pohyblivými
buňkami. Snažily se ho sníst.
<!-- TODO-FACT: METCHNIKOFF – pokus s trnem v larvě hvězdice, Messina, rok (scope uvádí 1882) -->

Mečnikov z toho usoudil, že tělo má buňky, které vetřelce pojídají. Mnoho vědců mu zpočátku
nevěřilo. Později za svůj objev dostal Nobelovu cenu.
<!-- TODO-FACT: METCHNIKOFF – Nobelova cena 1908 (spolu s P. Ehrlichem), počáteční nedůvěra -->

---

## Ve hře a doopravdy {#ve-hre-a-doopravdy}

Hra dělá z makrofága střelce, protože se tak rychle hraje. Každá schopnost ve hře ale má
skutečný základ. Pohlcení, kyslíkové radikály i lysozym makrofág opravdu používá. Jen to vypadá
jinak než na obrazovce.

> [!doopravdy]
> Ve hře makrofág střílí. Doopravdy nepřítele pohltí a rozloží uvnitř sebe. Ve hře tě oxidativní
> vzplanutí chrání před zásahy. Doopravdy nic takového neexistuje a ROS mohou poškodit i vlastní
> tkáň. Ve hře lysozym létá jako střely. Doopravdy je rozpuštěný v tekutině kolem buňky.
<!-- TODO-FACT: JANEWAY – shrnutí: fagocytóza, ROS a poškození tkáně, lysozym v tekutinách -->
