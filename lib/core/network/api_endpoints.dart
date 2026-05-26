/// Centralised endpoint paths so the data-source layer
/// never hard-codes URL strings inline.
class ApiEndpoints {
  ApiEndpoints._(); // prevent instantiation

  // ── Auth ──────────────────────────────────────────────
  // No leading slash — Dio resolves paths relative to baseUrl.
  // baseUrl must end with '/' (see AppConfig.apiBaseUrl).
  static const login          = 'auth/login';
  static const register       = 'auth/register';
  static const forgotPassword = 'auth/forgot-password';
  static const verifyOtp      = 'auth/verify-otp';
  static const resendOtp      = 'auth/resend-otp';
  static const resetPassword  = 'auth/reset-password';
  static const logout         = 'auth/logout';
  static const refreshToken   = 'auth/refresh';

  // ── User ──────────────────────────────────────────────
  static const userProfile    = 'user/profile';

  // ── Add more resource groups below as the app grows ──
}
