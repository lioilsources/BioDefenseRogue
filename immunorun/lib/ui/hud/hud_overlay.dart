import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config/balance.dart';
import '../../domain/hero.dart';
import '../../domain/lore.dart';
import '../../game/systems/fever_controller.dart';
import '../../game/systems/tutorial_controller.dart';
import '../../game/systems/wave_controller.dart';
import '../../l10n/app_localizations.dart';
import '../../l10n/lore_l10n.dart';
import 'thermometer.dart';
import 'tutorial_hint.dart';

class FeverNotifier extends Notifier<FeverSnapshot> {
  @override
  FeverSnapshot build() => FeverSnapshot(
        tempC:         Balance.feverMin,
        normalized:    0.0,
        zone:          FeverZone.normal,
        atkSpeedMulti: Balance.feverAtkSpeedMin,
      );

  void setSnapshot(FeverSnapshot snap) => state = snap;
}

final feverProvider =
    NotifierProvider<FeverNotifier, FeverSnapshot>(FeverNotifier.new);

class PlayerHpNotifier extends Notifier<double> {
  @override
  double build() => 1.0;
  void set(double v) => state = v;
}

final playerHpProvider =
    NotifierProvider<PlayerHpNotifier, double>(PlayerHpNotifier.new);

class WaveNotifier extends Notifier<WaveSnapshot> {
  @override
  WaveSnapshot build() => const WaveSnapshot(
        wave:          0,
        phase:         WavePhase.countdown,
        timeRemaining: Balance.waveCountdown,
      );
  void set(WaveSnapshot s) => state = s;
}

final waveProvider =
    NotifierProvider<WaveNotifier, WaveSnapshot>(WaveNotifier.new);

class AtpNotifier extends Notifier<double> {
  @override
  double build() => 1.0;
  void set(double norm) => state = norm.clamp(0.0, 1.0);
}

final atpProvider = NotifierProvider<AtpNotifier, double>(AtpNotifier.new);

/// Krok návodu, který se má ukázat; null = nic.
class TutorialNotifier extends Notifier<TutorialStep?> {
  @override
  TutorialStep? build() => null;
  void set(TutorialStep? s) => state = s;
}

final tutorialProvider =
    NotifierProvider<TutorialNotifier, TutorialStep?>(TutorialNotifier.new);

class HudOverlay extends ConsumerWidget {
  const HudOverlay({
    super.key,
    this.hero = HeroId.macrophage,
    this.onPause,
    this.onFeverInfo,
  });

  /// Postava runu: kruh a švih tam a zpět návod popisuje podle ní.
  final HeroId hero;

  /// Callback pauzy (tlačítko ⏸ vpravo nahoře, vlevo od teploměru).
  final VoidCallback? onPause;

  /// Dlouhý stisk teploměru → kapitola o horečce (zóna, ve které jsi).
  final void Function(FeverZone zone)? onFeverInfo;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final fever = ref.watch(feverProvider);
    final hp    = ref.watch(playerHpProvider);
    final wave  = ref.watch(waveProvider);
    final atp   = ref.watch(atpProvider);
    final hint  = ref.watch(tutorialProvider);

    return Stack(
      children: [
        Positioned.fill(
          child: _FeverVignette(normalized: fever.normalized, zone: fever.zone),
        ),
        SafeArea(
          child: Stack(
            children: [
              PositionedDirectional(
                end: 16,
                top: 6,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (onPause != null)
                      IconButton(
                        icon: const Icon(Icons.pause_circle_outline,
                            color: Colors.white70, size: 30),
                        onPressed: onPause,
                      ),
                    Padding(
                      padding: const EdgeInsets.only(top: 10),
                      child: GestureDetector(
                        onLongPress: onFeverInfo == null
                            ? null
                            : () => onFeverInfo!(fever.zone),
                        child: Thermometer(snapshot: fever),
                      ),
                    ),
                  ],
                ),
              ),
              PositionedDirectional(start: 16, top: 16, child: _HpBar(normalized: hp)),
              PositionedDirectional(start: 16, top: 52, child: _AtpBar(normalized: atp)),
              // Pod ukazateli: dlouhý text („VYČIŠTĚNO!“) by se s nimi na
              // úzkém telefonu překryl. Během gest návodu odpočet stojí.
              if (hint == null || hint == TutorialStep.gate)
                Positioned(
                  top:   84,
                  left:  48,
                  right: 48,
                  child: Center(child: _WaveIndicator(snapshot: wave)),
                ),
              if (hint != null)
                Positioned(
                  left:   24,
                  right:  24,
                  bottom: 72, // nad tečkami dashů
                  child: Center(child: TutorialHint(step: hint, hero: heroDef(hero))),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ── Fever vignette ────────────────────────────────────────────────────────

class _FeverVignette extends StatelessWidget {
  const _FeverVignette({required this.normalized, required this.zone});
  final double    normalized;
  final FeverZone zone;

  @override
  Widget build(BuildContext context) {
    if (normalized < 0.05) return const SizedBox.shrink();
    return IgnorePointer(
      child: CustomPaint(
        painter: _VignettePainter(normalized, zone),
        size:    Size.infinite,
      ),
    );
  }
}

class _VignettePainter extends CustomPainter {
  _VignettePainter(this.n, this.zone);
  final double    n;
  final FeverZone zone;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.longestSide * 0.85;

    Color edge;
    if (n < 0.3) {
      edge = Color.lerp(
          const Color(0x00F4D03F), const Color(0x55F4D03F), n / 0.3)!;
    } else if (n < 0.7) {
      edge = Color.lerp(
          const Color(0x55F4D03F), const Color(0x99E67E22), (n - 0.3) / 0.4)!;
    } else {
      edge = Color.lerp(
          const Color(0x99E67E22), const Color(0xCCE74C3C), (n - 0.7) / 0.3)!;
    }

    final paint = Paint()
      ..shader = RadialGradient(
        colors: [Colors.transparent, edge],
        stops:  const [0.35, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawRect(Offset.zero & size, paint);
  }

  @override
  bool shouldRepaint(_VignettePainter old) => n != old.n;
}

// ── Wave indicator ────────────────────────────────────────────────────────

class _WaveIndicator extends StatelessWidget {
  const _WaveIndicator({required this.snapshot});
  final WaveSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final String label;
    final Color  color;

    switch (snapshot.phase) {
      case WavePhase.countdown:
        final secs = snapshot.timeRemaining.ceil();
        label = snapshot.wave == 0
            ? l10n.hudStartingIn(secs)
            : l10n.hudWaveIn(snapshot.wave + 1, secs);
        color = const Color(0xFF2ECC71);
      case WavePhase.active:
        label = l10n.hudWave(snapshot.waves > 1
            ? '${snapshot.wave}/${snapshot.waves}'
            : '${snapshot.wave}');
        color = const Color(0xFFE74C3C);
      case WavePhase.cleared:
        label = l10n.hudWaveCleared(snapshot.wave);
        color = const Color(0xFF2ECC71);
    }

    return Container(
      margin:  const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color:        Colors.black54,
        borderRadius: BorderRadius.circular(20),
        border:       Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Text(
        label,
        style: TextStyle(
          color:      color,
          fontSize:   14,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.5,
          shadows: const [Shadow(blurRadius: 4, color: Colors.black)],
        ),
      ),
    );
  }
}

class _AtpBar extends StatelessWidget {
  const _AtpBar({required this.normalized});
  final double normalized;

  static bool get _hasKeyboard =>
      kIsWeb ||
      (defaultTargetPlatform != TargetPlatform.iOS &&
          defaultTargetPlatform != TargetPlatform.android);

  @override
  Widget build(BuildContext context) {
    final ready = normalized >= (Balance.atpSpecialCost / Balance.atpMax);
    final color = ready
        ? const Color(0xFF3498DB)
        : const Color(0xFF1A5276);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          // Klávesa jen tam, kde nějaká je.
          _hasKeyboard
              ? '${lore.byId('resource.atp').name}  [E]'
              : lore.byId('resource.atp').name,
          style: TextStyle(
            color:    ready ? const Color(0xFF3498DB) : Colors.white38,
            fontSize: 11,
            shadows: const [Shadow(blurRadius: 3, color: Colors.black)],
          ),
        ),
        const SizedBox(height: 2),
        Container(
          width:  120,
          height: 10,
          decoration: BoxDecoration(
            color:        Colors.black45,
            border:       Border.all(color: Colors.white24),
            borderRadius: BorderRadius.circular(5),
          ),
          child: FractionallySizedBox(
            widthFactor: normalized.clamp(0.0, 1.0),
            alignment:   AlignmentDirectional.centerStart,
            child: Container(
              decoration: BoxDecoration(
                color:        color,
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HpBar extends StatelessWidget {
  const _HpBar({required this.normalized});
  final double normalized;

  @override
  Widget build(BuildContext context) {
    final color = normalized > 0.5
        ? const Color(0xFF2ECC71)
        : normalized > 0.25
            ? const Color(0xFFE67E22)
            : const Color(0xFFE74C3C);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'HP',
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 11,
            shadows: [Shadow(blurRadius: 3, color: Colors.black)],
          ),
        ),
        const SizedBox(height: 2),
        Container(
          width:  120,
          height: 14,
          decoration: BoxDecoration(
            color:        Colors.black45,
            border:       Border.all(color: Colors.white24),
            borderRadius: BorderRadius.circular(7),
          ),
          child: FractionallySizedBox(
            widthFactor: normalized.clamp(0.0, 1.0),
            alignment:   AlignmentDirectional.centerStart,
            child:       Container(
              decoration: BoxDecoration(
                color:        color,
                borderRadius: BorderRadius.circular(7),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
