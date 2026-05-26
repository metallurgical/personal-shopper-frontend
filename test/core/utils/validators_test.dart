import 'package:flutter_test/flutter_test.dart';
import 'package:personal_shopper/core/utils/validators.dart';

void main() {
  group('Validators.email', () {
    test('returns null for valid email', () {
      expect(Validators.email('user@example.com'), isNull);
    });

    test('returns error for empty string', () {
      expect(Validators.email(''), isNotNull);
    });

    test('returns error for missing @', () {
      expect(Validators.email('userexample.com'), isNotNull);
    });

    test('returns error for missing TLD', () {
      expect(Validators.email('user@example'), isNotNull);
    });
  });

  group('Validators.password', () {
    test('returns null for valid password (≥6 chars)', () {
      expect(Validators.password('secure'), isNull);
    });

    test('returns error for empty string', () {
      expect(Validators.password(''), isNotNull);
    });

    test('returns error for password shorter than 6 chars', () {
      expect(Validators.password('abc1'), isNotNull);
    });
  });

  group('Validators.name', () {
    test('returns null for valid name', () {
      expect(Validators.name('John Doe'), isNull);
    });

    test('returns error for empty string', () {
      expect(Validators.name(''), isNotNull);
    });

    test('returns error for single character', () {
      expect(Validators.name('J'), isNotNull);
    });
  });

  group('Validators.passwordStrength', () {
    // Scoring: +1 length≥6, +1 length≥10, +1 mixed case, +1 digit or special
    test('returns 0 for very short password', () {
      expect(Validators.passwordStrength('ab'), 0);
    });

    test('returns 1 for minimum-length lowercase-only password', () {
      expect(Validators.passwordStrength('abcdef'), 1);
    });

    test('returns 3 for mixed-case password with digit, length < 10', () {
      // "Abcdef1" → ≥6 (+1), mixed case (+1), digit (+1) = 3
      expect(Validators.passwordStrength('Abcdef1'), 3);
    });

    test('returns 4 for strong password (≥10 chars, mixed case, digit)', () {
      // "Abcdefgh1!" → ≥6 (+1), ≥10 (+1), mixed case (+1), digit (+1) = 4
      expect(Validators.passwordStrength('Abcdefgh1!'), 4);
    });
  });
}
