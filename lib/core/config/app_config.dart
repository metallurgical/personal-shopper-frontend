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
