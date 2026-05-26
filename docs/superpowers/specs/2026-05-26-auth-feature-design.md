# Auth Feature — Design Spec
**Date:** 2026-05-26  
**Project:** Personal Shopper (Flutter frontend)  
**Scope:** Authentication screens — onboarding, login, register, forgot password, OTP, success  
**Architecture:** Clean Architecture + Cubit (BLoC/Cubit pattern) + Flutter MVVM guide  
**API backend:** Laravel REST (wired but not yet integrated in this release)

---

## 1. Overview

Implement the auth feature for the Personal Shopper Flutter app, based on the Stylr Auth HTML prototype from `~/Downloads/personal-assist-shopper/project/`. All screens must pixel-faithfully replicate the design's visual language (colors, typography, layout, components) using Flutter widgets.

The auth feature includes:
- **3 onboarding/intro screens** shown once on first launch (with skip)
- **Login screen** — email + password, remember me, forgot password link, social placeholders
- **Register screen** — name + email + password + password strength bar + shopper info label
- **Forgot password screen** — email input, send reset code
- **OTP verification screen** — 6-digit code boxes with countdown timer, resend
- **Success screen** — confirmation with starter picks tiles

---

## 2. Design Reference

**Source files:** `~/Downloads/personal-assist-shopper/project/`
- `Stylr Auth.html` — master prototype (entry point)
- `screens.jsx` — all screen components and auth flow routing
- `ui.jsx` — shared UI primitives (button, input, checkbox, brand mark, icons)
- `illustration.jsx` — gradient hero illustrations

**Key design specs:**
- **Canvas size:** 360 × 780px (phone, full-bleed, no bezel)
- **Font:** Plus Jakarta Sans (weights 400, 500, 600, 700, 800)
- **Text colors:** Ink `#1a1430`, Secondary `#7b7390`, Soft ink `#5b5277`
- **Field bg:** `#f6f4fb`, Field border: `#ece6f5`
- **Error color:** `#e85a7a`
- **Background:** `#efeaf7`
- **Default palette:** Ocean Blue — accent `#2E7BE8`, deep `#247BD4`, light `#7BCFFF`, pale `#C7E3FF`
- **Screen card:** white, `borderRadius: 32px` (top corners only), pulls 32px up over hero, shadow `0 -8px 30px rgba(31,18,69,0.10)`
- **Input height:** 56px, `borderRadius: 16px`
- **Button height:** 56px, `borderRadius: 16px`, gradient from `accent` to `accentDeep`
- **Status bar overlay:** 36px tall, white text, 9:41 time, battery/signal icons

---

## 3. Architecture

### Layer Model

```
Presentation Layer (Cubit + Pages + Widgets)
        │
Domain Layer (Entities + Repositories (abstract) + Use Cases)
        │
Data Layer (Models + Data Sources + Repository Implementations)
        │
Laravel REST API (not yet wired — stubs return UnimplementedError)
```

### Folder Structure

```
lib/
├── core/
│   ├── config/
│   │   ├── app_config.dart            # AppConfig: appName + palette
│   │   └── palette_config.dart        # PaletteConfig: 24 palettes
│   ├── theme/
│   │   └── app_theme.dart             # ThemeData from AppConfig
│   ├── constants/
│   │   └── app_colors.dart            # Static color constants
│   ├── di/
│   │   └── injection_container.dart   # get_it setup
│   ├── error/
│   │   ├── failures.dart              # Sealed failure classes
│   │   └── exceptions.dart
│   ├── network/
│   │   └── api_client.dart            # Dio client (base URL, interceptors)
│   ├── widgets/                       # Reusable across all features
│   │   ├── app_button.dart            # Primary + ghost button
│   │   ├── app_text_field.dart        # Labeled input with icon, trailing, error
│   │   ├── app_checkbox.dart          # Custom checkbox
│   │   ├── brand_mark.dart            # Logo icon + app name text
│   │   └── screen_card.dart           # White card overlay (32px top radius)
│   └── utils/
│       └── validators.dart            # Email, password, name validators
├── features/
│   └── auth/
│       ├── data/
│       │   ├── datasources/
│       │   │   └── auth_remote_data_source.dart   # Dio calls (stubs for now)
│       │   ├── models/
│       │   │   ├── user_model.dart                # JSON ↔ UserEntity
│       │   │   └── auth_response_model.dart       # Token + user
│       │   └── repositories/
│       │       └── auth_repository_impl.dart
│       ├── domain/
│       │   ├── entities/
│       │   │   └── user_entity.dart               # Pure Dart, no JSON
│       │   ├── repositories/
│       │   │   └── auth_repository.dart           # Abstract interface
│       │   └── usecases/
│       │       ├── login_usecase.dart
│       │       ├── register_usecase.dart
│       │       ├── forgot_password_usecase.dart
│       │       └── verify_otp_usecase.dart
│       └── presentation/
│           ├── cubits/
│           │   ├── login/
│           │   │   ├── login_cubit.dart
│           │   │   └── login_state.dart
│           │   ├── register/
│           │   │   ├── register_cubit.dart
│           │   │   └── register_state.dart
│           │   ├── forgot_password/
│           │   │   ├── forgot_password_cubit.dart
│           │   │   └── forgot_password_state.dart
│           │   └── otp/
│           │       ├── otp_cubit.dart
│           │       └── otp_state.dart
│           ├── pages/
│           │   ├── intro_page.dart                # 3 onboarding slides (PageView)
│           │   ├── login_page.dart
│           │   ├── register_page.dart
│           │   ├── forgot_password_page.dart
│           │   ├── otp_page.dart
│           │   └── auth_success_page.dart
│           └── widgets/                           # Auth-specific only
│               ├── social_button.dart             # Google / Apple (UI only)
│               ├── hero_illustration.dart         # Gradient hero backdrop + shapes
│               ├── hero_split_layout.dart         # Hero on top, card below layout
│               ├── password_strength_bar.dart     # 4 bars + label
│               └── otp_input_row.dart             # 6 digit input boxes
├── app.dart                                       # MaterialApp + BlocProviders
└── main.dart
```

---

## 4. Color Theme System

### PaletteConfig

```dart
class PaletteConfig {
  final Color accent;       // Primary CTA, links, focused borders
  final Color accentDeep;   // Gradient bottom on buttons + hero
  final Color light;        // Hero backdrop light tone
  final Color pale;         // Hero backdrop pale tint (very light)
}
```

24 palettes are hardcoded as static constants (Purple, Sunset Coral, Ocean Blue, Mint Forest, Pink Blush, Deep Teal, Honey, Indigo Night, Lavender Dusk, Cherry, Olive Sage, Rose Gold, Slate Gray, Amber Sunset, Solid Red, Gold, Orange, Magenta, Maroon, Emerald, Cobalt, Plum, Turquoise, Burgundy).

Default palette: **Ocean Blue** (`accent: #2E7BE8`).

### AppConfig

```dart
class AppConfig {
  final String appName;        // "Personal Shopper" — later from API
  final PaletteConfig palette;
}
```

`app_theme.dart` builds `ThemeData` from `AppConfig.palette`. Changing `palette` triggers a full app rebuild via `AppConfigCubit` (future API-driven config will extend this same pattern).

### Non-configurable colors (always fixed)

| Token | Value | Usage |
|-------|-------|-------|
| ink | `#1a1430` | All headings and body text |
| inkSoft | `#5b5277` | Secondary labels |
| body | `#7b7390` | Subtitle / hint text |
| field | `#f6f4fb` | Input background |
| fieldBorder | `#ece6f5` | Input border (unfocused) |
| error | `#e85a7a` | Validation errors |
| bgPage | `#efeaf7` | App scaffold background |

---

## 5. Screens Detail

### 5.1 Intro / Onboarding (3 slides)
- Layout: `PageView` with 3 pages, no horizontal swipe (Next button only + Skip)
- Each page: full-bleed hero illustration (460px tall) + white card overlay
- Card contains: brand mark, title, body, page indicator dots, Next/Get Started button
- Skip button: top-right, frosted pill, jumps to Login
- Page dots: active = `accent` color + wider (22px), inactive = `#e2dbef` circle (6px)
- Last slide button text: "Get started" → navigates to Login
- First-launch detection: `SharedPreferences` key `intro_seen`; set `true` after skip or getting started

**Slide content:**
1. "Discover pieces that match your style" — HeroIntro1 illustration
2. "Personalize as you go" — HeroIntro2 illustration
3. "Get them delivered to your door" — HeroIntro3 illustration

*(Copy is from the design; it uses fashion/style language. This will be adapted to grocery context as part of copy review — flagged for product decision.)*

### 5.2 Login Screen
- Hero height: 300px (HeroWelcome — shopping bag with gradient)
- Card: brand mark centered, "Welcome back" h1, subtitle
- Fields: Email (mail icon), Password (lock icon + eye toggle)
- "Remember me" checkbox (left) + "Forgot password?" link (right)
- Primary button: "Let's start" — disabled until valid email + password ≥ 6 chars
- Divider: "Or continue with"
- Social buttons: Google + Apple (56×56, side by side, centered) — UI only, no action
- Bottom link: "Don't have an account? Sign up"

### 5.3 Register Screen
- Hero height: 220px (HeroRegister)
- Back button: top-left frosted pill → Login
- Card: "Create your account" h1, subtitle
- Fields: Full name (user icon), Email (mail icon), Password (lock icon + eye toggle)
- Password strength bar: 4 segments, colors: Weak `#e85a7a` → Okay `#f5a623` → Good `accent` → Strong `#1fae6b`
- Shopper info label: "Want to become a shopper? Register first, then request inside the app." (subtle info text, non-blocking)
- Terms checkbox: "I agree to [App Name]'s **Terms** and **Privacy Policy**" (accent-colored links)
- Primary button: "Create account" — disabled until name ≥ 2 chars + valid email + strength ≥ 2 + agreed
- Bottom link: "Already have an account? Log in"

### 5.4 Forgot Password Screen
- Hero height: 260px (HeroForgot)
- Back button → Login
- Card: "Forgot password?" h1 (centered), subtitle (centered)
- Email field
- "Send reset code" button — disabled until valid email
- Bottom link: "Remembered it? Back to login"

### 5.5 OTP / Check Email Screen
- Hero height: 260px (HeroCheckEmail)
- Back button → Forgot Password
- Card: "Check your email" h1 (centered), "Enter the 6-digit code we sent to **{email}**"
- 6 individual digit boxes: 44×54px, `borderRadius: 12px`, accent border when filled
  - Auto-advance focus on digit entry; backspace moves focus backward
  - `inputType: numeric`
- Resend countdown: "Resend in 00:XXs" (39 seconds default), becomes "Send again" link after countdown
- "Verify code" button — disabled until all 6 digits filled

### 5.6 Auth Success Screen
- Hero height: 320px (HeroSuccess)
- No back button
- Card: "You're all set!" h1 (centered), welcome message with app name
- Starter picks: 3 gradient tiles (aspect ratio 3:4) side by side — decorative only
- "Start exploring" button → navigates to `/home` (placeholder page for now)
- "Back to login" ghost button below

---

## 6. Shared Widget Specs (core/widgets/)

### AppButton
- Height: 56px, `borderRadius: 16px`, full width
- **Primary:** gradient `accent → accentDeep` (top to bottom), white text, colored glow shadow
- **Ghost:** transparent bg, `fieldBorder` border, `ink` text
- Press animation: `scale(0.97)` on pointer down
- Loading state: white spinning ring (18px, 2px border)
- Disabled: 0.55 opacity, no tap feedback

### AppTextField
- Height: 56px, `borderRadius: 16px`, bg `field`
- Border: 1.5px, `fieldBorder` unfocused → `accent` focused → `error` on error
- Leading icon: 22×22, `body` color unfocused → `accent` focused
- Trailing slot: for eye-toggle button (password fields)
- Error message: shown below in `error` color, 12sp, 500 weight

### AppCheckbox
- 20×20, `borderRadius: 6px`
- Checked: `accent` background + white checkmark SVG
- Unchecked: white bg + `#d6cee6` border

### BrandMark
- Geometric icon (rounded rect + two overlapping circles) + app name text
- Icon uses `accent` color with gradient + opacity variant
- Name text from `AppConfig.appName`
- Configurable `size` parameter

### ScreenCard
- `borderRadius: [32, 32, 0, 0]` (top corners only)
- Background: white
- Padding: 32px top, 28px horizontal, 24px bottom
- Shadow: `0 -8px 30px rgba(31,18,69,0.10)`
- Pulls 32px up over the hero image (negative top margin / Stack positioning)

---

## 7. Cubit State Pattern

All auth Cubits follow the same sealed state pattern:

```dart
sealed class [Screen]State extends Equatable {
  const [Screen]State();
  @override List<Object?> get props => [];
}

class [Screen]Initial extends [Screen]State {}
class [Screen]Loading extends [Screen]State {}
class [Screen]Success extends [Screen]State {
  final UserEntity? user;           // for login/register
  final String? message;            // for forgot/otp
}
class [Screen]Failure extends [Screen]State {
  final String message;
  const [Screen]Failure(this.message);
  @override List<Object?> get props => [message];
}
```

---

## 8. Navigation (go_router)

```
/                   → Redirect: intro_seen? /login : /intro
/intro              → IntroPage (first launch only)
/login              → LoginPage
/register           → RegisterPage
/forgot-password    → ForgotPasswordPage
/verify-otp         → OtpPage (receives email as extra param)
/auth-success       → AuthSuccessPage
/home               → Placeholder (future release)
```

Transitions: custom `FadeTransition` (matching the design's `screenFade` animation — 300ms ease-out).

---

## 9. Use Cases

Each use case follows the pattern:
```dart
class LoginUseCase {
  final AuthRepository repository;
  LoginUseCase(this.repository);
  
  Future<Either<Failure, UserEntity>> call(LoginParams params) =>
      repository.login(params.email, params.password);
}
```

Use cases for this release:
- `LoginUseCase(email, password)` → `Either<Failure, UserEntity>`
- `RegisterUseCase(name, email, password)` → `Either<Failure, UserEntity>`
- `ForgotPasswordUseCase(email)` → `Either<Failure, String>` (success message)
- `VerifyOtpUseCase(email, code)` → `Either<Failure, bool>`

---

## 10. Data Source (Stubs)

`AuthRemoteDataSource` methods return `throw UnimplementedError('Laravel API not yet integrated')` for all methods. The architecture is complete so integration requires only implementing the method bodies later.

Base URL and Dio configuration will use `AppConfig` or environment variables.

---

## 11. Dependency Injection (get_it)

```dart
// injection_container.dart
void configureDependencies() {
  // External
  sl.registerLazySingleton<Dio>(() => ApiClient().dio);
  
  // Data sources
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl()));
  
  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl()));
  
  // Use cases
  sl.registerLazySingleton(() => LoginUseCase(sl()));
  sl.registerLazySingleton(() => RegisterUseCase(sl()));
  sl.registerLazySingleton(() => ForgotPasswordUseCase(sl()));
  sl.registerLazySingleton(() => VerifyOtpUseCase(sl()));
  
  // Cubits (factories — new instance per navigation)
  sl.registerFactory(() => LoginCubit(sl()));
  sl.registerFactory(() => RegisterCubit(sl()));
  sl.registerFactory(() => ForgotPasswordCubit(sl()));
  sl.registerFactory(() => OtpCubit(sl()));
}
```

---

## 12. Packages

```yaml
dependencies:
  flutter_bloc: ^8.1.6        # Cubit state management
  get_it: ^7.7.0              # Dependency injection
  dio: ^5.7.0                 # HTTP client (Laravel REST)
  go_router: ^14.0.0          # Declarative navigation
  shared_preferences: ^2.3.0  # First-launch flag
  dartz: ^0.10.1              # Either<Failure, Success>
  equatable: ^2.0.5           # Value equality
  google_fonts: ^6.2.1        # Plus Jakarta Sans
  flutter_svg: ^2.0.10        # SVG icons

dev_dependencies:
  bloc_test: ^9.1.7           # Cubit unit testing
  mocktail: ^1.0.4            # Mocking
  flutter_test:
    sdk: flutter
```

---

## 13. Open Items

- [ ] **Onboarding copy:** Design uses fashion/style copy ("Discover pieces that match your style"). Needs adaptation to grocery context. Flagged for product decision — using design copy initially, replace before launch.
- [ ] **Shopper role info label:** Exact wording on register screen to be confirmed.
- [ ] **Token storage:** After login success, JWT token storage strategy (secure_storage vs shared_preferences) — out of scope for auth screens release, flagged for next iteration.
- [ ] **Home placeholder:** `/home` route is a blank screen with "Auth flow complete" message until next feature is built.
- [ ] **App name via API:** `AppConfig.appName` is hardcoded as "Personal Shopper" for now. `AppConfigCubit` + API integration deferred.
