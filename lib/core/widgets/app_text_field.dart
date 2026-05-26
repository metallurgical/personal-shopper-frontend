import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../config/palette_config.dart';

class AppTextField extends StatefulWidget {
  final String placeholder;
  final TextEditingController controller;
  final Widget? leadingIcon;
  /// An optional non-editable prefix widget rendered between [leadingIcon]
  /// and the text input (e.g. a country-code badge like "+60").
  /// A thin vertical divider is automatically inserted after it.
  final Widget? prefixWidget;
  final Widget? trailingWidget;
  final TextInputType keyboardType;
  final bool obscureText;
  final String? errorText;
  final bool autoFocus;
  final ValueChanged<String>? onChanged;

  const AppTextField({
    super.key,
    required this.placeholder,
    required this.controller,
    this.leadingIcon,
    this.prefixWidget,
    this.trailingWidget,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.errorText,
    this.autoFocus = false,
    this.onChanged,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  late final FocusNode _focus;
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _focus = FocusNode()
      ..addListener(() => setState(() => _focused = _focus.hasFocus));
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<PaletteConfig>()!;
    final hasError = widget.errorText != null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 56,
          decoration: BoxDecoration(
            color: AppColors.field,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: hasError
                  ? AppColors.error
                  : _focused
                      ? palette.accent
                      : AppColors.fieldBorder,
              width: 1.5,
            ),
          ),
          child: Row(children: [
            if (widget.leadingIcon != null)
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: IconTheme(
                  data: IconThemeData(
                    color: _focused ? palette.accent : AppColors.body,
                    size: 22,
                  ),
                  child: widget.leadingIcon!,
                ),
              ),
            if (widget.prefixWidget != null) ...[
              const SizedBox(width: 10),
              widget.prefixWidget!,
              const SizedBox(width: 10),
              const SizedBox(
                height: 24,
                child: VerticalDivider(
                  color: AppColors.fieldBorder,
                  thickness: 1.5,
                  width: 1,
                ),
              ),
            ],
            Expanded(
              child: TextField(
                controller: widget.controller,
                focusNode: _focus,
                keyboardType: widget.keyboardType,
                obscureText: widget.obscureText,
                autofocus: widget.autoFocus,
                onChanged: widget.onChanged,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  letterSpacing: -0.1,
                  color: AppColors.ink,
                ),
                decoration: InputDecoration(
                  hintText: widget.placeholder,
                  hintStyle: const TextStyle(
                    color: AppColors.body,
                    fontWeight: FontWeight.w400,
                  ),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
              ),
            ),
            if (widget.trailingWidget != null)
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: widget.trailingWidget!,
              ),
          ]),
        ),
        if (hasError) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(
              widget.errorText!,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: AppColors.error,
              ),
            ),
          ),
        ],
      ],
    );
  }
}
