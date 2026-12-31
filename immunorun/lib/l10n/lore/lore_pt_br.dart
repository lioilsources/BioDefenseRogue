// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable lorePtBr = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonização (IgG)',
    'upgrade.histamin': 'Histamina',
    'upgrade.pyrogen': 'Pirogênio (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitocôndrias',
    'upgrade.membrana': 'Fluidez da membrana',
    'upgrade.cytotoxin': 'Grânulos citotóxicos',
    'upgrade.interferon': 'Interferon gama (IFN-γ)',
    'upgrade.chemotaxe': 'Quimiotaxia',
    'upgrade.neutralizace': 'Neutralização (IgA)',
    'upgrade.hojeni': 'Macrófagos reparadores (M2)',
    'upgrade.nadph': 'NADPH oxidase (ROS)',
    'enemy.swarmer': 'Enxame (cocos)',
    'enemy.tank': 'Biofilme (aglomerado de estafilococos)',
    'enemy.boss': 'Estafilococo dourado (chefe)',
    'enemy.boss.phase2': 'Estafilococo dourado — segunda fase',
    'enemy.virus': 'Vírus da gripe',
    'enemy.boss.flu': 'Vírus da gripe gigante (chefe)',
    'mechanic.infection': 'Célula infectada',
    'status.opsonized': 'Marcado (opsonizado)',
    'status.slowed': 'Lento',
    'status.trapped': 'Preso na rede (NET)',
    'damage.kinetic': 'Dano físico',
    'damage.inflammatory': 'Dano inflamatório',
    'mechanic.fever': 'Febre',
    'fever.normo': 'Temperatura normal',
    'fever.febrile': 'Febre leve',
    'fever.hyper': 'Febre alta',
    'fever.critical': 'Febre crítica',
    'room.combat': 'Combate',
    'room.elite': 'Elite',
    'room.treasure': 'Cura',
    'room.boss': 'Chefe',
    'meta.memoryCells': 'Células de memória',
    'meta.vaccination': 'Vacinação',
    'ability.phagocytosis': 'Fagocitose (ataque básico)',
    'ability.dash': 'Movimento ameboide (investida)',
    'ability.chargeDash': 'Pseudópodes (investida carregada)',
    'ability.oxidativeBurst': 'Explosão oxidativa (ROS)',
    'ability.lysozymeBurst': 'Rajada de lisozima',
    'hero.macrophage': 'Macrófago',
    'hero.neutrophil': 'Neutrófilo',
    'ability.bite': 'Mordida (neutrófilo)',
    'ability.neutrophilBurst': 'Explosão em troca de vida (neutrófilo)',
    'ability.net': 'Rede de DNA (NET)',
    'biome.epithelium': 'Pele',
    'biome.lung': 'Pulmões',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Cores falsas (MEV)',
  },
  inGame: {
    'upgrade.opsonin':
        'Os acertos marcam o alvo — ele sofre {{balance.opsonizedDamageTakenMulti|pctDelta}} de dano por {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Os acertos deixam o alvo {{balance.slowedSpeedMulti|pctLess}} mais lento por {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} de dano, mas cada tiro aumenta a febre.',
    'upgrade.treg':
        'A febre cai {{balance.tregDecayBonus|degC}}/s mais rápido.',
    'upgrade.mitochondrie':
        'O ataque especial custa {{balance.mitochondrieCostMulti|pctLess}} menos ATP.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} carga máxima de investida.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} de dano base dos projéteis.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} de velocidade do ataque básico.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} de alcance de onde o ATP vem até você.',
    'upgrade.neutralizace':
        'Os golpes ferem você {{balance.neutralizaceDamageMulti|pctLess}} menos.',
    'upgrade.hojeni':
        'Cada onda vencida devolve {{balance.hojeniHealPerWave|int}} de vida.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} de dano do pulso da explosão oxidativa.',
    'hero.macrophage':
        'Resistente, ataca de longe. Círculo: rajada por ATP. Deslize de ida e volta: repulsão.',
    'hero.neutrophil':
        'Rápido e frágil, morde de perto. Círculo: explosão que custa vida. Deslize de ida e volta: rede.',
    'biome.epithelium':
        'Uma ferida na pele cheia de bactérias.',
    'biome.lung':
        'A gripe se multiplica dentro das células. Destrua-as antes que estourem.',
  },
);
