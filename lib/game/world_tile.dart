import 'dart:ui' as ui;
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

class WorldTile extends PositionComponent {
  final Color topColor;
  final Color bottomColor;
  final bool hasDecoration;
  final int decorationType;
  final String worldTheme;

  WorldTile({
    required this.topColor,
    required this.bottomColor,
    required Vector2 position,
    required Vector2 size,
    this.hasDecoration = false,
    this.decorationType = 0,
    this.worldTheme = 'forest',
  }) : super(position: position, size: size);

  @override
  void render(ui.Canvas canvas) {
    // Draw gradient background
    final rect = Rect.fromLTWH(0, 0, size.x, size.y);
    final gradient = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [topColor, bottomColor],
    );
    final paint = Paint()..shader = gradient.createShader(rect);
    canvas.drawRect(rect, paint);

    // Draw decoration if present
    if (hasDecoration) {
      _drawDecoration(canvas);
    }
  }

  void _drawDecoration(ui.Canvas canvas) {
    switch (worldTheme) {
      case 'forest':
        _drawTree(canvas);
        break;
      case 'desert':
        _drawCactus(canvas);
        break;
      case 'ice':
        _drawIceCrystal(canvas);
        break;
      case 'volcano':
        _drawRock(canvas);
        break;
      case 'celestial':
        _drawStar(canvas);
        break;
      default:
        _drawTree(canvas);
    }
  }

  void _drawTree(ui.Canvas canvas) {
    final x = size.x * (0.2 + (decorationType % 3) * 0.3);
    final y = size.y * 0.5;

    // Trunk
    final trunkPaint = Paint()..color = const Color(0xFF795548);
    canvas.drawRect(Rect.fromCenter(center: Offset(x, y + 20), width: 8, height: 30), trunkPaint);

    // Canopy
    final canopyPaint = Paint()..color = const Color(0xFF2E7D32);
    final path = ui.Path();
    path.moveTo(x, y - 15);
    path.lineTo(x - 18, y + 10);
    path.lineTo(x + 18, y + 10);
    path.close();
    canvas.drawPath(path, canopyPaint);
  }

  void _drawCactus(ui.Canvas canvas) {
    final x = size.x * (0.2 + (decorationType % 3) * 0.3);
    final y = size.y * 0.5;
    final paint = Paint()..color = const Color(0xFF388E3C);

    canvas.drawRect(Rect.fromCenter(center: Offset(x, y), width: 10, height: 35), paint);
    canvas.drawRect(Rect.fromCenter(center: Offset(x - 10, y - 5), width: 10, height: 8), paint);
    canvas.drawRect(Rect.fromCenter(center: Offset(x + 10, y - 12), width: 10, height: 8), paint);
  }

  void _drawIceCrystal(ui.Canvas canvas) {
    final x = size.x * (0.2 + (decorationType % 3) * 0.3);
    final y = size.y * 0.5;
    final paint = Paint()..color = const Color(0xFFB3E5FC).withOpacity(0.8);

    final path = ui.Path();
    path.moveTo(x, y - 20);
    path.lineTo(x + 12, y);
    path.lineTo(x, y + 20);
    path.lineTo(x - 12, y);
    path.close();
    canvas.drawPath(path, paint);

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawPath(path, borderPaint);
  }

  void _drawRock(ui.Canvas canvas) {
    final x = size.x * (0.2 + (decorationType % 3) * 0.3);
    final y = size.y * 0.55;
    final paint = Paint()..color = const Color(0xFF616161);

    final path = ui.Path();
    path.moveTo(x - 15, y + 10);
    path.lineTo(x - 10, y - 10);
    path.lineTo(x + 5, y - 15);
    path.lineTo(x + 15, y - 5);
    path.lineTo(x + 12, y + 10);
    path.close();
    canvas.drawPath(path, paint);
  }

  void _drawStar(ui.Canvas canvas) {
    final x = size.x * (0.15 + (decorationType % 4) * 0.25);
    final y = size.y * (0.3 + (decorationType % 2) * 0.3);
    final paint = Paint()..color = Colors.white.withOpacity(0.6);

    // Simple 4-point star
    final path = ui.Path();
    path.moveTo(x, y - 10);
    path.lineTo(x + 3, y - 3);
    path.lineTo(x + 10, y);
    path.lineTo(x + 3, y + 3);
    path.lineTo(x, y + 10);
    path.lineTo(x - 3, y + 3);
    path.lineTo(x - 10, y);
    path.lineTo(x - 3, y - 3);
    path.close();
    canvas.drawPath(path, paint);
  }
}
