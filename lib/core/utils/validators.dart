class Validators {
  Validators._();

  static String? email(String? v) {
    if (v == null || v.isEmpty) return 'Email is required';
    final ok = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(v);
    return ok ? null : 'Enter a valid email';
  }

  static String? password(String? v, {int minLength = 6}) {
    if (v == null || v.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }

  static String? name(String? v) {
    if (v == null || v.trim().length < 2) return 'Name must be at least 2 characters';
    return null;
  }

  /// Validates the local part of a Malaysian phone number (without the +60 prefix).
  /// Strips a leading 0 so both "0123456789" and "123456789" are accepted.
  static String? phone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Phone number is required';
    var digits = v.trim().replaceAll(RegExp(r'\D'), '');
    // Allow users to type local format with leading 0 (e.g. 0123456789 → 123456789).
    if (digits.startsWith('0')) digits = digits.substring(1);
    if (digits.length < 9 || digits.length > 10) {
      return 'Enter a valid phone number (9–10 digits)';
    }
    return null;
  }

  /// Normalises a phone input the same way [phone] validates it —
  /// strips non-digits and removes a leading 0.
  static String normalisePhone(String v) {
    var digits = v.trim().replaceAll(RegExp(r'\D'), '');
    if (digits.startsWith('0')) digits = digits.substring(1);
    return digits;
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
