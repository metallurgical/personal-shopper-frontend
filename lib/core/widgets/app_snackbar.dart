import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

/// A modern, floating snackbar that matches the app's design language.
///
/// Usage:
///   AppSnackBar.showError(context, 'Invalid credentials.');
///   AppSnackBar.showSuccess(context, 'Logged in successfully.');
abstract class AppSnackBar {
  // ── Error ────────────────────────────────────────────────────
  static void showError(BuildContext context, String message) =>
      _show(context, message: message, config: _SnackConfig.error);

  // ── Success ──────────────────────────────────────────────────
  static void showSuccess(BuildContext context, String message) =>
      _show(context, message: message, config: _SnackConfig.success);

  // ── Info ─────────────────────────────────────────────────────
  static void showInfo(BuildContext context, String message) =>
      _show(context, message: message, config: _SnackConfig.info);

  // ── Core builder ─────────────────────────────────────────────
  static void _show(
    BuildContext context, {
    required String message,
    required _SnackConfig config,
  }) {
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.transparent,
          elevation: 0,
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          duration: const Duration(seconds: 4),
          content: _SnackContent(message: message, config: config),
        ),
      );
  }
}

// ── Config ────────────────────────────────────────────────────

class _SnackConfig {
  final Color background;
  final Color iconBackground;
  final IconData icon;

  const _SnackConfig({
    required this.background,
    required this.iconBackground,
    required this.icon,
  });

  static const error = _SnackConfig(
    background: Color(0xFFE85A7A),
    iconBackground: Color(0xFFD04060),
    icon: Icons.error_outline_rounded,
  );

  static const success = _SnackConfig(
    background: Color(0xFF10B981),
    iconBackground: Color(0xFF059669),
    icon: Icons.check_circle_outline_rounded,
  );

  static const info = _SnackConfig(
    background: AppColors.inkSoft,
    iconBackground: AppColors.ink,
    icon: Icons.info_outline_rounded,
  );
}

// ── Content widget ────────────────────────────────────────────

class _SnackContent extends StatelessWidget {
  final String message;
  final _SnackConfig config;

  const _SnackContent({required this.message, required this.config});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: config.background,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: config.background.withOpacity(0.40),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          // Icon badge
          Container(
            padding: const EdgeInsets.all(7),
            decoration: BoxDecoration(
              color: config.iconBackground,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(config.icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          // Message
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
