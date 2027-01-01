import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/lore.dart';
import '../../game/components/swim_sprite.dart';
import '../../game/immuno_game.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/lore_l10n.dart';
import '../../shop/packs.dart';
import '../../shop/shop.dart';
import 'game_button.dart';

/// Balíček, jehož okno je v menu otevřené.
final openPackProvider =
    NotifierProvider<OpenPack, Pack?>(OpenPack.new);

class OpenPack extends Notifier<Pack?> {
  @override
  Pack? build() => null;

  /// Klepnutí na zamčenou kartu; jinudy se okno neotevírá.
  void open(Pack pack) {
    ref.read(shopProvider.notifier)
      ..lockedTapped(pack)
      ..clearMessage();
    state = pack;
  }

  void close() => state = null;
}

/// Okno nad menu. Není to dialog Navigatoru: ten by ležel mimo strom hry
/// a její providery by ho překreslovaly uprostřed buildu.
class PackSheetLayer extends ConsumerWidget {
  const PackSheetLayer({super.key, required this.game});

  final ImmunoGame game;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pack = ref.watch(openPackProvider);
    if (pack == null) return const SizedBox.shrink();
    void close() => ref.read(openPackProvider.notifier).close();
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (_, _) => close(),
      child: Stack(
        children: [
          ModalBarrier(color: Colors.black54, onDismiss: close),
          SafeArea(
            child: Center(
              child: PackSheet(
                pack:       pack,
                onClose:    close,
                onUnlocked: () {
                  if (pack.hero  case final id?) game.selectHero(id);
                  if (pack.biome case final id?) game.selectBiome(id);
                  close();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Zamčený balíček: co hráč dostane, cena, obnovení a Ol1n Pass.
class PackSheet extends ConsumerWidget {
  const PackSheet({
    super.key,
    required this.pack,
    required this.onUnlocked,
    required this.onClose,
  });

  final Pack         pack;

  /// Balíček se odemkl: nákup, obnovení nebo Pass.
  final VoidCallback onUnlocked;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(shopProvider.select((s) => s.owns(pack)), (_, owned) {
      if (owned) onUnlocked();
    });
    final shop  = ref.watch(shopProvider);
    final l10n  = AppLocalizations.of(context);
    final busy  = shop.phase == ShopPhase.busy;
    final price = shop.prices[pack];
    final entry = lore.byRef((pack.hero ?? pack.biome)!);
    final icon  = pack.hero != null
        ? GameIcons.hero(pack.hero!)
        : GameIcons.biome(pack.biome!);
    final message = switch (shop.phase) {
      ShopPhase.pending          => l10n.shopPending,
      ShopPhase.failed           => l10n.shopFailed,
      ShopPhase.nothingToRestore => l10n.shopNothing,
      ShopPhase.idle || ShopPhase.busy => null,
    };
    const note = TextStyle(color: Colors.white60, fontSize: 12);

    return Card(
      color:  const Color(0xFF14261A),
      margin: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: CloseButton(color: Colors.white70, onPressed: onClose),
              ),
              Image.asset(
                'assets/images/${GameIcons.path(icon)}',
                width: 88,
                height: 88,
                excludeFromSemantics: true,
              ),
              const SizedBox(height: 8),
              Text(
                entry.name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                    color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                entry.inGame,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 15),
              ),
              const SizedBox(height: 16),
              if (price != null) ...[
                GameButton(
                  label:     l10n.shopBuy(price),
                  color:     Colors.green.shade700,
                  onPressed: busy
                      ? null
                      : () => ref.read(shopProvider.notifier).buy(pack),
                ),
                const SizedBox(height: 4),
                Text(l10n.shopOnce, textAlign: TextAlign.center, style: note),
              ],
              // Výška je stálá, ať okno při nákupu neposkakuje.
              ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 40),
                child: Center(
                  child: busy
                      ? const SizedBox.square(
                          dimension: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : message == null
                          ? null
                          : Semantics(
                              liveRegion: true,
                              child: Text(
                                message,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Color(0xFFF1C40F), fontSize: 14),
                              ),
                            ),
                ),
              ),
              if (shop.passPrice case final passPrice?) ...[
                const Divider(color: Colors.white24, height: 16),
                const Text(
                  'Ol1n Pass',
                  style: TextStyle(
                      color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 4),
                Text(
                  l10n.shopPassInfo,
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
                if (shop.passApps.isNotEmpty)
                  Text(
                    shop.passApps.join(', '),
                    textAlign: TextAlign.center,
                    style: note,
                  ),
                const SizedBox(height: 8),
                GameButton(
                  label:     l10n.shopBuy(passPrice),
                  color:     Colors.teal.shade700,
                  onPressed: busy ? null : ref.read(shopProvider.notifier).buyPass,
                ),
                const SizedBox(height: 4),
                Text(l10n.shopOnce, textAlign: TextAlign.center, style: note),
                const SizedBox(height: 10),
              ],
              GameButton(
                label:     l10n.shopRestore,
                onPressed: busy ? null : ref.read(shopProvider.notifier).restore,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Zámek v rohu karty, kterou jde koupit.
class LockBadge extends StatelessWidget {
  const LockBadge({super.key});

  @override
  Widget build(BuildContext context) => Icon(
        Icons.lock,
        size:  18,
        color: const Color(0xFFF1C40F),
        semanticLabel: AppLocalizations.of(context).shopLocked,
      );
}
