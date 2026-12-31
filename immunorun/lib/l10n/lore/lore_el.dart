// Překlad pojmů registru z češtiny (lib/domain/lore.dart). Generováno ze
// zdroje překladů; ruční úpravy jsou v pořádku, klíče = id záznamů.

import 'lore_tables.dart';

const LoreTable loreEl = LoreTable(
  names: {
    'upgrade.opsonin': 'Οψωνοποίηση (IgG)',
    'upgrade.histamin': 'Ισταμίνη',
    'upgrade.pyrogen': 'Πυρετογόνο (IL-6)',
    'upgrade.treg': 'Treg (IL-10)',
    'upgrade.mitochondrie': 'Μιτοχόνδρια',
    'upgrade.membrana': 'Ρευστότητα μεμβράνης',
    'upgrade.cytotoxin': 'Κυτταροτοξικά κοκκία',
    'upgrade.interferon': 'Ιντερφερόνη γάμμα (IFN-γ)',
    'upgrade.chemotaxe': 'Χημειοταξία',
    'upgrade.neutralizace': 'Εξουδετέρωση (IgA)',
    'upgrade.hojeni': 'Επουλωτικά μακροφάγα (M2)',
    'upgrade.nadph': 'Οξειδάση NADPH (ROS)',
    'enemy.swarmer': 'Σμήνος (κόκκοι)',
    'enemy.tank': 'Βιοφίλμ (σωρός σταφυλόκοκκων)',
    'enemy.boss': 'Χρυσίζων σταφυλόκοκκος (αρχηγός)',
    'enemy.boss.phase2': 'Χρυσίζων σταφυλόκοκκος — δεύτερη φάση',
    'enemy.virus': 'Ιός της γρίπης',
    'enemy.boss.flu': 'Γιγάντιος ιός της γρίπης (boss)',
    'mechanic.infection': 'Μολυσμένο κύτταρο',
    'status.opsonized': 'Σημαδεμένος (οψωνοποιημένος)',
    'status.slowed': 'Επιβραδυμένος',
    'status.trapped': 'Παγιδευμένος στο δίχτυ (NET)',
    'damage.kinetic': 'Σωματική ζημιά',
    'damage.inflammatory': 'Φλεγμονώδης ζημιά',
    'mechanic.fever': 'Πυρετός',
    'fever.normo': 'Φυσιολογική θερμοκρασία',
    'fever.febrile': 'Ήπιος πυρετός',
    'fever.hyper': 'Υψηλός πυρετός',
    'fever.critical': 'Κρίσιμος πυρετός',
    'room.combat': 'Μάχη',
    'room.elite': 'Ελίτ',
    'room.treasure': 'Θεραπεία',
    'room.boss': 'Αρχηγός',
    'meta.memoryCells': 'Κύτταρα μνήμης',
    'meta.vaccination': 'Εμβολιασμός',
    'ability.phagocytosis': 'Φαγοκυττάρωση (βασική επίθεση)',
    'ability.dash': 'Αμοιβαδοειδής κίνηση (εφόρμηση)',
    'ability.chargeDash': 'Ψευδοπόδια (φορτισμένη εφόρμηση)',
    'ability.oxidativeBurst': 'Οξειδωτική έκρηξη (ROS)',
    'ability.lysozymeBurst': 'Ριπή λυσοζύμης',
    'hero.macrophage': 'Μακροφάγο',
    'hero.neutrophil': 'Ουδετερόφιλο',
    'ability.bite': 'Δάγκωμα (ουδετερόφιλο)',
    'ability.neutrophilBurst': 'Έκρηξη με κόστος ζωής (ουδετερόφιλο)',
    'ability.net': 'Δίχτυ DNA (NET)',
    'biome.epithelium': 'Δέρμα',
    'biome.lung': 'Πνεύμονες',
    'resource.atp': 'ATP',
    'mechanic.microscope': 'Ψευδοχρώματα (SEM)',
  },
  inGame: {
    'upgrade.opsonin':
        'Τα χτυπήματα σημαδεύουν τον στόχο — δέχεται {{balance.opsonizedDamageTakenMulti|pctDelta}} ζημιά για {{balance.opsonizedDuration|s}}.',
    'upgrade.histamin':
        'Τα χτυπήματα επιβραδύνουν τον στόχο κατά {{balance.slowedSpeedMulti|pctLess}} για {{balance.slowedDuration|s}}.',
    'upgrade.pyrogen':
        '{{balance.pyrogenDamageMulti|pctDelta}} ζημιά, αλλά κάθε βολή ανεβάζει τον πυρετό.',
    'upgrade.treg':
        'Ο πυρετός πέφτει {{balance.tregDecayBonus|degC}}/s γρηγορότερα.',
    'upgrade.mitochondrie':
        'Η ειδική επίθεση κοστίζει {{balance.mitochondrieCostMulti|pctLess}} λιγότερο ATP.',
    'upgrade.membrana':
        '+{{balance.membranaExtraDashCharges|int}} μέγιστο φορτίο εφόρμησης.',
    'upgrade.cytotoxin':
        '{{balance.cytotoxinDamageMulti|pctDelta}} βασική ζημιά βλημάτων.',
    'upgrade.interferon':
        '{{balance.interferonFireRateMulti|pctDelta}} ταχύτητα βασικής επίθεσης.',
    'upgrade.chemotaxe':
        '{{balance.chemotaxeMagnetMulti|pctDelta}} εμβέλεια από την οποία έρχεται το ATP σε εσένα.',
    'upgrade.neutralizace':
        'Τα χτυπήματα σε πληγώνουν {{balance.neutralizaceDamageMulti|pctLess}} λιγότερο.',
    'upgrade.hojeni':
        'Κάθε κύμα που καθαρίζεις σου δίνει {{balance.hojeniHealPerWave|int}} ζωή.',
    'upgrade.nadph':
        '{{balance.nadphPulseMulti|pctDelta}} ζημιά από τον παλμό της οξειδωτικής έκρηξης.',
    'hero.macrophage':
        'Ανθεκτικό, επιτίθεται από μακριά. Κύκλος: ομοβροντία με ATP. Τίναγμα μπρος πίσω: απώθηση.',
    'hero.neutrophil':
        'Γρήγορο και εύθραυστο, δαγκώνει από κοντά. Κύκλος: έκρηξη με κόστος ζωής. Τίναγμα μπρος πίσω: δίχτυ.',
    'biome.epithelium':
        'Μια πληγή στο δέρμα γεμάτη βακτήρια.',
    'biome.lung':
        'Η γρίπη πολλαπλασιάζεται μέσα στα κύτταρα. Κατάστρεψέ τα πριν σκάσουν.',
  },
);
