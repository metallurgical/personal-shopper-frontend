import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../config/app_config.dart';
import '../constants/app_colors.dart';

class AppTheme {
  AppTheme._();

  static ThemeData fromConfig(AppConfig config) {
    final p = config.palette;
    final base = GoogleFonts.plusJakartaSansTextTheme();
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.bgPage,
      primaryColor: p.accent,
      colorScheme: ColorScheme.light(
        primary: p.accent,
        secondary: p.accentDeep,
        error: AppColors.error,
      ),
      textTheme: base.apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
      extensions: [config.palette],
    );
  }
}
