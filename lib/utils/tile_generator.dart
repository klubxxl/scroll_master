import 'dart:math';
import 'package:flutter/material.dart';
import 'palette.dart';

class TileGenerator {
  Color _currentTopColor;
  Color _currentBottomColor;
  final Color _themeTop;
  final Color _themeBottom;
  final Random _random = Random();
  int _tileIndex = 0;

  TileGenerator({
    required Color themeTop,
    required Color themeBottom,
  })  : _themeTop = themeTop,
        _themeBottom = themeBottom,
        _currentTopColor = themeTop,
        _currentBottomColor = themeBottom;

  int get tileIndex => _tileIndex;

  void reset({Color? newThemeTop, Color? newThemeBottom}) {
    if (newThemeTop != null && newThemeBottom != null) {
      _currentTopColor = newThemeTop;
      _currentBottomColor = newThemeBottom;
    } else {
      _currentTopColor = _themeTop;
      _currentBottomColor = _themeBottom;
    }
    _tileIndex = 0;
  }

  /// Generate the next tile colors. Returns (topColor, bottomColor) for this tile.
  /// The topColor of this tile matches the bottomColor of the previous tile for continuity.
  (Color topColor, Color bottomColor) generateNextTileColors() {
    final topColor = _currentBottomColor;

    // Gradually shift color based on theme range
    final progress = (_tileIndex % 20) / 20.0;
    final baseBottom = lerpColor(_themeTop, _themeBottom, progress);
    final bottomColor = shiftColor(baseBottom, _random.nextDouble() * 0.5);

    _currentTopColor = topColor;
    _currentBottomColor = bottomColor;
    _tileIndex++;

    return (topColor, bottomColor);
  }

  /// Whether a decoration should appear on this tile
  bool shouldSpawnDecoration() {
    return _random.nextDouble() < 0.3;
  }

  /// Whether an egg should spawn on this tile
  bool shouldSpawnEgg(int eggInterval) {
    return _tileIndex > 0 && _tileIndex % eggInterval == 0;
  }
}
