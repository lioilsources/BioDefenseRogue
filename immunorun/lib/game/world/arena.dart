import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flame/components.dart';
import 'package:flutter/painting.dart';

import '../../config/balance.dart';
import '../../domain/biome.dart';
import '../systems/wave_controller.dart';

class ArenaComponent extends PositionComponent {
  ArenaComponent()
      : super(
          size:     Vector2(Balance.arenaWidth, Balance.arenaHeight),
          position: Vector2.zero(),
        );

  WavePhase phase = WavePhase.countdown;

  /// Prostředí runu: barva podkladu, okraje a odstín textury.
  BiomeDef get biome => _biome;
  BiomeDef _biome = epitheliumBiome;

  set biome(BiomeDef value) {
    _biome = value;
    _bgPaint.color     = value.ground;
    _borderPaint.color = value.border;
    _tintTexture();
  }

  void _tintTexture() {
    final tint = _biome.tint;
    _texturePaint?.colorFilter =
        tint == null ? null : ColorFilter.matrix(_recolor(tint));
  }

  /// Textura je zelená, jas nese hlavně zelený kanál: z něj se vybarví odstín,
  /// tmavá místa i průhlednost zůstanou.
  static List<double> _recolor(Color t) => [
        0, t.r, 0, 0, 0,
        0, t.g, 0, 0, 0,
        0, t.b, 0, 0, 0,
        0, 0,   0, 1, 0,
      ];

  final _borderPaint = Paint()
    ..color = epitheliumBiome.border
    ..style = PaintingStyle.stroke
    ..strokeWidth = 4.0;

  final _bgPaint = Paint()..color = epitheliumBiome.ground;

  static final _gridPaint = Paint()
    ..color = const Color(0xFF1A3D1A)
    ..style = PaintingStyle.stroke
    ..strokeWidth = 1.0;

  static const double _gridStep = 200.0;

  /// EM textura (art/fx, bg-arena) jako dlaždice; bez ní zůstane mřížka.
  Paint? _texturePaint;

  void applyTexture(ui.Image img) {
    final s = Balance.arenaTileSize / img.width;
    _texturePaint = Paint()
      ..filterQuality = FilterQuality.medium
      ..color = Color.fromRGBO(255, 255, 255, Balance.arenaTextureAlpha)
      ..shader = ui.ImageShader(
        img,
        ui.TileMode.repeated,
        ui.TileMode.repeated,
        Float64List.fromList([s, 0, 0, 0, 0, s, 0, 0, 0, 0, 1, 0, 0, 0, 0, 1]),
      );
    _tintTexture();
  }

  @override
  void render(Canvas canvas) {
    final w = Balance.arenaWidth;
    final h = Balance.arenaHeight;
    final rect = Rect.fromLTWH(0, 0, w, h);

    canvas.drawRect(rect, _bgPaint);

    final texture = _texturePaint;
    if (texture != null) {
      canvas.drawRect(rect, texture);
    } else {
      for (double x = 0; x <= w; x += _gridStep) {
        canvas.drawLine(Offset(x, 0), Offset(x, h), _gridPaint);
      }
      for (double y = 0; y <= h; y += _gridStep) {
        canvas.drawLine(Offset(0, y), Offset(w, y), _gridPaint);
      }
    }

    canvas.drawRect(rect, _borderPaint);
    _drawGates(canvas, w, h);
  }

  void _drawGates(Canvas canvas, double w, double h) {
    final locked = phase == WavePhase.active;
    final gateColor = locked
        ? const Color(0xCCE74C3C)  // červená — zamčeno
        : const Color(0x882ECC71); // zelená — otevřeno
    final gatePaint = Paint()..color = gateColor;

    final g = Balance.gateSize;
    const t = 16.0; // tloušťka brány

    // Severní brána (top)
    canvas.drawRect(Rect.fromLTWH(w / 2 - g / 2, 0, g, t), gatePaint);
    // Jižní brána (bottom)
    canvas.drawRect(Rect.fromLTWH(w / 2 - g / 2, h - t, g, t), gatePaint);
    // Západní brána (left)
    canvas.drawRect(Rect.fromLTWH(0, h / 2 - g / 2, t, g), gatePaint);
    // Východní brána (right)
    canvas.drawRect(Rect.fromLTWH(w - t, h / 2 - g / 2, t, g), gatePaint);

    // ikona zámku / šipky
    final iconPaint = Paint()
      ..color = locked
          ? const Color(0xFFE74C3C)
          : const Color(0xFF2ECC71)
      ..style = PaintingStyle.fill;
    const r = 8.0;
    canvas.drawCircle(Offset(w / 2, t / 2), r, iconPaint);
    canvas.drawCircle(Offset(w / 2, h - t / 2), r, iconPaint);
    canvas.drawCircle(Offset(t / 2, h / 2), r, iconPaint);
    canvas.drawCircle(Offset(w - t / 2, h / 2), r, iconPaint);
  }
}
