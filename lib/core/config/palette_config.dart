import 'package:flutter/material.dart';

class PaletteConfig extends ThemeExtension<PaletteConfig> {
  final Color accent;
  final Color accentDeep;
  final Color light;
  final Color pale;

  const PaletteConfig({
    required this.accent,
    required this.accentDeep,
    required this.light,
    required this.pale,
  });

  // ← Change this one line in AppConfig to retheme the whole app
  static const oceanBlue = PaletteConfig(
    accent: Color(0xFF2E7BE8), accentDeep: Color(0xFF247BD4),
    light: Color(0xFF7BCFFF), pale: Color(0xFFC7E3FF),
  );
  static const purple = PaletteConfig(
    accent: Color(0xFF6B3DF5), accentDeep: Color(0xFF5024D4),
    light: Color(0xFFA07CFF), pale: Color(0xFFE1C7FF),
  );
  static const sunsetCoral = PaletteConfig(
    accent: Color(0xFFE85A2E), accentDeep: Color(0xFFD44E24),
    light: Color(0xFFFF9D7B), pale: Color(0xFFFFD7C7),
  );
  static const mintForest = PaletteConfig(
    accent: Color(0xFF2EB585), accentDeep: Color(0xFF24A87A),
    light: Color(0xFF7BE0C1), pale: Color(0xFFC7F0E1),
  );
  static const pinkBlush = PaletteConfig(
    accent: Color(0xFFE0356E), accentDeep: Color(0xFFD42466),
    light: Color(0xFFFF8FB3), pale: Color(0xFFFFCFDE),
  );
  static const deepTeal = PaletteConfig(
    accent: Color(0xFF159996), accentDeep: Color(0xFF0F7A76),
    light: Color(0xFF5FD9D2), pale: Color(0xFFBEF0ED),
  );
  static const honey = PaletteConfig(
    accent: Color(0xFFD4881D), accentDeep: Color(0xFFB8761C),
    light: Color(0xFFFFC36B), pale: Color(0xFFFFE4B3),
  );
  static const indigoNight = PaletteConfig(
    accent: Color(0xFF4B50E0), accentDeep: Color(0xFF3B40D4),
    light: Color(0xFF8A8EFF), pale: Color(0xFFCCD0FF),
  );
  static const emerald = PaletteConfig(
    accent: Color(0xFF10B981), accentDeep: Color(0xFF059669),
    light: Color(0xFF34D399), pale: Color(0xFFA7F3D0),
  );
  static const cobalt = PaletteConfig(
    accent: Color(0xFF2563EB), accentDeep: Color(0xFF1D4ED8),
    light: Color(0xFF3B82F6), pale: Color(0xFFBFD7FF),
  );

  @override
  PaletteConfig copyWith({Color? accent, Color? accentDeep, Color? light, Color? pale}) =>
      PaletteConfig(
        accent: accent ?? this.accent,
        accentDeep: accentDeep ?? this.accentDeep,
        light: light ?? this.light,
        pale: pale ?? this.pale,
      );

  @override
  PaletteConfig lerp(covariant PaletteConfig? other, double t) => this;
}
