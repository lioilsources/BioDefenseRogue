import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/balance.dart';
import '../../domain/hero.dart';
import '../../domain/lore.dart';
import '../../game/components/swim_sprite.dart';
import '../../game/immuno_game.dart';
import '../../l10n/lore_l10n.dart';
import '../../shop/packs.dart';
import '../../shop/shop.dart';
import '../meta_providers.dart';
import '../unlocks.dart';
import 'pack_sheet.dart';

/// Postavy, které menu ukáže: odemčené a ty, které jdou právě koupit.
final heroChoicesProvider = Provider<List<HeroId>>((ref) {
  final unlocked = ref.watch(heroUnlocksProvider);
  final shop     = ref.watch(shopProvider);
  return [
    for (final id in HeroId.values)
      if (unlocked.contains(id) ||
          switch (Pack.byHero(id)) { final p? => shop.offers(p), null => false })
        id,
  ];
});

/// Volba postavy v menu. Když není z čeho vybírat, nezabere nic.
class HeroPicker extends ConsumerWidget {
  const HeroPicker({super.key, required this.game});

  final ImmunoGame game;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unlocked = ref.watch(heroUnlocksProvider);
    final choices  = ref.watch(heroChoicesProvider);
    if (choices.length < 2) return const SizedBox.shrink();
    final chosen = ref.watch(metaProvider.select((m) => m.hero));
    final active =
        unlocked.contains(chosen) ? chosen : HeroId.macrophage;
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final id in choices)
                _HeroCard(
                  id:       id,
                  selected: id == active,
                  locked:   !unlocked.contains(id),
                  onTap:    unlocked.contains(id)
                      ? () => game.selectHero(id)
                      : () => ref
                          .read(openPackProvider.notifier)
                          .open(Pack.byHero(id)!),
                ),
            ],
          ),
          const SizedBox(height: 8),
          SizedBox(
            width: 320,
            child: Text(
              lore.byRef(active).inGame,
              textAlign: TextAlign.center,
              style: const TextStyle(color: Colors.white70, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.id,
    required this.selected,
    required this.locked,
    required this.onTap,
  });

  final HeroId       id;
  final bool         selected;
  final bool         locked;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final name = lore.byRef(id).name;
    return Semantics(
      button:   true,
      selected: selected,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Material(
          color: Colors.black.withValues(alpha: selected ? 0.55 : 0.25),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
            side: BorderSide(
              color: selected ? const Color(0xFF2ECC71) : Colors.white24,
              width: selected ? 2.5 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: SizedBox(
              width: 124,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Image.asset(
                          'assets/images/${GameIcons.path(GameIcons.hero(id))}',
                          width:  Balance.heroCardIconSize,
                          height: Balance.heroCardIconSize,
                          excludeFromSemantics: true,
                        ),
                        if (locked)
                          const PositionedDirectional(
                              top: 0, end: -14, child: LockBadge()),
                      ],
                    ),
                    const SizedBox(height: 4),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        name,
                        maxLines: 1,
                        style: TextStyle(
                          color: selected ? Colors.white : Colors.white70,
                          fontSize:   15,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
