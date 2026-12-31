import 'package:flutter/material.dart';

/// Tlačítko menu, pauzy a konce runu: bílý text, pevná šířka, dlouhý překlad
/// se zmenší místo přetečení.
class GameButton extends StatelessWidget {
  const GameButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.color,
    this.width = 260,
    this.fontSize = 16,
  });

  final String       label;

  /// null = tlačítko teď nejde stisknout.
  final VoidCallback? onPressed;

  /// Výplň; null = vedlejší volba, jen obrys.
  final Color? color;
  final double width;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final fill = color;
    return SizedBox(
      width: width,
      child: FilledButton(
        style: FilledButton.styleFrom(
          backgroundColor: fill ?? Colors.black.withValues(alpha: 0.35),
          disabledBackgroundColor: Colors.white10,
          disabledForegroundColor: Colors.white38,
          foregroundColor: fill == null ? Colors.white70 : Colors.white,
          side: fill == null ? const BorderSide(color: Colors.white24) : null,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
        ),
        onPressed: onPressed,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            style: TextStyle(
              fontSize:      fontSize,
              fontWeight:    FontWeight.w700,
              letterSpacing: 1.5,
            ),
          ),
        ),
      ),
    );
  }
}

/// Sloupec obrazovky menu: na nízkém displeji (telefon na šířku) se zmenší.
class FitColumn extends StatelessWidget {
  const FitColumn({super.key, required this.child, this.maxWidth = 380});

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              child: child,
            ),
          ),
        ),
      );
}
