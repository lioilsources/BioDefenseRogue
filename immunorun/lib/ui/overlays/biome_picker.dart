import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/balance.dart';
import '../../domain/biome.dart';
import '../../domain/lore.dart';
import '../../game/components/swim_sprite.dart';
import '../../game/immuno_game.dart';
import '../../l10n/lore_l10n.dart';
import '../meta_providers.dart';
import '../unlocks.dart';

/// Volba prostředí v menu, nižší než volba postavy (HeroPicker) nad ní.
/// Dokud je odemčená jen kůže, nezabere nic.
class BiomePicker extends ConsumerWidget {
  const BiomePicker({super.key, required this.game});

  final ImmunoGame game;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final unlocked = ref.watch(biomeUnlocksProvider);
    if (unlocked.length < 2) return const SizedBox.shrink();
    final chosen = ref.watch(metaProvider.select((m) => m.biome));
    final active = unlocked.contains(chosen) ? chosen : BiomeId.epithelium;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final id in BiomeId.values)
                if (unlocked.contains(id))
                  _BiomeCard(
                    id:       id,
                    selected: id == active,
                    onTap:    () => game.selectBiome(id),
                  ),
            ],
          ),
          const SizedBox(height: 6),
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

class _BiomeCard extends StatelessWidget {
  const _BiomeCard({
    required this.id,
    required this.selected,
    required this.onTap,
  });

  final BiomeId      id;
  final bool         selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
        button:   true,
        selected: selected,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Material(
            color: Colors.black.withValues(alpha: selected ? 0.55 : 0.25),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: BorderSide(
                color: selected ? biomeDef(id).border : Colors.white24,
                width: selected ? 2.5 : 1,
              ),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onTap,
              child: SizedBox(
                width:  124,
                height: 46,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/images/${GameIcons.path(GameIcons.biome(id))}',
                        width:  Balance.biomeCardIconSize,
                        height: Balance.biomeCardIconSize,
                        excludeFromSemantics: true,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            lore.byRef(id).name,
                            maxLines: 1,
                            style: TextStyle(
                              color: selected ? Colors.white : Colors.white70,
                              fontSize:   15,
                              fontWeight: FontWeight.w700,
                            ),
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
