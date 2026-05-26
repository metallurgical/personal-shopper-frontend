import 'package:shared_preferences/shared_preferences.dart';

/// Abstract token persistence so the storage backend can be swapped
/// (e.g. flutter_secure_storage for production) without touching consumers.
abstract class TokenStorage {
  Future<String?> readToken();
  Future<void> writeToken(String token);
  Future<void> deleteToken();
}

/// SharedPreferences-backed implementation suitable for development.
/// Swap for a secure-storage implementation before production release.
class SharedPrefsTokenStorage implements TokenStorage {
  static const _key = 'auth_token';

  @override
  Future<String?> readToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_key);
  }

  @override
  Future<void> writeToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, token);
  }

  @override
  Future<void> deleteToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
