import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../config/palette_config.dart';

class AppCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget label;

  const AppCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<PaletteConfig>()!;
    return GestureDetector(
      onTap: () => onChanged(!value),
      behavior: HitTestBehavior.opaque,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: value ? palette.accent : Colors.white,
            border: Border.all(
              color: value ? palette.accent : const Color(0xFFD6CEE6),
              width: 1.5,
            ),
            borderRadius: BorderRadius.circular(6),
          ),
          child: value
              ? const Icon(Icons.check, size: 13, color: Colors.white)
              : null,
        ),
        const SizedBox(width: 8),
        Flexible(
          child: DefaultTextStyle(
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: AppColors.inkSoft,
            ),
            child: label,
          ),
        ),
      ]),
    );
  }
}
