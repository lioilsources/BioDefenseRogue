// Všechna laditelná čísla hry — žádná magic numbers mimo tento soubor.
// Konvence: skupiny odděleny prázdným řádkem, názvy popisné.

import 'dart:ui' show Color;

abstract final class Balance {
  // ── Aréna ────────────────────────────────────────────────────────────────
  static const double arenaWidth  = 3200.0;
  static const double arenaHeight = 2400.0;

  // ── Hráč ─────────────────────────────────────────────────────────────────
  static const double playerSpeed        = 280.0; // px/s
  static const double playerRadius       = 24.0;  // px (hitbox poloměr)
  static const int    playerMaxHp        = 100;
  // Sprity jsou čtvercové ikony (assets/images/icons/, 6 % okraj). Výška ≈ hitbox + výběžky.
  static const double playerSpriteHeight  = 96.0;  // px, makrofág: tělo ≈ hitbox, zbytek panožky
  static const double swarmerSpriteHeight = 36.0;  // px, čtveřice koků
  static const double tankSpriteHeight    = 60.0;  // px, biofilm
  static const double bossSpriteHeight    = 92.0;  // px, hrozen stafylokoků

  // ── Gesta / ovládání (mobil) ───────────────────────────────────────────────
  // Pohyb = drift (pomalé tažení) + dash (flick). Combos = swipe vzory.
  static const double driftSpeed          = 155.0; // px/s pomalý drift (~0.55× playerSpeed)
  static const double gestureDriftRadius  = 96.0;  // px od originu = plný drift (screen space)
  static const double gestureDriftDeadzone = 0.10; // 0..1, pod tím = nula
  // Rozpoznávání gest (vše ve screen-space px / s)
  static const double gestureFlickMinSpeed   = 850.0; // px/s prstu = flick (dash); pod = drift
  static const double gestureFlickMinDist    = 44.0;  // px min. dráha flicku
  static const double gestureFlickMaxDuration = 0.28; // s max. trvání flicku
  static const double gestureComboMinLength  = 130.0; // px min. dráha, aby šlo o combo
  static const double gestureComboReturnDist = 70.0;  // px návrat k originu = combo (juke/AoE)
  static const double gestureAoeMinTurn      = 4.0;   // rad celkové otočení = kruh (AoE)
  static const double gestureDoubleFlickWindow = 0.34; // s okno pro dvojflick → charge dash
  static const double gestureDoubleFlickDot    = 0.55; // podobnost směru dvojflicku (dot)

  // ── Fluid shader ──────────────────────────────────────────────────────────
  static const double fluidTimeScale     = 0.15;  // rychlost animace

  // ── Plavání v roztoku (mikroskopový drift kamery) ─────────────────────────
  static const double swimDriftAmplitude = 55.0;   // px, max posun kamery
  static const double swimRotationMaxRad = 0.05;   // rad (~2.9°), max náklon
  static const double swimZoomAmplitude  = 0.03;   // ±3 % „dýchání" zoomu
  // Váhy sinusoid (součet 1.0) a fáze — sdílené všemi kanály
  static const List<double> swimWeights = [0.5, 0.3, 0.2];
  static const List<double> swimPhases  = [0.0, 1.7, 3.9];
  // Frekvence v Hz, poměry ~1:√2:√5 → neperiodický dojem (perioda ~4–9 s)
  static const List<double> swimFreqsX     = [0.110, 0.156, 0.245];
  static const List<double> swimFreqsY     = [0.127, 0.179, 0.285];
  static const List<double> swimFreqsAngle = [0.098, 0.137, 0.216];
  static const List<double> swimFreqsZoom  = [0.121, 0.170, 0.268];
  static const double microscopeIntensity  = 0.6;  // 0..1 síla overlay shaderu

  // ── Sprite „plavání" (idle život buňky) ────────────────────────────────────
  // Jen vizuál (scale/rotace/bob spritu), hitbox rodiče se nemění.
  static const double spriteSwimBreatheAmp  = 0.06; // ±6 % scale (nádech/výdech)
  static const double spriteSwimBreatheFreq = 0.5;  // Hz
  static const double spriteSwimSwayRad     = 0.10; // rad (~5,7°) kolébání
  static const double spriteSwimSwayFreq    = 0.35; // Hz
  static const double spriteSwimBobAmp      = 3.0;  // px drobný posun
  static const double spriteSwimBobFreq     = 0.45; // Hz
  static const double spriteSwimSpeedJitter = 0.25; // ±25 % rychlosti (desync mezi buňkami)

  // ── Paralaxní pozadí ──────────────────────────────────────────────────────
  // Každá vrstva: (scrollSpeedFactor, alpha)
  static const double arenaTileSize      = 720.0; // px strana dlaždice EM textury
  static const double arenaTextureAlpha  = 0.25;  // textura přes výplň arény (sprity musí být čitelné)
  static const double fxSpriteScale      = 1.6;   // průměr spritu střely/ATP vůči kolizi (záře)
  static const double screenBgDimAlpha   = 0.45;  // ztmavení pozadí menu a konce runu
  static const double metaIconSize       = 28.0;  // ikona vakcinace v souhrnu runu
  static const List<(double, double)> parallaxLayers = [
    (0.10, 0.55), // vzdálená vrstva — pomalejší, průhledná
    (0.25, 0.75), // střední vrstva
    (0.60, 1.00), // přední vrstva — nejrychlejší
  ];

  // ── Pohybová stopa (trail) ──────────────────────────────────────────────────
  static const double trailLifetime   = 0.5;   // s než bod zmizí (fade-out)
  static const double trailMinSpacing = 5.0;   // px min. posun pro nový bod
  static const double trailMaxSegment = 140.0; // px — delší spoj = teleport, nekreslit
  static const double trailBaseWidth  = 9.0;   // px šířka pruhu při pomalém pohybu
  static const double trailMaxWidth   = 22.0;  // px šířka při dash rychlosti
  static const double trailMaxAlpha   = 0.55;  // 0..1 průhlednost čela stopy
  static const Color  trailColor      = Color(0xFF4DE8E8); // azurová (ladí s dash pips)

  // ── Juice ─────────────────────────────────────────────────────────────────
  static const double hitStopDuration    = 0.05;  // s, zmrazení hry při hitu
  static const double knockbackImpulse   = 280.0; // px/s, síla odrazu nepřítele
  static const double knockbackDecay     = 12.0;  // koeficient útlumu za frame
  static const int    hitParticleCount   = 6;
  static const int    deathParticleCount = 14;
  static const double particleSpeed      = 180.0; // px/s
  static const double particleLifetime   = 0.4;   // s

  // ── Dash (nábojový systém) ─────────────────────────────────────────────────
  static const double dashSpeed           = 900.0;  // px/s
  static const double dashDuration        = 0.12;   // s
  static const double dashIframes         = 0.3;    // s (delší než dashDuration)
  static const int    dashMaxCharges      = 3;      // řetězení dashů = plynulý pohyb
  static const double dashChargeRegenTime = 0.7;    // s na obnovu 1 náboje
  static const double dashInputLockout    = 0.08;   // s minimální rozestup dvou dashů
  static const double hitInvulnerability  = 0.5;    // s i-frames po zásahu

  // ── Combo: charge dash (dvojflick) ──────────────────────────────────────────
  static const int    chargeDashCost      = 2;      // náboje
  static const double chargeDashSpeed     = 1080.0; // px/s
  static const double chargeDashDuration  = 0.22;   // s
  static const double chargeDashIframes   = 0.30;   // s
  static const double chargeDashDamage    = 30.0;   // dmg při průjezdu nepřítelem
  static const double chargeDashHitRadius = 46.0;   // px zásahový poloměr při průjezdu

  // ── Combo: juke (flick tam a zpět) ──────────────────────────────────────────
  static const int    jukeCost            = 1;      // náboj
  static const double jukeIframes         = 0.45;   // s neporazitelnost
  static const double jukePulseRadius     = 150.0;  // px dosah odrazové pulzace
  static const int    jukePulseDamage     = 6;      // dmg pulzace okolním nepřátelům

  // ── Primární zbraň ────────────────────────────────────────────────────────
  static const double primaryFireRate     = 2.0;    // výstřelů/s
  static const double primaryRange        = 380.0;  // px, auto-aim radius
  static const double projectileSpeed     = 620.0;  // px/s
  static const double projectileDamage    = 15.0;   // base damage
  static const double projectileLifetime  = 1.2;    // s
  static const Color  projectileColor     = Color(0xFFF1C40F); // žlutá
  static const Color  projectileCritColor = Color(0xFFE74C3C); // červená (hyper krit)

  // ── Neutrofil (druhá postava) ──────────────────────────────────────────────
  // Rychlý a křehký: kouše zblízka, vzplanutí platí zdravím, síť platí ATP.
  static const int    neutrophilMaxHp       = 85;
  static const double neutrophilSpeedMulti  = 1.3;    // × playerSpeed i driftSpeed
  static const double neutrophilSpriteHeight = 62.0;  // px, kulatá buňka: tělo ≈ hitbox
  static const double biteRate              = 4.0;    // kousnutí/s
  static const double biteRange             = 150.0;  // px od středu hráče ke středu cíle
  static const double biteDamage            = 18.0;
  static const double biteFxRadius          = 20.0;   // px
  static const double biteFxLifetime        = 0.15;   // s
  static const Color  biteColor             = Color(0xFF7FF5E6);
  static const int    burstHpCost           = 10;     // vzplanutí; poslední zdraví nevezme
  static const double burstDamage           = 30.0;
  static const double burstRadius           = 210.0;  // px
  static const double burstCooldown         = 1.0;    // s mezi dvěma vzplanutími
  static const double burstFxLifetime       = 0.35;   // s
  static const Color  burstColor            = Color(0xFFFF8A5C);
  static const double netAtpCost            = 35.0;
  static const double netRadius             = 130.0;  // px
  static const double netDuration           = 3.5;    // s, jak dlouho síť drží
  static const double trappedDuration       = 0.3;    // s, síť ho každý snímek obnovuje
  static const Color  netColor              = Color(0xFFB8F4FF);
  static const double heroCardIconSize      = 56.0;   // pt, volba postavy v menu

  // ── Swarmer ───────────────────────────────────────────────────────────────
  static const double swarmerContactInterval = 0.6; // s mezi kontaktními zásahy

  // ── Spawner / Wave ────────────────────────────────────────────────────────
  static const double spawnRadius         = 550.0;  // px od hráče
  static const int    maxActiveEnemies    = 20;
  static const double waveCountdown       = 3.0;    // s před začátkem vlny
  static const double waveClearDelay      = 3.0;    // s po vyčištění vlny
  static const int    waveBaseEnemies     = 3;      // enemies v první místnosti
  static const int    waveEnemiesPerWave  = 2;      // +N za každou další místnost
  static const int    combatWavesPerRoom  = 2;      // vln v místnosti Boj a Elite
  static const int    waveExtraEnemies    = 1;      // +N za každou další vlnu v místnosti
  static const double waveBreak           = 3.0;    // s oddechu mezi vlnami místnosti
  // ── Arena brány ───────────────────────────────────────────────────────────
  static const double gateSize            = 120.0;  // šířka/výška brány

  // Šipka u hráče k nejbližší bráně (po vyčištění místnosti)
  static const double gatePointerDistance = 78.0;   // px od středu hráče
  static const double gatePointerSize     = 15.0;   // px
  static const double gatePointerPulse    = 5.0;    // px, kývání šipky
  static const double gatePointerPulseHz  = 1.2;    // Hz
  static const Color  gatePointerColor    = Color(0xFF2ECC71);

  // ── Návod v první místnosti ───────────────────────────────────────────────
  static const double tutorialMoveSeconds = 0.6;    // s plavání = krok splněn
  static const double tutorialStepTimeout = 12.0;   // s, pak návod pokračuje sám

  // ── Mini-boss ─────────────────────────────────────────────────────────────
  static const double bossOrbitRadius       = 300.0;  // px od středu arény
  static const double bossPhase1OrbitSpeed  = 80.0;   // px/s po obvodu
  static const double bossPhase1FireRate    = 0.8;    // výstřelů/s
  static const double bossPhase2OrbitSpeed  = 170.0;  // px/s
  static const double bossPhase2FireRate    = 1.8;    // výstřelů/s (burst 3×)
  static const double bossFeverTrigger      = 39.5;   // °C → přechod do fáze 2
  static const double bossPhase2HpFraction  = 0.5;    // HP pod 50 % → fáze 2
  static const double bossProjectileSpeed   = 360.0;  // px/s
  static const double bossProjectileRadius  = 10.0;   // px
  static const double bossProjectileDamage  = 12.0;   // HP
  static const double bossProjectileLife    = 2.0;    // s
  static const double bossPhase2Spread      = 0.35;   // rad, úhel burstu

  // ── Místnosti / přechody ──────────────────────────────────────────────────
  static const double transitionFadeDuration = 0.5;   // s (černá obrazovka)
  static const double gateDetectDepth        = 80.0;  // px detekce vstupu do brány
  static const double eliteEnemyMultiplier   = 1.5;   // počet swarmers × 1.5
  static const int    treasureHealAmount     = 25;    // HP bonus v treasure místnosti
  static const double roomCardIconSize       = 64.0;  // pt, ilustrace na kartě dveří

  // ── ATP / Special ability ────────────────────────────────────────────────
  static const double atpMax             = 100.0;
  static const double atpRegen           = 3.0;   // /s (hlavní zdroj = dropy z killů)
  static const double atpSpecialCost     = 35.0;
  static const double specialDamage      = 40.0;
  static const double specialSpeed       = 800.0;  // px/s
  static const double specialRadius      = 9.0;    // px
  static const double specialLifetime    = 1.4;    // s
  static const int    specialBurstCount  = 3;
  static const double specialBurstSpread = 0.30;   // rad, celkový úhel fanu
  // Combo: radiální nova (kruhové gesto) — 360° výstřel, stojí ATP
  static const int    aoeNovaCount       = 12;     // projektily rovnoměrně po kruhu

  // ── Horečka ───────────────────────────────────────────────────────────────
  static const double feverMin                  = 36.5;
  static const double feverMax                  = 42.0;
  static const double feverFebrilStart          = 38.0;
  static const double feverHyperStart           = 40.0;
  static const double feverCriticalStart        = 41.5;
  static const double feverCriticalKillDelay    = 3.0;  // s kumulativně nad kritickou
  static const double feverRisePerHit           = 0.3;
  static const double feverRisePerAbility       = 0.15;
  static const double feverRisePassivePerEnemy  = 0.02; // /s
  static const double feverDecayBaseline        = 0.1;  // /s
  static const double feverDecayRoomClear       = 0.4;  // /s bonus
  static const double feverAtkSpeedMin          = 1.0;
  static const double feverAtkSpeedMax          = 1.25;
  static const double feverHpDrainHyper         = 2.0;  // HP/s od hyper zóny výš
  // Ofenzivní bonusy horečky (CombatResolver)
  static const double feverDamageMulti          = 1.1;  // febrilní+ zóna: ×dmg
  static const double feverCritMulti            = 1.5;  // hyper zóna: krit ×dmg
  static const double feverRisePerInflammatoryHit = 0.15; // °C za inflammatory zásah
  static const double feverRisePerThermalHit      = 0.25; // °C za thermal zásah

  // ── Pickupy (ATP dropy z killů) ───────────────────────────────────────────
  static const double pickupRadius       = 9.0;    // px vizuál/kolize
  static const double pickupMagnetRadius = 140.0;  // px, odsud drift k hráči
  static const double pickupMagnetSpeed  = 420.0;  // px/s
  static const double pickupLifetime     = 8.0;    // s do despawnu
  static const Color  pickupColor        = Color(0xFFF5D76E); // zlatavá (ATP)

  // ── Upgrady (receptory / cytokiny) ────────────────────────────────────────
  static const int    upgradeChoicesOffered     = 3;    // karty v nabídce
  static const double opsonizedDamageTakenMulti = 1.25; // cíl bere +25 % dmg
  static const double opsonizedDuration         = 4.0;  // s
  static const double slowedSpeedMulti          = 0.6;  // −40 % rychlost
  static const double slowedDuration            = 2.0;  // s
  static const double pyrogenDamageMulti        = 1.2;  // +20 % dmg…
  static const double pyrogenFeverPerShot       = 0.03; // …ale +°C za výstřel
  static const double tregDecayBonus            = 0.15; // /s decay horečky navíc
  static const double mitochondrieCostMulti     = 0.7;  // ATP cost specialu −30 %
  static const double cytotoxinDamageMulti      = 1.25; // +25 % base dmg projektilu
  static const int    membranaExtraDashCharges  = 1;    // +1 max dash náboj
  static const double interferonFireRateMulti   = 1.2;  // +20 % kadence základního útoku
  static const double chemotaxeMagnetMulti      = 1.75; // +75 % dosah sběru ATP
  static const double neutralizaceDamageMulti   = 0.8;  // −20 % poškození ze zásahů
  static const int    hojeniHealPerWave         = 8;    // HP za každou vyčištěnou vlnu
  static const double nadphPulseMulti           = 3.0;  // +200 % poškození pulzu (juke)
  static const Color  opsonizedRingColor        = Color(0xFFF1C40F); // žlutý ring
  static const double upgradeCardIconSize       = 72.0; // pt, ilustrace na kartě
  static const double overlayScreenMargin       = 12.0; // pt, dialog se zmenší, nepřeteče

  // ── Meta-progrese (paměťové buňky, vakcinace) ─────────────────────────────
  static const int    memoryCellsPerRoom     = 1;    // buňky za vyčištěnou místnost
  static const int    memoryCellsWinBonus    = 5;    // bonus za výhru runu
  static const int    memoryHpPerCell        = 2;    // +max HP za buňku
  static const int    memoryHpCap            = 30;   // strop bonusu HP
  static const double vaccinationDamageBonus = 1.15; // ×dmg proti typu, který tě zabil

  // ── Biomy (domain/biome.dart) ─────────────────────────────────────────────
  static const Color  epitheliumGround = Color(0xFF0D1F0D);
  static const Color  epitheliumBorder = Color(0xFF2ECC71);
  static const Color  lungGround       = Color(0xFF12142B);
  static const Color  lungBorder       = Color(0xFF8E9BFF);
  static const Color  lungTint         = Color(0xFF8088F0); // odstín textury arény
  // Podíl virů mezi malými nepřáteli: v první místnosti jen viry, pak se
  // k chřipce přidají bakterie.
  static const List<double> lungVirusShare = [1.0, 0.6];
  static const int    lungHostCells          = 2;     // zdravých buněk na začátku vlny
  static const double hostCellRadius         = 30.0;  // px
  static const double hostCellSpawnMin       = 220.0; // px od hráče
  static const double hostCellSpawnMax       = 380.0; // px, na dostřel makrofága
  static const Color  hostCellColor          = Color(0xFFA9B8FF);
  static const Color  infectedCellColor      = Color(0xFFFF5A5A);
  static const double infectedCellBurstTime  = 5.0;   // s do prasknutí
  static const int    infectedCellBurstCount = 2;     // virů z jedné buňky
  static const double infectedCellVirusHeight = 26.0; // px
  static const double virusSpriteHeight      = 34.0;  // px
  static const double biomeCardIconSize      = 32.0;  // pt, volba biomu v menu

  // ── Boss: chřipkový virus ─────────────────────────────────────────────────
  static const double fluBossSpriteHeight    = 104.0; // px
  static const double fluFirstDrift          = 1.0;   // s po objevení
  static const double fluDriftInterval       = 3.0;   // s mezi změnami povrchu
  static const double fluPhase2DriftInterval = 2.4;   // s
  static const double fluDisguiseDuration    = 1.0;   // s po změně skoro nezranitelný
  static const double fluDisguiseDamageMulti = 0.25;
  static const double fluDisguiseOpacity     = 0.55;
  static const double fluPhase2SpeedMulti    = 1.4;
  static const double fluDriftRingRadius     = 120.0; // px, jen vizuál
  static const double fluShockRadius         = 125.0; // px, výboj na konci změny povrchu
  static const double fluShockDamage         = 22.0;  // HP; včas ucouvnout nebo uhnout
  static const int    fluRingCount           = 18;    // částic v kruhu
  static const double fluRingEchoDelay       = 0.5;   // s, druhý kruh ve fázi 2 jde do mezer
  static const double fluRingSpeed           = 320.0; // px/s
  static const int    fluBudCount            = 3;     // virů z povrchu ve fázi 2
  static const int    fluMaxViruses          = 6;     // víc jich boss naráz nemá
  static const List<Color> fluCoatColors = [
    Color(0xFFFFFFFF), Color(0xFFFFC46B), Color(0xFFB98CFF), Color(0xFF7FE0C8),
  ];

  // ── Audio ─────────────────────────────────────────────────────────────────
  static const double sfxMasterVolume = 0.5;  // 0..1
  static const double sfxMinInterval  = 0.06; // s mezi přehráním téhož sfx

  // ── Tank (druhý archetyp) ─────────────────────────────────────────────────
  static const double tankContactInterval = 0.8;  // s mezi kontaktními zásahy
  static const int    tankStartDifficulty = 1;    // od které místnosti se objeví
  static const int    tankMaxPerWave      = 3;
  static const int    tankSwarmerWeight   = 2;    // 1 tank ubere N swarmer slotů

  // ── Kniha: redakční limity (05-kniha/03-redakcni-standard.md §9) ──────────
  // Hlavní text = odstavce a ### mimo boxy; placeholder {{…}} = 1 slovo.
  static const int bookWordsPerPageMax      = 80;
  static const int bookChapterWordsMin      = 250;
  static const int bookChapterWordsMax      = 450;
  static const int bookBoxWordsMax          = 60;
  static const int bookPagesMin             = 4;
  static const int bookPagesMax             = 7;
  static const int bookSentenceWordsMax     = 20;  // jen varování
  static const int bookParagraphsPerPageMax = 4;
  static const int bookTitleCharsMax        = 40;
  static const int bookQuizQuestions        = 3;
  static const int bookQuizAnswers          = 3;
  static const int bookQuizWhyWordsMax      = 25;
  static const int bookZvedaveMax           = 2;   // boxů „Pro zvědavé" v kapitole
  static const int bookIconsPerRowMax       = 4;   // ikon v jedné řadě `![…](icon:…)`

  // ── Kniha: čtečka (K2) ────────────────────────────────────────────────────
  static const List<double> bookFontScales = [1.0, 1.2, 1.4]; // A / A / A
  static const double bookBodySize        = 18.0;  // sp, min. 16 (přístupnost)
  static const double bookHeadingSize     = 30.0;
  static const double bookListTitleSize   = 22.0;
  static const double bookBoxTitleSize    = 15.0;
  static const double bookBarTitleSize    = 16.0;
  static const double bookCoverTitleSize  = 26.0;
  static const double bookMaxContentWidth = 560.0; // px, tablet: sloupec uprostřed
  static const double bookPagePadding     = 20.0;
  static const double bookTapTargetMin    = 44.0;  // px
  static const double bookDotSize         = 8.0;
  static const double bookBoxRadius       = 14.0;
  static const double bookBackdropAlpha   = 0.94;  // kniha „svítí" nad hrou
  static const double bookBoxFillAlpha    = 0.30;
  static const double bookPlaceholderAlpha = 0.35;
  static const int    bookImageCacheWidth = 768;   // hero; schéma 512 (K4)
  static const double bookImageAspect     = 16 / 10;
  static const double bookIconSize        = 96.0;  // px, ikona buňky v kapitole
  static const double bookGlossaryIconSize = 72.0; // px, ikona v bublině slovníčku
  static const int    bookPageTurnMs      = 280;
  static const int    bookAssetsBudgetBytes = 12 * 1024 * 1024; // assets/book ≤ 12 MB (F7, K4)
  static const double bookToastSeconds    = 2.0;   // „Nová stránka v knize"
  static const double bookToastTextSize   = 15.0;
  static const double bookStampSize       = 12.0;  // razítko „POTKÁNO"

  // ── Kniha: zvuk (K6, ADR 0005) ────────────────────────────────────────────
  static const double bookAmbientVolume   = 0.35;  // 0..1, pod sfxMasterVolume
  static const int    bookAmbientFadeMs   = 600;   // fade-in i fade-out
  static const int    bookAmbientFadeSteps = 12;
  static const bool   bookNarrationEnabled = false; // narace = fáze 2 (OQ-3)

  // ── Kniha: kvíz a slovníček (K7) ─────────────────────────────────────────
  static const double bookGlossaryBarrierAlpha = 0.5;
  static const double bookQuizAnswerRadius     = 12.0;
  static const double bookQuizAnswerFillAlpha  = 0.25;
}
