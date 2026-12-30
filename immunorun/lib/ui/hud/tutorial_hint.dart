import 'dart:math';

import 'package:flutter/material.dart';

import '../../game/systems/tutorial_controller.dart';
import '../../l10n/app_localizations.dart';

/// Návod v první místnosti: prst kreslí gesto a pod ním jedna věta.
/// Dotyky propouští do vrstvy gest.
class TutorialHint extends StatefulWidget {
  const TutorialHint({super.key, required this.step});

  final TutorialStep step;

  @override
  State<TutorialHint> createState() => _TutorialHintState();
}

class _TutorialHintState extends State<TutorialHint>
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
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = switch (widget.step) {
      TutorialStep.move => l10n.tutorialMove,
      TutorialStep.dash => l10n.tutorialDash,
      TutorialStep.nova => l10n.tutorialNova,
      TutorialStep.gate => l10n.tutorialGate,
      TutorialStep.done => '',
    };
    return IgnorePointer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // U brány ukazuje šipka přímo v aréně (GatePointer).
          if (widget.step != TutorialStep.gate)
            CustomPaint(
              size:    const Size(150, 80),
              painter: _GesturePainter(widget.step, _anim),
            ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
            decoration: BoxDecoration(
              color:        Colors.black.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              text,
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

class _GesturePainter extends CustomPainter {
  _GesturePainter(this.step, this.anim) : super(repaint: anim);

  final TutorialStep      step;
  final Animation<double> anim;

  @override
  void paint(Canvas canvas, Size size) {
    // Pomalé tažení trvá skoro celý cyklus, švih jen zlomek, zbytek je pauza.
    final active = switch (step) {
      TutorialStep.dash => 0.18,
      TutorialStep.nova => 0.6,
      _                 => 0.85,
    };
    final t = (anim.value / active).clamp(0.0, 1.0);
    final c = size.center(Offset.zero);

    Offset at(double p) {
      if (step == TutorialStep.nova) {
        final a = p * 2 * pi - pi / 2;
        return c + Offset(cos(a), sin(a)) * (size.height / 2 - 10);
      }
      return Offset(14 + (size.width - 28) * p, c.dy);
    }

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
    canvas
      ..drawCircle(at(t), 13, Paint()..color = Colors.white38)
      ..drawCircle(at(t), 8, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(_GesturePainter old) => step != old.step;
}
