import 'package:flutter/painting.dart';

class WorldTheme {
  final Color colorTop;
  final Color colorBottom;
  final String name;

  const WorldTheme({
    required this.colorTop,
    required this.colorBottom,
    required this.name,
  });
}

Color hexToColor(String hex) {
  hex = hex.replaceFirst('#', '');
  if (hex.length == 6) hex = 'FF$hex';
  return Color(int.parse(hex, radix: 16));
}

Color lerpColor(Color a, Color b, double t) {
  return Color.lerp(a, b, t) ?? a;
}

/// Shift a color slightly for smooth gradient transitions between tiles
Color shiftColor(Color base, double amount) {
  final hsl = HSLColor.fromColor(base);
  final newHue = (hsl.hue + amount * 10) % 360;
  return hsl.withHue(newHue).toColor();
}
