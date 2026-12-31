// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable lorePt = LoreTable(
  names: {
    'upgrade.opsonin': 'Opsonização (IgG)',
    'upgrade.histamin': 'Histamina',
    'upgrade.pyrogen': 'Pirogénio (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Mitocôndrias',
    'upgrade.membrana': 'Fluidez da membrana',
    'upgrade.cytotoxin': 'Grânulos citotóxicos',
    'upgrade.interferon': 'Interferão gama (IFN-γ)',
    'upgrade.chemotaxe': 'Quimiotaxia',
    'upgrade.neutralizace': 'Neutralização (IgA)',
    'upgrade.hojeni': 'Macrófagos reparadores (M2)',
    'upgrade.nadph': 'NADPH oxidase (ROS)',
    'enemy.swarmer': 'Enxame (cocos)',
    'enemy.tank': 'Biofilme (aglomerado de estafilococos)',
    'enemy.boss': 'Estafilococo dourado (chefe)',
    'enemy.boss.phase2': 'Estafilococo dourado — segunda fase',
    'enemy.virus': 'Vírus da gripe',
    'enemy.boss.flu': 'Vírus da gripe gigante (boss)',
    'mechanic.infection': 'Célula infetada',
    'status.opsonized': 'Marcado (opsonizado)',
    'status.slowed': 'Abrandado',
    'status.trapped': 'Preso na rede (NET)',
    'damage.kinetic': 'Dano físico',
    'damage.inflammatory': 'Dano inflamatório',
    'mechanic.fever': 'Febre',
    'fever.normo': 'Temperatura normal',
    'fever.febrile': 'Febre ligeira',
    'fever.hyper': 'Febre alta',
    'fever.critical': 'Febre crítica',
    'room.combat': 'Combate',
    'room.elite': 'Elite',
    'room.treasure': 'Cura',
    'room.boss': 'Chefe',
    'meta.memoryCells': 'Células de memória',
    'meta.vaccination': 'Vacinação',
    'ability.phagocytosis': 'Fagocitose (ataque básico)',
    'ability.dash': 'Movimento amiboide (investida)',
    'ability.chargeDash': 'Pseudópodes (investida carregada)',
    'ability.oxidativeBurst': 'Explosão oxidativa (ROS)',
    'ability.lysozymeBurst': 'Rajada de lisozima',
    'hero.macrophage': 'Macrófago',
    'hero.neutrophil': 'Neutrófilo',
    'ability.bite': 'Mordida (neutrófilo)',
    'ability.neutrophilBurst': 'Explosão a troco de vida (neutrófilo)',
    'ability.net': 'Rede de ADN (NET)',
    'biome.epithelium': 'Pele',
    'biome.lung': 'Pulmões',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Cores falsas (MEV)',
  },
  inGame: {
    'upgrade.opsonin':
        'Os golpes marcam o alvo — sofre {{balance.opsonizedDamageTakenMulti|pctDelta}} de dano durante {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Os golpes abrandam o alvo em {{balance.slowedSpeedMulti|pctLess}} durante {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} de dano, mas cada disparo aumenta a febre.',
    'upgrade.treg':
        'A febre desce {{balance.tregDecayBonus|degC}}/s mais depressa.',
    'upgrade.mitochondrie':
        'O ataque especial custa menos {{balance.mitochondrieCostMulti|pctLess}} de ATP.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} carga máxima de investida.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} de dano base dos projéteis.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} de velocidade do ataque básico.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} de alcance de onde o ATP vem até ti.',
    'upgrade.neutralizace':
        'Os golpes ferem-te menos {{balance.neutralizaceDamageMulti|pctLess}}.',
    'upgrade.hojeni':
        'Cada vaga vencida devolve-te {{balance.hojeniHealPerWave|int}} de vida.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} de dano do pulso da explosão oxidativa.',
    'hero.macrophage':
        'Resistente, ataca à distância. Círculo: salva por ATP. Deslize de ida e volta: repulsão.',
    'hero.neutrophil':
        'Rápido e frágil, morde de perto. Círculo: explosão que custa vida. Deslize de ida e volta: rede.',
    'biome.epithelium':
        'Uma ferida na pele cheia de bactérias.',
    'biome.lung':
        'A gripe multiplica-se dentro das células. Destrói-as antes que rebentem.',
  },
);
