import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../config/palette_config.dart';

enum AppButtonVariant { primary, ghost }

class AppButton extends StatefulWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final AppButtonVariant variant;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.variant = AppButtonVariant.primary,
  });

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _pressed = false;

  bool get _disabled => widget.onPressed == null && !widget.isLoading;

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<PaletteConfig>()!;
    final isPrimary = widget.variant == AppButtonVariant.primary;

    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapUp: (_) {
        setState(() => _pressed = false);
        if (!_disabled && !widget.isLoading) widget.onPressed?.call();
      },
      onTapCancel: () => setState(() => _pressed = false),
      child: AnimatedScale(
        scale: _pressed ? 0.97 : 1.0,
        duration: const Duration(milliseconds: 120),
        child: Opacity(
          opacity: _disabled ? 0.55 : 1.0,
          child: Container(
            height: 56,
            width: double.infinity,
            decoration: isPrimary
                ? BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [palette.accent, palette.accentDeep],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: palette.accent.withOpacity(0.38),
                        blurRadius: 22,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  )
                : BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.fieldBorder, width: 1.5),
                  ),
            alignment: Alignment.center,
            child: widget.isLoading
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                    ),
                  )
                : Text(
                    widget.label,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      letterSpacing: -0.2,
                      color: isPrimary ? Colors.white : AppColors.ink,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
