# Auth Feature — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Implement all auth screens (onboarding ×3, login, register, forgot password, OTP, success) in Flutter with Clean Architecture + Cubit, configurable colour theme.

**Architecture:** Domain → Data → Presentation layers. Cubits handle async state. Pages are StatefulWidgets managing local form state. Core reusable widgets in `lib/core/widgets/`; auth-specific in `lib/features/auth/presentation/widgets/`.

**Tech Stack:** Flutter 3.22.3, flutter_bloc ^8.1.6, get_it ^7.7.0, dio ^5.7.0, go_router ^14.x, dartz ^0.10.1, equatable ^2.0.5, google_fonts ^6.2.1, shared_preferences ^2.3.0

---

## File Map

```
lib/
├── core/
│   ├── config/
│   │   ├── app_config.dart
│   │   └── palette_config.dart
│   ├── constants/app_colors.dart
│   ├── theme/app_theme.dart
│   ├── error/
│   │   ├── failures.dart
│   │   └── exceptions.dart
│   ├── network/api_client.dart
│   ├── utils/validators.dart
│   ├── di/injection_container.dart
│   └── widgets/
│       ├── app_button.dart
│       ├── app_text_field.dart
│       ├── app_checkbox.dart
│       ├── brand_mark.dart
│       └── screen_card.dart
├── features/auth/
│   ├── domain/
│   │   ├── entities/user_entity.dart
│   │   ├── repositories/auth_repository.dart
│   │   └── usecases/
│   │       ├── login_usecase.dart
│   │       ├── register_usecase.dart
│   │       ├── forgot_password_usecase.dart
│   │       └── verify_otp_usecase.dart
│   ├── data/
│   │   ├── models/
│   │   │   ├── user_model.dart
│   │   │   └── auth_response_model.dart
│   │   ├── datasources/auth_remote_data_source.dart
│   │   └── repositories/auth_repository_impl.dart
│   └── presentation/
│       ├── cubits/
│       │   ├── login/login_cubit.dart + login_state.dart
│       │   ├── register/register_cubit.dart + register_state.dart
│       │   ├── forgot_password/forgot_password_cubit.dart + forgot_password_state.dart
│       │   └── otp/otp_cubit.dart + otp_state.dart
│       ├── widgets/
│       │   ├── hero_illustration.dart
│       │   ├── hero_split_layout.dart
│       │   ├── social_button.dart
│       │   ├── password_strength_bar.dart
│       │   └── otp_input_row.dart
│       └── pages/
│           ├── intro_page.dart
│           ├── login_page.dart
│           ├── register_page.dart
│           ├── forgot_password_page.dart
│           ├── otp_page.dart
│           └── auth_success_page.dart
├── features/home/home_placeholder_page.dart
├── app.dart
└── main.dart
test/
├── core/utils/validators_test.dart
├── features/auth/domain/usecases/login_usecase_test.dart
└── features/auth/presentation/cubits/login_cubit_test.dart
```

---

## Task 1: Core colours, config, theme

**Files:**
- Create: `lib/core/constants/app_colors.dart`
- Create: `lib/core/config/palette_config.dart`
- Create: `lib/core/config/app_config.dart`
- Create: `lib/core/theme/app_theme.dart`

- [ ] Create `lib/core/constants/app_colors.dart`

```dart
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  static const ink        = Color(0xFF1A1430);
  static const inkSoft    = Color(0xFF5B5277);
  static const body       = Color(0xFF7B7390);
  static const field      = Color(0xFFF6F4FB);
  static const fieldBorder= Color(0xFFECE6F5);
  static const error      = Color(0xFFE85A7A);
  static const bgPage     = Color(0xFFEFEAF7);
  static const card       = Colors.white;
  static const divider    = Color(0xFFECE6F5);
}
```

- [ ] Create `lib/core/config/palette_config.dart`

```dart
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

  // 24 presets — change one line in AppConfig to retheme the whole app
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
```

- [ ] Create `lib/core/config/app_config.dart`

```dart
import 'palette_config.dart';

class AppConfig {
  final String appName;
  final PaletteConfig palette;

  const AppConfig({required this.appName, required this.palette});

  // ← Change palette here to retheme the whole app for next release
  static const defaults = AppConfig(
    appName: 'Personal Shopper',
    palette: PaletteConfig.oceanBlue,
  );
}
```

- [ ] Create `lib/core/theme/app_theme.dart`

```dart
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
```

- [ ] Run: `flutter analyze lib/core/` — expect no errors
- [ ] Commit: `git add lib/core/constants lib/core/config lib/core/theme && git commit -m "feat: core colours, config, theme"`

---

## Task 2: Error types + Validators (TDD)

**Files:**
- Create: `lib/core/error/failures.dart`
- Create: `lib/core/error/exceptions.dart`
- Create: `lib/core/utils/validators.dart`
- Test: `test/core/utils/validators_test.dart`

- [ ] Create `lib/core/error/failures.dart`

```dart
abstract class Failure {
  final String message;
  const Failure(this.message);
}
class NetworkFailure extends Failure { const NetworkFailure(super.message); }
class ServerFailure  extends Failure { const ServerFailure(super.message); }
class CacheFailure   extends Failure { const CacheFailure(super.message); }
```

- [ ] Create `lib/core/error/exceptions.dart`

```dart
class NetworkException implements Exception { final String message; const NetworkException(this.message); }
class ServerException  implements Exception { final String message; const ServerException(this.message); }
```

- [ ] Write failing test `test/core/utils/validators_test.dart`

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:personal_shopper/core/utils/validators.dart';

void main() {
  group('Validators.email', () {
    test('returns null for valid email', () => expect(Validators.email('a@b.com'), isNull));
    test('returns error for invalid email', () => expect(Validators.email('bad'), isNotNull));
    test('returns error for empty', () => expect(Validators.email(''), isNotNull));
  });

  group('Validators.password', () {
    test('null for >=6 chars', () => expect(Validators.password('abc123'), isNull));
    test('error for <6 chars', () => expect(Validators.password('abc'), isNotNull));
  });

  group('Validators.name', () {
    test('null for >=2 chars', () => expect(Validators.name('Jo'), isNull));
    test('error for empty', () => expect(Validators.name(''), isNotNull));
    test('error for 1 char', () => expect(Validators.name('J'), isNotNull));
  });

  group('Validators.passwordStrength', () {
    test('0 for empty', () => expect(Validators.passwordStrength(''), 0));
    test('1 for 6+ chars only', () => expect(Validators.passwordStrength('abcdef'), 1));
    test('3 for mixed case + digit', () => expect(Validators.passwordStrength('Abcde1'), 3));
    test('4 for strong password', () => expect(Validators.passwordStrength('Abcdefgh1!'), 4));
  });
}
```

- [ ] Run: `flutter test test/core/utils/validators_test.dart` — expect FAIL (file missing)

- [ ] Create `lib/core/utils/validators.dart`

```dart
class Validators {
  Validators._();

  static String? email(String? v) {
    if (v == null || v.isEmpty) return 'Email is required';
    final ok = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(v);
    return ok ? null : 'Enter a valid email';
  }

  static String? password(String? v) {
    if (v == null || v.length < 6) return 'Password must be at least 6 characters';
    return null;
  }

  static String? name(String? v) {
    if (v == null || v.trim().length < 2) return 'Name must be at least 2 characters';
    return null;
  }

  static int passwordStrength(String v) {
    int s = 0;
    if (v.length >= 6) s++;
    if (v.length >= 10) s++;
    if (RegExp(r'[A-Z]').hasMatch(v) && RegExp(r'[a-z]').hasMatch(v)) s++;
    if (RegExp(r'\d').hasMatch(v) || RegExp(r'[^A-Za-z0-9]').hasMatch(v)) s++;
    return s;
  }
}
```

- [ ] Run: `flutter test test/core/utils/validators_test.dart` — expect PASS
- [ ] Commit: `git add lib/core/error lib/core/utils test/core && git commit -m "feat: error types, validators (TDD)"`

---

## Task 3: Core widgets

**Files:** `lib/core/widgets/app_button.dart`, `app_text_field.dart`, `app_checkbox.dart`, `brand_mark.dart`, `screen_card.dart`

- [ ] Create `lib/core/widgets/app_button.dart`

```dart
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
                    width: 18, height: 18,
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
```

- [ ] Create `lib/core/widgets/app_text_field.dart`

```dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../config/palette_config.dart';

class AppTextField extends StatefulWidget {
  final String placeholder;
  final TextEditingController controller;
  final Widget? leadingIcon;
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
    _focus = FocusNode()..addListener(() => setState(() => _focused = _focus.hasFocus));
  }

  @override
  void dispose() { _focus.dispose(); super.dispose(); }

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
              color: hasError ? AppColors.error : _focused ? palette.accent : AppColors.fieldBorder,
              width: 1.5,
            ),
          ),
          child: Row(children: [
            if (widget.leadingIcon != null)
              Padding(
                padding: const EdgeInsets.only(left: 16),
                child: IconTheme(
                  data: IconThemeData(
                    color: _focused ? palette.accent : AppColors.body, size: 22,
                  ),
                  child: widget.leadingIcon!,
                ),
              ),
            Expanded(
              child: TextField(
                controller: widget.controller,
                focusNode: _focus,
                keyboardType: widget.keyboardType,
                obscureText: widget.obscureText,
                autofocus: widget.autoFocus,
                onChanged: widget.onChanged,
                style: const TextStyle(
                  fontSize: 15, fontWeight: FontWeight.w500,
                  letterSpacing: -0.1, color: AppColors.ink,
                ),
                decoration: InputDecoration(
                  hintText: widget.placeholder,
                  hintStyle: const TextStyle(color: AppColors.body, fontWeight: FontWeight.w400),
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16),
                ),
              ),
            ),
            if (widget.trailingWidget != null)
              Padding(padding: const EdgeInsets.only(right: 12), child: widget.trailingWidget!),
          ]),
        ),
        if (hasError) ...[
          const SizedBox(height: 6),
          Padding(
            padding: const EdgeInsets.only(left: 4),
            child: Text(widget.errorText!,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.error)),
          ),
        ],
      ],
    );
  }
}
```

- [ ] Create `lib/core/widgets/app_checkbox.dart`

```dart
import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../config/palette_config.dart';

class AppCheckbox extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  final Widget label;

  const AppCheckbox({super.key, required this.value, required this.onChanged, required this.label});

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<PaletteConfig>()!;
    return GestureDetector(
      onTap: () => onChanged(!value),
      behavior: HitTestBehavior.opaque,
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: 20, height: 20,
          decoration: BoxDecoration(
            color: value ? palette.accent : Colors.white,
            border: Border.all(color: value ? palette.accent : const Color(0xFFD6CEE6), width: 1.5),
            borderRadius: BorderRadius.circular(6),
          ),
          child: value
              ? const Icon(Icons.check, size: 13, color: Colors.white)
              : null,
        ),
        const SizedBox(width: 8),
        Flexible(child: DefaultTextStyle(
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: AppColors.inkSoft),
          child: label,
        )),
      ]),
    );
  }
}
```

- [ ] Create `lib/core/widgets/brand_mark.dart`

```dart
import 'package:flutter/material.dart';
import '../config/palette_config.dart';

class BrandMark extends StatelessWidget {
  final double size;
  final String? overrideName;

  const BrandMark({super.key, this.size = 28, this.overrideName});

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<PaletteConfig>()!;
    final color = palette.accent;
    // App name from route config — can be swapped to AppConfig provider later
    final name = overrideName ?? 'Personal Shopper';

    return Row(mainAxisSize: MainAxisSize.min, children: [
      _LogoIcon(size: size, color: color),
      const SizedBox(width: 8),
      Text(name,
        style: TextStyle(
          fontSize: size * 0.95, fontWeight: FontWeight.w700,
          color: color, letterSpacing: -0.6,
        )),
    ]);
  }
}

class _LogoIcon extends StatelessWidget {
  final double size;
  final Color color;
  const _LogoIcon({required this.size, required this.color});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size * 1.05, height: size * 1.05,
      child: CustomPaint(painter: _LogoPainter(color: color)),
    );
  }
}

class _LogoPainter extends CustomPainter {
  final Color color;
  const _LogoPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    // Rounded rect background
    final rr = RRect.fromLTRBR(0, 0, size.width, size.height, Radius.circular(size.width * 0.28));
    final bgPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topLeft, end: Alignment.bottomRight,
        colors: [color, color.withOpacity(0.55)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));
    canvas.drawRRect(rr, bgPaint);
    // Two overlapping circles
    canvas.drawCircle(Offset(size.width * 0.375, size.height * 0.5), size.width * 0.28, paint..color = Colors.white);
    canvas.drawCircle(Offset(size.width * 0.656, size.height * 0.5), size.width * 0.28, paint..color = Colors.white.withOpacity(0.55));
  }

  @override
  bool shouldRepaint(_LogoPainter old) => old.color != color;
}
```

- [ ] Create `lib/core/widgets/screen_card.dart`

```dart
import 'package:flutter/material.dart';

class ScreenCard extends StatelessWidget {
  final Widget child;
  final double horizontalPadding;

  const ScreenCard({super.key, required this.child, this.horizontalPadding = 28});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32), topRight: Radius.circular(32),
        ),
        boxShadow: [BoxShadow(color: Color(0x1A1F1245), blurRadius: 30, offset: Offset(0, -8))],
      ),
      padding: EdgeInsets.fromLTRB(horizontalPadding, 32, horizontalPadding, 24),
      child: child,
    );
  }
}
```

- [ ] Run `flutter analyze lib/core/widgets/` — expect no errors
- [ ] Commit: `git add lib/core/widgets && git commit -m "feat: core reusable widgets"`

---

## Task 4: Auth domain layer (TDD)

**Files:** `lib/features/auth/domain/`

- [ ] Create `lib/features/auth/domain/entities/user_entity.dart`

```dart
import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String id;
  final String name;
  final String email;
  final String role; // 'customer' | 'shopper'

  const UserEntity({required this.id, required this.name, required this.email, required this.role});

  @override
  List<Object?> get props => [id, name, email, role];
}
```

- [ ] Create `lib/features/auth/domain/repositories/auth_repository.dart`

```dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, UserEntity>> login({required String email, required String password});
  Future<Either<Failure, UserEntity>> register({required String name, required String email, required String password});
  Future<Either<Failure, String>> forgotPassword({required String email});
  Future<Either<Failure, bool>> verifyOtp({required String email, required String code});
}
```

- [ ] Create `lib/features/auth/domain/usecases/login_usecase.dart`

```dart
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class LoginParams extends Equatable {
  final String email;
  final String password;
  const LoginParams({required this.email, required this.password});
  @override List<Object?> get props => [email, password];
}

class LoginUseCase {
  final AuthRepository repository;
  const LoginUseCase(this.repository);
  Future<Either<Failure, UserEntity>> call(LoginParams p) =>
      repository.login(email: p.email, password: p.password);
}
```

- [ ] Create `lib/features/auth/domain/usecases/register_usecase.dart`

```dart
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/error/failures.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

class RegisterParams extends Equatable {
  final String name, email, password;
  const RegisterParams({required this.name, required this.email, required this.password});
  @override List<Object?> get props => [name, email, password];
}

class RegisterUseCase {
  final AuthRepository repository;
  const RegisterUseCase(this.repository);
  Future<Either<Failure, UserEntity>> call(RegisterParams p) =>
      repository.register(name: p.name, email: p.email, password: p.password);
}
```

- [ ] Create `lib/features/auth/domain/usecases/forgot_password_usecase.dart`

```dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

class ForgotPasswordUseCase {
  final AuthRepository repository;
  const ForgotPasswordUseCase(this.repository);
  Future<Either<Failure, String>> call(String email) => repository.forgotPassword(email: email);
}
```

- [ ] Create `lib/features/auth/domain/usecases/verify_otp_usecase.dart`

```dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../repositories/auth_repository.dart';

class VerifyOtpUseCase {
  final AuthRepository repository;
  const VerifyOtpUseCase(this.repository);
  Future<Either<Failure, bool>> call({required String email, required String code}) =>
      repository.verifyOtp(email: email, code: code);
}
```

- [ ] Write & run test `test/features/auth/domain/usecases/login_usecase_test.dart`

```dart
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_shopper/core/error/failures.dart';
import 'package:personal_shopper/features/auth/domain/entities/user_entity.dart';
import 'package:personal_shopper/features/auth/domain/repositories/auth_repository.dart';
import 'package:personal_shopper/features/auth/domain/usecases/login_usecase.dart';

class MockAuthRepository extends Mock implements AuthRepository {}

void main() {
  late LoginUseCase useCase;
  late MockAuthRepository mockRepo;
  const tUser = UserEntity(id: '1', name: 'Test', email: 'a@b.com', role: 'customer');
  const tParams = LoginParams(email: 'a@b.com', password: '123456');

  setUp(() { mockRepo = MockAuthRepository(); useCase = LoginUseCase(mockRepo); });

  test('returns UserEntity on success', () async {
    when(() => mockRepo.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenAnswer((_) async => const Right(tUser));
    final result = await useCase(tParams);
    expect(result, const Right(tUser));
  });

  test('returns ServerFailure on error', () async {
    when(() => mockRepo.login(email: any(named: 'email'), password: any(named: 'password')))
        .thenAnswer((_) async => const Left(ServerFailure('Invalid credentials')));
    final result = await useCase(tParams);
    expect(result, const Left(ServerFailure('Invalid credentials')));
  });
}
```

- [ ] Run: `flutter test test/features/auth/domain/` — expect PASS
- [ ] Commit: `git add lib/features/auth/domain test/features/auth/domain && git commit -m "feat: auth domain layer (TDD)"`

---

## Task 5: Auth data layer (stubs)

**Files:** `lib/features/auth/data/`

- [ ] Create `lib/features/auth/data/models/user_model.dart`

```dart
import '../../domain/entities/user_entity.dart';

class UserModel extends UserEntity {
  const UserModel({required super.id, required super.name, required super.email, required super.role});

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    id: json['id'].toString(),
    name: json['name'] as String,
    email: json['email'] as String,
    role: json['role'] as String? ?? 'customer',
  );

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'email': email, 'role': role};
}
```

- [ ] Create `lib/features/auth/data/models/auth_response_model.dart`

```dart
import 'user_model.dart';

class AuthResponseModel {
  final String token;
  final UserModel user;

  const AuthResponseModel({required this.token, required this.user});

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) => AuthResponseModel(
    token: json['token'] as String,
    user: UserModel.fromJson(json['user'] as Map<String, dynamic>),
  );
}
```

- [ ] Create `lib/features/auth/data/datasources/auth_remote_data_source.dart`

```dart
import '../models/auth_response_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthResponseModel> login({required String email, required String password});
  Future<AuthResponseModel> register({required String name, required String email, required String password});
  Future<String> forgotPassword({required String email});
  Future<bool> verifyOtp({required String email, required String code});
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  // TODO: inject Dio when Laravel API is ready
  const AuthRemoteDataSourceImpl();

  @override Future<AuthResponseModel> login({required String email, required String password}) =>
      throw UnimplementedError('Laravel API not yet integrated');

  @override Future<AuthResponseModel> register({required String name, required String email, required String password}) =>
      throw UnimplementedError('Laravel API not yet integrated');

  @override Future<String> forgotPassword({required String email}) =>
      throw UnimplementedError('Laravel API not yet integrated');

  @override Future<bool> verifyOtp({required String email, required String code}) =>
      throw UnimplementedError('Laravel API not yet integrated');
}
```

- [ ] Create `lib/features/auth/data/repositories/auth_repository_impl.dart`

```dart
import 'package:dartz/dartz.dart';
import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  const AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, UserEntity>> login({required String email, required String password}) async {
    try {
      final result = await remoteDataSource.login(email: email, password: password);
      return Right(result.user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on UnimplementedError {
      return const Left(ServerFailure('API not yet connected — stub only'));
    }
  }

  @override
  Future<Either<Failure, UserEntity>> register({required String name, required String email, required String password}) async {
    try {
      final result = await remoteDataSource.register(name: name, email: email, password: password);
      return Right(result.user);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on UnimplementedError {
      return const Left(ServerFailure('API not yet connected — stub only'));
    }
  }

  @override
  Future<Either<Failure, String>> forgotPassword({required String email}) async {
    try {
      final msg = await remoteDataSource.forgotPassword(email: email);
      return Right(msg);
    } on UnimplementedError {
      return const Left(ServerFailure('API not yet connected — stub only'));
    }
  }

  @override
  Future<Either<Failure, bool>> verifyOtp({required String email, required String code}) async {
    try {
      final ok = await remoteDataSource.verifyOtp(email: email, code: code);
      return Right(ok);
    } on UnimplementedError {
      return const Left(ServerFailure('API not yet connected — stub only'));
    }
  }
}
```

- [ ] Commit: `git add lib/features/auth/data && git commit -m "feat: auth data layer (stubs)"`

---

## Task 6: Auth Cubits (TDD)

**Files:** `lib/features/auth/presentation/cubits/`

- [ ] Create `lib/features/auth/presentation/cubits/login/login_state.dart`

```dart
import 'package:equatable/equatable.dart';
import '../../../domain/entities/user_entity.dart';

sealed class LoginState extends Equatable {
  const LoginState();
  @override List<Object?> get props => [];
}
class LoginInitial  extends LoginState { const LoginInitial(); }
class LoginLoading  extends LoginState { const LoginLoading(); }
class LoginSuccess  extends LoginState {
  final UserEntity user;
  const LoginSuccess(this.user);
  @override List<Object?> get props => [user];
}
class LoginFailure  extends LoginState {
  final String message;
  const LoginFailure(this.message);
  @override List<Object?> get props => [message];
}
```

- [ ] Create `lib/features/auth/presentation/cubits/login/login_cubit.dart`

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/login_usecase.dart';
import 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  final LoginUseCase _loginUseCase;
  LoginCubit(this._loginUseCase) : super(const LoginInitial());

  Future<void> login({required String email, required String password}) async {
    emit(const LoginLoading());
    final result = await _loginUseCase(LoginParams(email: email, password: password));
    result.fold(
      (failure) => emit(LoginFailure(failure.message)),
      (user)    => emit(LoginSuccess(user)),
    );
  }
}
```

- [ ] Create `lib/features/auth/presentation/cubits/register/register_state.dart`

```dart
import 'package:equatable/equatable.dart';
import '../../../domain/entities/user_entity.dart';

sealed class RegisterState extends Equatable {
  const RegisterState();
  @override List<Object?> get props => [];
}
class RegisterInitial extends RegisterState { const RegisterInitial(); }
class RegisterLoading extends RegisterState { const RegisterLoading(); }
class RegisterSuccess extends RegisterState {
  final UserEntity user;
  const RegisterSuccess(this.user);
  @override List<Object?> get props => [user];
}
class RegisterFailure extends RegisterState {
  final String message;
  const RegisterFailure(this.message);
  @override List<Object?> get props => [message];
}
```

- [ ] Create `lib/features/auth/presentation/cubits/register/register_cubit.dart`

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/register_usecase.dart';
import 'register_state.dart';

class RegisterCubit extends Cubit<RegisterState> {
  final RegisterUseCase _useCase;
  RegisterCubit(this._useCase) : super(const RegisterInitial());

  Future<void> register({required String name, required String email, required String password}) async {
    emit(const RegisterLoading());
    final result = await _useCase(RegisterParams(name: name, email: email, password: password));
    result.fold(
      (f) => emit(RegisterFailure(f.message)),
      (u) => emit(RegisterSuccess(u)),
    );
  }
}
```

- [ ] Create `lib/features/auth/presentation/cubits/forgot_password/forgot_password_state.dart`

```dart
import 'package:equatable/equatable.dart';

sealed class ForgotPasswordState extends Equatable {
  const ForgotPasswordState();
  @override List<Object?> get props => [];
}
class ForgotPasswordInitial extends ForgotPasswordState { const ForgotPasswordInitial(); }
class ForgotPasswordLoading extends ForgotPasswordState { const ForgotPasswordLoading(); }
class ForgotPasswordSuccess extends ForgotPasswordState {
  final String email;
  const ForgotPasswordSuccess(this.email);
  @override List<Object?> get props => [email];
}
class ForgotPasswordFailure extends ForgotPasswordState {
  final String message;
  const ForgotPasswordFailure(this.message);
  @override List<Object?> get props => [message];
}
```

- [ ] Create `lib/features/auth/presentation/cubits/forgot_password/forgot_password_cubit.dart`

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/forgot_password_usecase.dart';
import 'forgot_password_state.dart';

class ForgotPasswordCubit extends Cubit<ForgotPasswordState> {
  final ForgotPasswordUseCase _useCase;
  ForgotPasswordCubit(this._useCase) : super(const ForgotPasswordInitial());

  Future<void> sendResetCode(String email) async {
    emit(const ForgotPasswordLoading());
    final result = await _useCase(email);
    result.fold(
      (f) => emit(ForgotPasswordFailure(f.message)),
      (_) => emit(ForgotPasswordSuccess(email)),
    );
  }
}
```

- [ ] Create `lib/features/auth/presentation/cubits/otp/otp_state.dart`

```dart
import 'package:equatable/equatable.dart';

sealed class OtpState extends Equatable {
  const OtpState();
  @override List<Object?> get props => [];
}
class OtpInitial extends OtpState { const OtpInitial(); }
class OtpLoading extends OtpState { const OtpLoading(); }
class OtpSuccess extends OtpState { const OtpSuccess(); }
class OtpFailure extends OtpState {
  final String message;
  const OtpFailure(this.message);
  @override List<Object?> get props => [message];
}
```

- [ ] Create `lib/features/auth/presentation/cubits/otp/otp_cubit.dart`

```dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/usecases/verify_otp_usecase.dart';
import 'otp_state.dart';

class OtpCubit extends Cubit<OtpState> {
  final VerifyOtpUseCase _useCase;
  OtpCubit(this._useCase) : super(const OtpInitial());

  Future<void> verify({required String email, required String code}) async {
    emit(const OtpLoading());
    final result = await _useCase(email: email, code: code);
    result.fold(
      (f) => emit(OtpFailure(f.message)),
      (_) => emit(const OtpSuccess()),
    );
  }
}
```

- [ ] Write cubit test `test/features/auth/presentation/cubits/login_cubit_test.dart`

```dart
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:personal_shopper/core/error/failures.dart';
import 'package:personal_shopper/features/auth/domain/entities/user_entity.dart';
import 'package:personal_shopper/features/auth/domain/usecases/login_usecase.dart';
import 'package:personal_shopper/features/auth/presentation/cubits/login/login_cubit.dart';
import 'package:personal_shopper/features/auth/presentation/cubits/login/login_state.dart';

class MockLoginUseCase extends Mock implements LoginUseCase {}

void main() {
  late LoginCubit cubit;
  late MockLoginUseCase mockUseCase;
  const tUser = UserEntity(id: '1', name: 'Test', email: 'a@b.com', role: 'customer');

  setUp(() {
    mockUseCase = MockLoginUseCase();
    cubit = LoginCubit(mockUseCase);
    registerFallbackValue(const LoginParams(email: '', password: ''));
  });
  tearDown(() => cubit.close());

  test('initial state is LoginInitial', () => expect(cubit.state, const LoginInitial()));

  blocTest<LoginCubit, LoginState>(
    'emits [Loading, Success] on success',
    build: () {
      when(() => mockUseCase(any())).thenAnswer((_) async => const Right(tUser));
      return cubit;
    },
    act: (c) => c.login(email: 'a@b.com', password: '123456'),
    expect: () => [const LoginLoading(), const LoginSuccess(tUser)],
  );

  blocTest<LoginCubit, LoginState>(
    'emits [Loading, Failure] on error',
    build: () {
      when(() => mockUseCase(any()))
          .thenAnswer((_) async => const Left(ServerFailure('Invalid credentials')));
      return cubit;
    },
    act: (c) => c.login(email: 'a@b.com', password: 'wrong'),
    expect: () => [const LoginLoading(), const LoginFailure('Invalid credentials')],
  );
}
```

- [ ] Run: `flutter test test/features/auth/presentation/cubits/` — expect PASS
- [ ] Commit: `git add lib/features/auth/presentation/cubits test/features/auth/presentation && git commit -m "feat: auth cubits (TDD)"`

---

## Task 7: Auth-specific widgets

**Files:** `lib/features/auth/presentation/widgets/`

- [ ] Create `lib/features/auth/presentation/widgets/hero_illustration.dart`

```dart
import 'package:flutter/material.dart';
import '../../../../core/config/palette_config.dart';

enum HeroVariant { welcome, register, forgot, checkEmail, success, intro1, intro2, intro3 }

class HeroIllustration extends StatelessWidget {
  final HeroVariant variant;
  const HeroIllustration({super.key, required this.variant});

  @override
  Widget build(BuildContext context) {
    final p = Theme.of(context).extension<PaletteConfig>()!;
    return SizedBox.expand(child: _buildHero(p));
  }

  Widget _buildHero(PaletteConfig p) {
    return Stack(fit: StackFit.expand, children: [
      // Gradient backdrop
      Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft, end: Alignment.bottomRight,
            colors: [p.light, p.accentDeep, p.accent],
          ),
        ),
      ),
      // Subtle diagonal weave texture
      Opacity(
        opacity: 0.06,
        child: Container(
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: NetworkImage('data:image/png;base64,'), // transparent fallback
              repeat: ImageRepeat.repeat,
            ),
          ),
        ),
      ),
      // Soft blob — top left
      Positioned(
        left: -30, top: -20,
        child: Container(
          width: 140, height: 140,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: p.pale.withOpacity(0.55),
          ),
        ),
      ),
      // Soft blob — top right
      Positioned(
        right: -20, top: 20,
        child: Container(
          width: 110, height: 110,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: p.light.withOpacity(0.7),
          ),
        ),
      ),
      // Central decorative element per variant
      Center(child: _centralElement(p)),
    ]);
  }

  Widget _centralElement(PaletteConfig p) {
    switch (variant) {
      case HeroVariant.welcome:
        return _ShoppingBag(p: p);
      case HeroVariant.register:
        return _RegisterDecor(p: p);
      case HeroVariant.forgot:
      case HeroVariant.checkEmail:
        return _MailDecor(p: p);
      case HeroVariant.success:
        return _SuccessDecor(p: p);
      case HeroVariant.intro1:
        return _IntroDecor1(p: p);
      case HeroVariant.intro2:
        return _IntroDecor2(p: p);
      case HeroVariant.intro3:
        return _IntroDecor3(p: p);
    }
  }
}

class _ShoppingBag extends StatelessWidget {
  final PaletteConfig p;
  const _ShoppingBag({required this.p});
  @override
  Widget build(BuildContext context) {
    return Column(mainAxisSize: MainAxisSize.min, children: [
      // Handles
      Row(mainAxisSize: MainAxisSize.min, children: [
        _Handle(), const SizedBox(width: 16), _Handle(),
      ]),
      // Bag body
      Container(
        width: 130, height: 140,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.92),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: p.accentDeep.withOpacity(0.25), blurRadius: 28, offset: const Offset(0, 12))],
        ),
        child: Center(
          child: Icon(Icons.shopping_bag_outlined, size: 52, color: p.accent),
        ),
      ),
    ]);
  }
}

class _Handle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36, height: 44,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFFDE3C1), width: 8),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(20), topRight: Radius.circular(20),
        ),
      ),
    );
  }
}

class _RegisterDecor extends StatelessWidget {
  final PaletteConfig p;
  const _RegisterDecor({required this.p});
  @override
  Widget build(BuildContext context) => Container(
    width: 90, height: 90,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.9),
      shape: BoxShape.circle,
      boxShadow: [BoxShadow(color: p.accent.withOpacity(0.25), blurRadius: 24, offset: const Offset(0, 10))],
    ),
    child: Icon(Icons.person_add_outlined, size: 44, color: p.accent),
  );
}

class _MailDecor extends StatelessWidget {
  final PaletteConfig p;
  const _MailDecor({required this.p});
  @override
  Widget build(BuildContext context) => Container(
    width: 90, height: 90,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.9),
      borderRadius: BorderRadius.circular(22),
      boxShadow: [BoxShadow(color: p.accent.withOpacity(0.25), blurRadius: 24, offset: const Offset(0, 10))],
    ),
    child: Icon(Icons.mail_outline_rounded, size: 44, color: p.accent),
  );
}

class _SuccessDecor extends StatelessWidget {
  final PaletteConfig p;
  const _SuccessDecor({required this.p});
  @override
  Widget build(BuildContext context) => Container(
    width: 100, height: 100,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.9),
      shape: BoxShape.circle,
      boxShadow: [BoxShadow(color: p.accent.withOpacity(0.3), blurRadius: 28, offset: const Offset(0, 12))],
    ),
    child: Icon(Icons.check_circle_outline_rounded, size: 52, color: p.accent),
  );
}

class _IntroDecor1 extends StatelessWidget {
  final PaletteConfig p;
  const _IntroDecor1({required this.p});
  @override
  Widget build(BuildContext context) => Container(
    width: 110, height: 110,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.9),
      borderRadius: BorderRadius.circular(28),
    ),
    child: Icon(Icons.storefront_outlined, size: 56, color: p.accent),
  );
}

class _IntroDecor2 extends StatelessWidget {
  final PaletteConfig p;
  const _IntroDecor2({required this.p});
  @override
  Widget build(BuildContext context) => Container(
    width: 110, height: 110,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.9),
      borderRadius: BorderRadius.circular(28),
    ),
    child: Icon(Icons.tune_rounded, size: 56, color: p.accent),
  );
}

class _IntroDecor3 extends StatelessWidget {
  final PaletteConfig p;
  const _IntroDecor3({required this.p});
  @override
  Widget build(BuildContext context) => Container(
    width: 110, height: 110,
    decoration: BoxDecoration(
      color: Colors.white.withOpacity(0.9),
      borderRadius: BorderRadius.circular(28),
    ),
    child: Icon(Icons.local_shipping_outlined, size: 56, color: p.accent),
  );
}
```

- [ ] Create `lib/features/auth/presentation/widgets/hero_split_layout.dart`

```dart
import 'package:flutter/material.dart';

class HeroSplitLayout extends StatelessWidget {
  final double heroHeight;
  final Widget hero;
  final Widget card;
  final VoidCallback? onBack;

  const HeroSplitLayout({
    super.key,
    required this.heroHeight,
    required this.hero,
    required this.card,
    this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      SizedBox(
        height: heroHeight,
        child: Stack(fit: StackFit.expand, children: [
          hero,
          if (onBack != null)
            Positioned(
              top: 60, left: 20,
              child: _BackButton(onTap: onBack!),
            ),
        ]),
      ),
      Expanded(
        child: Transform.translate(
          offset: const Offset(0, -32),
          child: card,
        ),
      ),
    ]);
  }
}

class _BackButton extends StatelessWidget {
  final VoidCallback onTap;
  const _BackButton({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40, height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.92),
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [BoxShadow(color: Color(0x1F000000), blurRadius: 14, offset: Offset(0, 4))],
        ),
        child: const Icon(Icons.chevron_left_rounded, color: Color(0xFF1A1430), size: 24),
      ),
    );
  }
}
```

- [ ] Create `lib/features/auth/presentation/widgets/social_button.dart`

```dart
import 'package:flutter/material.dart';

enum SocialProvider { google, apple }

class SocialButton extends StatelessWidget {
  final SocialProvider provider;
  final VoidCallback? onPressed; // null = placeholder / not yet wired

  const SocialButton({super.key, required this.provider, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isApple = provider == SocialProvider.apple;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        width: 56, height: 56,
        decoration: BoxDecoration(
          color: isApple ? const Color(0xFF1A1430) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: isApple ? const Color(0x801A1430) : const Color(0x2E000000),
              blurRadius: 14, offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(child: isApple ? _appleIcon() : _googleIcon()),
      ),
    );
  }

  Widget _googleIcon() => const Text('G',
    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: Color(0xFF4285F4)));

  Widget _appleIcon() => const Icon(Icons.apple, color: Colors.white, size: 24);
}
```

- [ ] Create `lib/features/auth/presentation/widgets/password_strength_bar.dart`

```dart
import 'package:flutter/material.dart';
import '../../../../core/utils/validators.dart';

class PasswordStrengthBar extends StatelessWidget {
  final String password;
  const PasswordStrengthBar({super.key, required this.password});

  static const _colors = [
    Color(0xFFECE6F5), // 0 - empty
    Color(0xFFE85A7A), // 1 - weak
    Color(0xFFF5A623), // 2 - okay
    Color(0xFF6B3DF5), // 3 - good
    Color(0xFF1FAE6B), // 4 - strong
  ];
  static const _labels = ['', 'Weak', 'Okay', 'Good', 'Strong'];

  @override
  Widget build(BuildContext context) {
    final strength = Validators.passwordStrength(password);
    final color = _colors[strength];

    return Row(children: [
      Expanded(
        child: Row(children: List.generate(4, (i) => Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: i < 3 ? 4 : 0),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 4,
              decoration: BoxDecoration(
                color: i < strength ? color : const Color(0xFFECE6F5),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
        ))),
      ),
      const SizedBox(width: 8),
      SizedBox(
        width: 48,
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Text(
            key: ValueKey(strength),
            strength > 0 ? _labels[strength] : '',
            textAlign: TextAlign.right,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: color),
          ),
        ),
      ),
    ]);
  }
}
```

- [ ] Create `lib/features/auth/presentation/widgets/otp_input_row.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/config/palette_config.dart';
import '../../../../core/constants/app_colors.dart';

class OtpInputRow extends StatefulWidget {
  final ValueChanged<String> onChanged; // called every change
  final ValueChanged<String> onCompleted; // called when all 6 digits filled

  const OtpInputRow({super.key, required this.onChanged, required this.onCompleted});

  @override
  State<OtpInputRow> createState() => _OtpInputRowState();
}

class _OtpInputRowState extends State<OtpInputRow> {
  final _controllers = List.generate(6, (_) => TextEditingController());
  final _focusNodes  = List.generate(6, (_) => FocusNode());

  @override
  void dispose() {
    for (final c in _controllers) c.dispose();
    for (final f in _focusNodes) f.dispose();
    super.dispose();
  }

  void _onChanged(int index, String value) {
    if (value.length > 1) {
      _controllers[index].text = value.substring(value.length - 1);
    }
    setState(() {});
    final code = _controllers.map((c) => c.text).join();
    widget.onChanged(code);
    if (value.isNotEmpty && index < 5) {
      _focusNodes[index + 1].requestFocus();
    }
    if (code.length == 6 && !code.contains('')) {
      widget.onCompleted(code);
    }
  }

  @override
  Widget build(BuildContext context) {
    final palette = Theme.of(context).extension<PaletteConfig>()!;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(6, (i) => Padding(
        padding: EdgeInsets.only(right: i < 5 ? 8 : 0),
        child: _OtpBox(
          controller: _controllers[i],
          focusNode: _focusNodes[i],
          accent: palette.accent,
          onChanged: (v) => _onChanged(i, v),
          onBackspace: () {
            if (_controllers[i].text.isEmpty && i > 0) {
              _controllers[i - 1].clear();
              _focusNodes[i - 1].requestFocus();
              setState(() {});
            }
          },
        ),
      )),
    );
  }
}

class _OtpBox extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final Color accent;
  final ValueChanged<String> onChanged;
  final VoidCallback onBackspace;

  const _OtpBox({
    required this.controller, required this.focusNode, required this.accent,
    required this.onChanged, required this.onBackspace,
  });

  @override
  Widget build(BuildContext context) {
    final filled = controller.text.isNotEmpty;
    return Container(
      width: 44, height: 54,
      decoration: BoxDecoration(
        color: filled ? Colors.white : AppColors.field,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: filled ? accent : AppColors.fieldBorder, width: 1.5),
      ),
      child: KeyboardListener(
        focusNode: FocusNode(),
        onKeyEvent: (e) {
          if (e is KeyDownEvent && e.logicalKey == LogicalKeyboardKey.backspace) onBackspace();
        },
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          maxLength: 1,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          style: const TextStyle(
            fontSize: 22, fontWeight: FontWeight.w700, color: AppColors.ink,
          ),
          decoration: const InputDecoration(counterText: '', border: InputBorder.none),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
```

- [ ] Commit: `git add lib/features/auth/presentation/widgets && git commit -m "feat: auth-specific widgets"`

---

## Task 8: Auth pages

**Files:** `lib/features/auth/presentation/pages/`

- [ ] Create `lib/features/auth/presentation/pages/intro_page.dart`

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/config/palette_config.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/brand_mark.dart';
import '../../../../core/widgets/screen_card.dart';
import '../widgets/hero_illustration.dart';

const _slides = [
  (
    variant: HeroVariant.intro1,
    title: 'Find your trusted personal shopper',
    body: 'Connect with verified shoppers in your area who handle grocery runs so you don\'t have to.',
  ),
  (
    variant: HeroVariant.intro2,
    title: 'Your list, handled your way',
    body: 'Add items, attach photos, and chat directly with your shopper for a personalised experience.',
  ),
  (
    variant: HeroVariant.intro3,
    title: 'Delivered fresh to your door',
    body: 'Pay securely in-app. Your money is held safely until your groceries arrive.',
  ),
];

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});
  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  int _step = 0;

  Future<void> _finish() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('intro_seen', true);
    if (mounted) context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    final slide = _slides[_step];
    final isLast = _step == _slides.length - 1;
    final palette = Theme.of(context).extension<PaletteConfig>()!;

    return Scaffold(
      body: Stack(children: [
        Column(children: [
          Expanded(
            flex: 6,
            child: HeroIllustration(variant: slide.variant),
          ),
          Expanded(
            flex: 5,
            child: Transform.translate(
              offset: const Offset(0, -32),
              child: ScreenCard(
                child: Column(children: [
                  const BrandMark(size: 20),
                  const SizedBox(height: 14),
                  Text(slide.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700, letterSpacing: -0.6, color: AppColors.ink, height: 1.2)),
                  const SizedBox(height: 12),
                  Text(slide.body,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 14.5, color: AppColors.body, height: 1.5)),
                  const SizedBox(height: 24),
                  // Page dots
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(
                    _slides.length, (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      height: 6, width: i == _step ? 22 : 6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(3),
                        color: i == _step ? palette.accent : const Color(0xFFE2DBEF),
                      ),
                    ),
                  )),
                  const Spacer(),
                  AppButton(
                    label: isLast ? 'Get started' : 'Next',
                    onPressed: isLast ? _finish : () => setState(() => _step++),
                  ),
                ]),
              ),
            ),
          ),
        ]),
        // Skip button
        Positioned(
          top: 50, right: 20,
          child: SafeArea(
            child: GestureDetector(
              onTap: _finish,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.92),
                  borderRadius: BorderRadius.circular(999),
                  boxShadow: const [BoxShadow(color: Color(0x1F000000), blurRadius: 14, offset: Offset(0, 4))],
                ),
                child: const Text('Skip', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink)),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
```

- [ ] Create `lib/features/auth/presentation/pages/login_page.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/brand_mark.dart';
import '../../../../core/widgets/screen_card.dart';
import '../cubits/login/login_cubit.dart';
import '../cubits/login/login_state.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';
import '../widgets/social_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _showPw    = false;
  bool _remember  = true;
  bool _submitted = false;

  bool get _valid =>
      Validators.email(_emailCtrl.text) == null &&
      Validators.password(_passwordCtrl.text) == null;

  @override
  void dispose() {
    _emailCtrl.dispose(); _passwordCtrl.dispose(); super.dispose();
  }

  void _submit(BuildContext context) {
    setState(() => _submitted = true);
    if (!_valid) return;
    context.read<LoginCubit>().login(email: _emailCtrl.text.trim(), password: _passwordCtrl.text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is LoginSuccess) context.go('/home');
        if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: HeroSplitLayout(
            heroHeight: 300,
            hero: const HeroIllustration(variant: HeroVariant.welcome),
            card: ScreenCard(
              child: SingleChildScrollView(
                child: Column(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  const BrandMark(size: 26),
                  const SizedBox(height: 18),
                  const Text('Welcome back',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: -0.8, color: AppColors.ink)),
                  const SizedBox(height: 8),
                  const Text('Sign in to manage your grocery orders.',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: AppColors.body, height: 1.45)),
                  const SizedBox(height: 24),
                  AppTextField(
                    placeholder: 'Email address',
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    leadingIcon: const Icon(Icons.mail_outline_rounded),
                    errorText: _submitted ? Validators.email(_emailCtrl.text) : null,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    placeholder: 'Password',
                    controller: _passwordCtrl,
                    obscureText: !_showPw,
                    leadingIcon: const Icon(Icons.lock_outline_rounded),
                    errorText: _submitted ? Validators.password(_passwordCtrl.text) : null,
                    onChanged: (_) => setState(() {}),
                    trailingWidget: IconButton(
                      icon: Icon(_showPw ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: AppColors.body, size: 20),
                      onPressed: () => setState(() => _showPw = !_showPw),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    AppCheckbox(
                      value: _remember,
                      onChanged: (v) => setState(() => _remember = v),
                      label: const Text('Remember me'),
                    ),
                    TextButton(
                      onPressed: () => context.push('/forgot-password'),
                      child: Text('Forgot password?',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
                          color: Theme.of(context).primaryColor)),
                    ),
                  ]),
                  const SizedBox(height: 4),
                  BlocBuilder<LoginCubit, LoginState>(
                    builder: (ctx, state) => AppButton(
                      label: 'Let\'s start',
                      isLoading: state is LoginLoading,
                      onPressed: _valid ? () => _submit(ctx) : null,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(children: [
                    const Expanded(child: Divider(color: Color(0xFFECE6F5))),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: Text('Or continue with', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: AppColors.body)),
                    ),
                    const Expanded(child: Divider(color: Color(0xFFECE6F5))),
                  ]),
                  const SizedBox(height: 16),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const SocialButton(provider: SocialProvider.google),
                    const SizedBox(width: 12),
                    const SocialButton(provider: SocialProvider.apple),
                  ]),
                  const SizedBox(height: 20),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text('Don\'t have an account? ', style: TextStyle(fontSize: 13, color: AppColors.body)),
                    GestureDetector(
                      onTap: () => context.push('/register'),
                      child: Text('Sign up',
                        style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: Theme.of(context).primaryColor)),
                    ),
                  ]),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

- [ ] Create `lib/features/auth/presentation/pages/register_page.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_checkbox.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/screen_card.dart';
import '../cubits/register/register_cubit.dart';
import '../cubits/register/register_state.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';
import '../widgets/password_strength_bar.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});
  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _nameCtrl     = TextEditingController();
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _showPw    = false;
  bool _agreed    = false;
  bool _submitted = false;

  bool get _valid =>
      Validators.name(_nameCtrl.text) == null &&
      Validators.email(_emailCtrl.text) == null &&
      Validators.passwordStrength(_passwordCtrl.text) >= 2 &&
      _agreed;

  @override
  void dispose() {
    _nameCtrl.dispose(); _emailCtrl.dispose(); _passwordCtrl.dispose(); super.dispose();
  }

  void _submit(BuildContext context) {
    setState(() => _submitted = true);
    if (!_valid) return;
    context.read<RegisterCubit>().register(
      name: _nameCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).primaryColor;
    return BlocListener<RegisterCubit, RegisterState>(
      listener: (context, state) {
        if (state is RegisterSuccess) context.go('/auth-success');
        if (state is RegisterFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: HeroSplitLayout(
            heroHeight: 220,
            hero: const HeroIllustration(variant: HeroVariant.register),
            onBack: () => context.pop(),
            card: ScreenCard(
              child: SingleChildScrollView(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Create your account',
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700, letterSpacing: -0.6, color: AppColors.ink)),
                  const SizedBox(height: 8),
                  const Text('Get a personal shopper in 60 seconds.',
                    style: TextStyle(fontSize: 14, color: AppColors.body, height: 1.45)),
                  const SizedBox(height: 22),
                  AppTextField(
                    placeholder: 'Full name',
                    controller: _nameCtrl,
                    leadingIcon: const Icon(Icons.person_outline_rounded),
                    errorText: _submitted ? Validators.name(_nameCtrl.text) : null,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    placeholder: 'Email address',
                    controller: _emailCtrl,
                    keyboardType: TextInputType.emailAddress,
                    leadingIcon: const Icon(Icons.mail_outline_rounded),
                    errorText: _submitted ? Validators.email(_emailCtrl.text) : null,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  AppTextField(
                    placeholder: 'Create password',
                    controller: _passwordCtrl,
                    obscureText: !_showPw,
                    leadingIcon: const Icon(Icons.lock_outline_rounded),
                    onChanged: (_) => setState(() {}),
                    trailingWidget: IconButton(
                      icon: Icon(_showPw ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                        color: AppColors.body, size: 20),
                      onPressed: () => setState(() => _showPw = !_showPw),
                    ),
                  ),
                  const SizedBox(height: 10),
                  PasswordStrengthBar(password: _passwordCtrl.text),
                  const SizedBox(height: 16),
                  // Shopper info label
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF6F4FB),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFECE6F5)),
                    ),
                    child: Row(children: [
                      Icon(Icons.info_outline_rounded, size: 16, color: accent),
                      const SizedBox(width: 8),
                      const Expanded(
                        child: Text(
                          'Want to become a shopper? Register first, then request inside the app.',
                          style: TextStyle(fontSize: 12, color: AppColors.inkSoft, height: 1.4),
                        ),
                      ),
                    ]),
                  ),
                  const SizedBox(height: 18),
                  AppCheckbox(
                    value: _agreed,
                    onChanged: (v) => setState(() => _agreed = v),
                    label: RichText(
                      text: TextSpan(
                        style: const TextStyle(fontSize: 13, color: AppColors.inkSoft),
                        children: [
                          const TextSpan(text: 'I agree to '),
                          TextSpan(text: 'Terms', style: TextStyle(color: accent, fontWeight: FontWeight.w600)),
                          const TextSpan(text: ' and '),
                          TextSpan(text: 'Privacy Policy', style: TextStyle(color: accent, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  BlocBuilder<RegisterCubit, RegisterState>(
                    builder: (ctx, state) => AppButton(
                      label: 'Create account',
                      isLoading: state is RegisterLoading,
                      onPressed: _valid ? () => _submit(ctx) : null,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    const Text('Already have an account? ', style: TextStyle(fontSize: 13, color: AppColors.body)),
                    GestureDetector(
                      onTap: () => context.pop(),
                      child: Text('Log in', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: accent)),
                    ),
                  ]),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
```

- [ ] Create `lib/features/auth/presentation/pages/forgot_password_page.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/screen_card.dart';
import '../cubits/forgot_password/forgot_password_cubit.dart';
import '../cubits/forgot_password/forgot_password_state.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});
  @override State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _emailCtrl = TextEditingController();
  bool _submitted = false;

  bool get _valid => Validators.email(_emailCtrl.text) == null;

  @override void dispose() { _emailCtrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).primaryColor;
    return BlocListener<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordSuccess) {
          context.push('/verify-otp', extra: state.email);
        }
        if (state is ForgotPasswordFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: HeroSplitLayout(
            heroHeight: 260,
            hero: const HeroIllustration(variant: HeroVariant.forgot),
            onBack: () => context.pop(),
            card: ScreenCard(
              child: Column(children: [
                const Text('Forgot password?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: -0.8, color: AppColors.ink)),
                const SizedBox(height: 10),
                const Text('Enter the email linked to your account and we\'ll send a reset code.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: AppColors.body, height: 1.5)),
                const SizedBox(height: 26),
                AppTextField(
                  placeholder: 'Email address',
                  controller: _emailCtrl,
                  keyboardType: TextInputType.emailAddress,
                  leadingIcon: const Icon(Icons.mail_outline_rounded),
                  autoFocus: true,
                  errorText: _submitted ? Validators.email(_emailCtrl.text) : null,
                  onChanged: (_) => setState(() {}),
                ),
                const SizedBox(height: 22),
                BlocBuilder<ForgotPasswordCubit, ForgotPasswordState>(
                  builder: (ctx, state) => AppButton(
                    label: 'Send reset code',
                    isLoading: state is ForgotPasswordLoading,
                    onPressed: _valid ? () {
                      setState(() => _submitted = true);
                      ctx.read<ForgotPasswordCubit>().sendResetCode(_emailCtrl.text.trim());
                    } : null,
                  ),
                ),
                const Spacer(),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Text('Remembered it? ', style: TextStyle(fontSize: 13, color: AppColors.body)),
                  GestureDetector(
                    onTap: () => context.pop(),
                    child: Text('Back to login', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: accent)),
                  ),
                ]),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
```

- [ ] Create `lib/features/auth/presentation/pages/otp_page.dart`

```dart
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/config/palette_config.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/screen_card.dart';
import '../cubits/otp/otp_cubit.dart';
import '../cubits/otp/otp_state.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';
import '../widgets/otp_input_row.dart';

class OtpPage extends StatefulWidget {
  final String email;
  const OtpPage({super.key, required this.email});
  @override State<OtpPage> createState() => _OtpPageState();
}

class _OtpPageState extends State<OtpPage> {
  String _code = '';
  int _seconds = 39;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_seconds > 0) setState(() => _seconds--);
      else _timer?.cancel();
    });
  }

  @override
  void dispose() { _timer?.cancel(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final accent = Theme.of(context).extension<PaletteConfig>()!.accent;
    final full = _code.length == 6;

    return BlocListener<OtpCubit, OtpState>(
      listener: (context, state) {
        if (state is OtpSuccess) context.go('/auth-success');
        if (state is OtpFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: HeroSplitLayout(
            heroHeight: 260,
            hero: const HeroIllustration(variant: HeroVariant.checkEmail),
            onBack: () => context.pop(),
            card: ScreenCard(
              child: Column(children: [
                const Text('Check your email',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, letterSpacing: -0.8, color: AppColors.ink)),
                const SizedBox(height: 10),
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: const TextStyle(fontSize: 14, color: AppColors.body, height: 1.5),
                    children: [
                      const TextSpan(text: 'Enter the 6-digit code we sent to\n'),
                      TextSpan(text: widget.email,
                        style: TextStyle(color: accent, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
                const SizedBox(height: 26),
                OtpInputRow(
                  onChanged: (v) => setState(() => _code = v),
                  onCompleted: (v) => setState(() => _code = v),
                ),
                const SizedBox(height: 18),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Text('Didn\'t receive it? ', style: TextStyle(fontSize: 13, color: AppColors.body)),
                  GestureDetector(
                    onTap: _seconds > 0 ? null : () { setState(() => _seconds = 39); _startTimer(); },
                    child: Text(
                      _seconds > 0
                          ? 'Resend in 00:${_seconds.toString().padLeft(2, '0')}s'
                          : 'Send again',
                      style: TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w600,
                        color: _seconds > 0 ? const Color(0xFFA8A0BB) : accent,
                      ),
                    ),
                  ),
                ]),
                const Spacer(),
                BlocBuilder<OtpCubit, OtpState>(
                  builder: (ctx, state) => AppButton(
                    label: 'Verify code',
                    isLoading: state is OtpLoading,
                    onPressed: full ? () => ctx.read<OtpCubit>().verify(email: widget.email, code: _code) : null,
                  ),
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }
}
```

- [ ] Create `lib/features/auth/presentation/pages/auth_success_page.dart`

```dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/brand_mark.dart';
import '../../../../core/widgets/screen_card.dart';
import '../widgets/hero_illustration.dart';
import '../widgets/hero_split_layout.dart';

class AuthSuccessPage extends StatelessWidget {
  const AuthSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: HeroSplitLayout(
          heroHeight: 320,
          hero: const HeroIllustration(variant: HeroVariant.success),
          card: ScreenCard(
            child: Column(children: [
              const Text('You\'re all set!',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.w700, letterSpacing: -0.8, color: AppColors.ink)),
              const SizedBox(height: 12),
              const Text('Welcome to Personal Shopper. Let\'s find you a trusted shopper.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14.5, color: AppColors.body, height: 1.55)),
              const SizedBox(height: 28),
              // Decorative starter tiles
              Row(children: [
                for (final pair in [
                  [const Color(0xFFFDE3C1), const Color(0xFFF6A878)],
                  [const Color(0xFFDBE5FF), const Color(0xFF8AA6F7)],
                  [const Color(0xFFFFD9E6), const Color(0xFFF47BA6)],
                ])
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: AspectRatio(
                        aspectRatio: 3 / 4,
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            gradient: LinearGradient(
                              begin: Alignment.topCenter, end: Alignment.bottomCenter,
                              colors: [pair[0], pair[1]],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
              ]),
              const SizedBox(height: 28),
              AppButton(label: 'Start exploring', onPressed: () => context.go('/home')),
              const SizedBox(height: 14),
              TextButton(
                onPressed: () => context.go('/login'),
                child: const Text('Back to login', style: TextStyle(fontSize: 13, color: AppColors.body)),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}
```

- [ ] Commit: `git add lib/features/auth/presentation/pages && git commit -m "feat: auth pages"`

---

## Task 9: DI, Navigation, App wiring

- [ ] Create `lib/core/network/api_client.dart`

```dart
import 'package:dio/dio.dart';

class ApiClient {
  late final Dio dio;

  ApiClient() {
    dio = Dio(BaseOptions(
      baseUrl: 'https://api.personalshopper.app/api', // TODO: replace with real URL
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Accept': 'application/json', 'Content-Type': 'application/json'},
    ));
  }
}
```

- [ ] Create `lib/core/di/injection_container.dart`

```dart
import 'package:get_it/get_it.dart';
import '../network/api_client.dart';
import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/forgot_password_usecase.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/domain/usecases/verify_otp_usecase.dart';
import '../../features/auth/presentation/cubits/forgot_password/forgot_password_cubit.dart';
import '../../features/auth/presentation/cubits/login/login_cubit.dart';
import '../../features/auth/presentation/cubits/otp/otp_cubit.dart';
import '../../features/auth/presentation/cubits/register/register_cubit.dart';

final sl = GetIt.instance;

void configureDependencies() {
  // Network
  sl.registerLazySingleton(() => ApiClient());

  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(() => const AuthRemoteDataSourceImpl());

  // Repositories
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));

  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => ForgotPasswordUseCase(sl()));
  sl.registerLazySingleton(() => VerifyOtpUseCase(sl()));

  // Cubits (factory = fresh instance each time)
  sl.registerFactory(() => LoginCubit(sl()));
  sl.registerFactory(() => RegisterCubit(sl()));
  sl.registerFactory(() => ForgotPasswordCubit(sl()));
  sl.registerFactory(() => OtpCubit(sl()));
}
```

- [ ] Create `lib/features/home/home_placeholder_page.dart`

```dart
import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/widgets/brand_mark.dart';

class HomePlaceholderPage extends StatelessWidget {
  const HomePlaceholderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const BrandMark(size: 32),
          const SizedBox(height: 16),
          const Text('Home — coming next release',
            style: TextStyle(fontSize: 14, color: AppColors.body)),
        ]),
      ),
    );
  }
}
```

- [ ] Create `lib/app.dart`

```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'core/config/app_config.dart';
import 'core/di/injection_container.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/presentation/cubits/forgot_password/forgot_password_cubit.dart';
import 'features/auth/presentation/cubits/login/login_cubit.dart';
import 'features/auth/presentation/cubits/otp/otp_cubit.dart';
import 'features/auth/presentation/cubits/register/register_cubit.dart';
import 'features/auth/presentation/pages/auth_success_page.dart';
import 'features/auth/presentation/pages/forgot_password_page.dart';
import 'features/auth/presentation/pages/intro_page.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/otp_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/home/home_placeholder_page.dart';

GoRouter _buildRouter() => GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      redirect: (context, state) async {
        final prefs = await SharedPreferences.getInstance();
        return (prefs.getBool('intro_seen') ?? false) ? '/login' : '/intro';
      },
    ),
    GoRoute(path: '/intro',    builder: (_, __) => const IntroPage()),
    GoRoute(
      path: '/login',
      builder: (_, __) => BlocProvider(create: (_) => sl<LoginCubit>(), child: const LoginPage()),
    ),
    GoRoute(
      path: '/register',
      builder: (_, __) => BlocProvider(create: (_) => sl<RegisterCubit>(), child: const RegisterPage()),
    ),
    GoRoute(
      path: '/forgot-password',
      builder: (_, __) => BlocProvider(create: (_) => sl<ForgotPasswordCubit>(), child: const ForgotPasswordPage()),
    ),
    GoRoute(
      path: '/verify-otp',
      builder: (_, state) {
        final email = state.extra as String? ?? '';
        return BlocProvider(
          create: (_) => sl<OtpCubit>(),
          child: OtpPage(email: email),
        );
      },
    ),
    GoRoute(path: '/auth-success', builder: (_, __) => const AuthSuccessPage()),
    GoRoute(path: '/home',         builder: (_, __) => const HomePlaceholderPage()),
  ],
  errorBuilder: (_, state) => Scaffold(body: Center(child: Text(state.error.toString()))),
);

class PersonalShopperApp extends StatelessWidget {
  const PersonalShopperApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppConfig.defaults.appName,
      theme: AppTheme.fromConfig(AppConfig.defaults),
      routerConfig: _buildRouter(),
      debugShowCheckedModeBanner: false,
    );
  }
}
```

- [ ] Replace `lib/main.dart`

```dart
import 'package:flutter/material.dart';
import 'app.dart';
import 'core/di/injection_container.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  configureDependencies();
  runApp(const PersonalShopperApp());
}
```

- [ ] Run `flutter analyze` — fix any errors
- [ ] Commit: `git add lib/core/di lib/core/network lib/features/home lib/app.dart lib/main.dart && git commit -m "feat: DI, navigation, app wiring"`

---

## Task 10: Android setup + first run

- [ ] Open Android Studio → complete first-launch setup wizard (installs Android SDK)
- [ ] In Android Studio: **Device Manager → Create Virtual Device → Pixel 7 → API 34 (Android 14)**
- [ ] Run: `flutter doctor` — confirm Android SDK and emulator appear
- [ ] Run: `flutter run` in terminal with emulator booted
- [ ] Expected: intro screen appears on first launch; tapping through reaches login
- [ ] Commit: `git add . && git commit -m "chore: verified auth flow runs on Android emulator"`
