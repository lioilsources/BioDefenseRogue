import 'dart:math';

import 'package:flutter/material.dart';

import '../../domain/hero.dart';
import '../../game/systems/tutorial_controller.dart';
import '../../l10n/app_localizations.dart';

/// Věta k pohybu prstem; kruh a švih tam a zpět dělá každá postava jinak.
String gestureText(AppLocalizations l10n, TutorialStep step, HeroDef hero) =>
    switch (step) {
      TutorialStep.move      => l10n.tutorialMove,
      TutorialStep.dash      => l10n.tutorialDash,
      TutorialStep.charge    => l10n.tutorialCharge,
      TutorialStep.flickBack => switch (hero.flickBack) {
          HeroReturn.pulse => l10n.tutorialReturn,
          HeroReturn.net   => l10n.tutorialNet,
        },
      TutorialStep.nova      => switch (hero.circle) {
          HeroCircle.nova  => l10n.tutorialNova,
          HeroCircle.burst => l10n.tutorialBurst,
        },
      TutorialStep.gate      => l10n.tutorialGate,
      TutorialStep.done      => '',
    };

/// Návod v první místnosti: prst kreslí gesto a pod ním jedna věta.
/// Dotyky propouští do vrstvy gest.
class TutorialHint extends StatelessWidget {
  const TutorialHint({super.key, required this.step, required this.hero});

  final TutorialStep step;
  final HeroDef      hero;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // U brány ukazuje šipka přímo v aréně (GatePointer).
          if (step != TutorialStep.gate) GestureDemo(step: step),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color:        Colors.black.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              gestureText(AppLocalizations.of(context), step, hero),
              textAlign: TextAlign.center,
              style: const TextStyle(
                color:      Colors.white,
                fontSize:   17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Smyčka: prst předvádí pohyb.
class GestureDemo extends StatefulWidget {
  const GestureDemo({
    super.key,
    required this.step,
    this.size = const Size(150, 80),
  });

  final TutorialStep step;
  final Size         size;

  @override
  State<GestureDemo> createState() => _GestureDemoState();
}

class _GestureDemoState extends State<GestureDemo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim = AnimationController(
    vsync:    this,
    duration: const Duration(milliseconds: 1800),
  )..repeat();

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CustomPaint(
        size:    widget.size,
        painter: _GesturePainter(widget.step, _anim),
      );
}

class _GesturePainter extends CustomPainter {
  _GesturePainter(this.step, this.anim) : super(repaint: anim);

  final TutorialStep      step;
  final Animation<double> anim;

  @override
  void paint(Canvas canvas, Size size) {
    // Pomalé tažení trvá skoro celý cyklus, švih jen zlomek, zbytek je pauza.
    final c = size.center(Offset.zero);
    switch (step) {
      case TutorialStep.charge:
        // Dva švihy po sobě stejným směrem, každý svou stopou.
        final second = anim.value >= 0.25;
        final y      = size.height / 6;
        _stroke(canvas, second ? 1 : anim.value / 0.16,
            (p) => Offset(14 + (size.width - 28) * p, c.dy - y),
            finger: !second);
        if (second) {
          _stroke(canvas, (anim.value - 0.25) / 0.16,
              (p) => Offset(14 + (size.width - 28) * p, c.dy + y));
        }
      case TutorialStep.flickBack:
        // Tam horem, zpátky spodem, ať je vidět návrat.
        final y = size.height / 10;
        _stroke(canvas, anim.value / 0.36, (p) {
          final out = p < 0.5;
          final x   = out ? p * 2 : 2 - p * 2;
          return Offset(14 + (size.width - 28) * x, c.dy + (out ? -y : y));
        });
      case TutorialStep.nova:
        _stroke(canvas, anim.value / 0.6, (p) {
          final a = p * 2 * pi - pi / 2;
          return c + Offset(cos(a), sin(a)) * (size.height / 2 - 10);
        });
      case TutorialStep.dash:
        _stroke(canvas, anim.value / 0.18,
            (p) => Offset(14 + (size.width - 28) * p, c.dy));
      case TutorialStep.move || TutorialStep.gate || TutorialStep.done:
        _stroke(canvas, anim.value / 0.85,
            (p) => Offset(14 + (size.width - 28) * p, c.dy));
    }
  }

  void _stroke(Canvas canvas, double progress, Offset Function(double) at,
      {bool finger = true}) {
    final t     = progress.clamp(0.0, 1.0);
    final trail = Path()..moveTo(at(0).dx, at(0).dy);
    for (var i = 1; i <= 24; i++) {
      final p = at(t * i / 24);
      trail.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(
      trail,
      Paint()
        ..color       = Colors.cyanAccent.withValues(alpha: 0.7)
        ..style       = PaintingStyle.stroke
        ..strokeCap   = StrokeCap.round
        ..strokeWidth = 5,
    );
    if (!finger) return;
    canvas
      ..drawCircle(at(t), 13, Paint()..color = Colors.white38)
      ..drawCircle(at(t), 8, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_GesturePainter old) => step != old.step;
}
