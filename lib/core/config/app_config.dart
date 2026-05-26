import 'palette_config.dart';

class AppConfig {
  final String appName;
  final PaletteConfig palette;

  const AppConfig({required this.appName, required this.palette});

  // ── API ───────────────────────────────────────────────────────
  // Single source of truth for the backend base URL.
  // Change this once to point to a different environment (staging, prod, etc.)
  // without touching any other file.
  static const apiBaseUrl = 'https://vowed-caviar-commerce.ngrok-free.dev/api/v1/';

  // ← Change palette here to retheme the whole app for next release
  static const defaults = AppConfig(
    appName: 'Personal Shopper',
    palette: PaletteConfig.oceanBlue,
  );
}
