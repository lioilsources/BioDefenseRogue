---
id: 01-telo-jako-hrad
title: Tělo jako hrad
part: 1
palette: mint
hero: 01-telo-jako-hrad-hero.webp
lore:
  - room.combat
  - room.elite
  - room.treasure
  - room.boss
  - biome.epithelium
  - biome.lung
quiz:
  - question: Co je první hradba těla?
    answers:
      - text: Kůže a sliznice.
        correct: true
      - text: Srdce a velké cévy.
      - text: Kosti a pevné svaly.
    why: Kůže a sliznice kryjí tělo zvenku i zevnitř a mikroby dál nepustí.
  - question: Kudy se bakterie nejsnáz dostanou dovnitř?
    answers:
      - text: Ranou v kůži.
        correct: true
      - text: Přes zdravou suchou kůži.
      - text: Přes vlasy na hlavě.
    why: Rána udělá v hradbě díru a bakterie z povrchu se dostanou do tkáně.
  - question: K čemu je hlen v nose?
    answers:
      - text: Zachytí prach a mikroby.
        correct: true
      - text: Barví nos dočervena.
      - text: Pomáhá nosu rychleji růst.
    why: Prach a mikroby se do lepkavého hlenu chytí a tělo je pak dostane ven.
---

## Hradby {#hradby}

Ve hře procházíš tělem z místnosti do místnosti. Za dveřmi čekají nepřátelé. Než se ale nepřítel
do těla vůbec dostane, musí projít hradbami.

Funguje to jako hrad. Hradby tvoří kůže a **sliznice**. Sliznice je měkká a vlhká vrstva uvnitř
nosu, úst, krku a střev. V téhle kapitole uvidíš, jak hradby fungují a co se stane, když se
protrhnou.
<!-- TODO-FACT: HOREJSI – kůže a sliznice jako první bariéra, kde všude jsou sliznice -->

---

## Epitel {#epitel}

Kůži i sliznici kryje **epitel**. Je to vrstva buněk, které jsou natěsno u sebe. Drží se tak
pevně, že mezi nimi bakterie neprojdou.
<!-- TODO-FACT: HOREJSI, ALBERTS – epitel, pevné spoje mezi buňkami jako bariéra -->

Na kůži je epitel silný a navrchu suchý. Horní buňky jsou odumřelé a tvrdé. Na suchém povrchu se
bakteriím daří hůř. Sliznice je tenčí a vlhká, ale má jiné zbraně.
<!-- TODO-FACT: ALBERTS – zrohovatělá vrstva kůže, suchost jako ochrana -->

> [!vedel]
> Povrch kůže se pořád obnovuje. Staré buňky odpadávají a zespodu dorůstají nové. Horní vrstva
> kůže se tak celá vymění zhruba za několik týdnů. Odpadlé šupinky jsou tak malé, že si jich
> nevšimneš.
<!-- TODO-FACT: ALBERTS, HOREJSI – rychlost obnovy pokožky (epidermis) -->

---

## Hlen {#hlen}

Sliznice vyrábí **hlen**. Je to lepkavý sliz, jaký znáš z nosu. Prach a mikroby se do něj chytí
jako moucha na lep.
<!-- TODO-FACT: HOREJSI – hlen jako zachytávací vrstva sliznice -->

V nose a v plicních cestách mají buňky drobné chloupky, řasinky. Ty hlen pomalu posouvají ven. Pak
ho vysmrkáš, vykašleš, nebo spolkneš. V žaludku pak většinu mikrobů zničí kyselina.
<!-- TODO-FACT: HOREJSI – řasinkový epitel a posun hlenu, žaludeční kyselina jako bariéra -->

---

## Plíce {#plice}

Plíce jsou plné drobných váčků, skoro jako houba na mytí. Těmi si krev bere kyslík ze vzduchu.
Stěna váčku je tenoučká, a tak je tu obrana důležitá. Makrofágy v plicích hlídají pořád.
<!-- TODO-FACT: HOREJSI – plicní sklípky, tenká stěna, alveolární makrofágy -->

> [!doopravdy]
> Ve hře ničíš nakažené buňky v plicích sám. V těle to dělají hlavně NK buňky a cytotoxické
> T buňky. Makrofág po nich uklízí.
<!-- TODO-FACT: JANEWAY – zabíjení nakažených buněk NK a CD8 T buňkami, úklid makrofágy -->

---

## Rána {#rana}

Nejsnáz se nepřítel dostane dovnitř ranou. Stačí odřené koleno nebo tříska. Hradba má najednou díru
a bakterie z povrchu vklouznou do **tkáně|tkan**. Tkáň je skupina buněk, které spolu dělají jednu
práci.
<!-- TODO-FACT: HOREJSI – poranění kůže jako vstup infekce; definice tkáně -->

Tělo hned spustí poplach. Rána zčervená, oteče a je teplá. To není chyba. Krev přivádí obránce a ti
se pustí do práce. Víc o tom najdeš v kapitole 6.
<!-- TODO-FACT: HOREJSI – znaky zánětu po poranění, přívod obranných buněk -->

> [!prakticky]
> - Odřeninu opláchni čistou vodou.
> - Ukaž ji dospělému, ten ji ošetří.
> - Myj si ruce mýdlem, hlavně před jídlem.
> - Když rána hodně bolí, pálí nebo z ní teče hnis, dospělý zavolá lékaře.
<!-- TODO-FACT: SZU – ošetření drobné rány u dětí, mytí rukou, varovné příznaky infekce rány -->

---

## Místnosti ve hře {#mistnosti}

Ve hře je cesta tělem mapa místností. V místnosti „Boj“ tě čekají vlny nepřátel. V „Elite“ je
nepřátel víc, {{balance.eliteEnemyMultiplier|pct}} běžného počtu. „Léčení“ je klidná místnost bez
boje a vrátí ti {{balance.treasureHealAmount|int}} bodů zdraví.

Na konci čeká „Boss“, hlavní nepřítel. Když ho porazíš, run končí výhrou. Místnosti jsou ve hře
úseky tkáně. Začínáš v kůži.

> [!doopravdy]
> Ve hře je tkáň rozdělená na místnosti se dveřmi. Doopravdy tkáň žádné dveře nemá. Je to souvislá
> vrstva buněk. Obránci se v ní pohybují volně a míří tam, kde je infekce. Žádná místnost tě taky
> hned nevyléčí. Hojení rány trvá několik dní.
<!-- TODO-FACT: HOREJSI – pohyb obranných buněk tkání, doba hojení drobné rány -->
