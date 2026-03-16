import 'dart:ui' as ui;
import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flutter/material.dart';

class EggComponent extends PositionComponent with TapCallbacks {
  final String eggTypeId;
  final void Function(EggComponent egg)? onCollected;
  bool _collected = false;

  static const Map<String, Color> _rarityColors = {
    'egg_common': Color(0xFFBDBDBD),
    'egg_uncommon': Color(0xFF66BB6A),
    'egg_rare': Color(0xFF42A5F5),
    'egg_epic': Color(0xFFAB47BC),
  };

  EggComponent({
    required this.eggTypeId,
    required Vector2 position,
    this.onCollected,
  }) : super(
          position: position,
          size: Vector2(48, 56),
          anchor: Anchor.center,
        );

  Color get eggColor => _rarityColors[eggTypeId] ?? const Color(0xFFBDBDBD);

  @override
  void render(ui.Canvas canvas) {
    if (_collected) return;

    final paint = Paint()..color = eggColor;
    final outlinePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Draw egg shape (oval)
    final rect = Rect.fromLTWH(4, 0, size.x - 8, size.y);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(20));
    canvas.drawRRect(rrect, paint);
    canvas.drawRRect(rrect, outlinePaint);

    // Draw small dots as decoration
    final dotPaint = Paint()..color = Colors.white.withOpacity(0.5);
    canvas.drawCircle(Offset(size.x / 2 - 6, size.y / 3), 3, dotPaint);
    canvas.drawCircle(Offset(size.x / 2 + 6, size.y / 3 + 5), 2, dotPaint);
    canvas.drawCircle(Offset(size.x / 2, size.y / 2 + 3), 2.5, dotPaint);
  }

  @override
  void onTapDown(TapDownEvent event) {
    if (!_collected) {
      _collected = true;
      onCollected?.call(this);
    }
  }
}
