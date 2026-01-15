import 'package:flutter_test/flutter_test.dart';
import 'package:ticketbox/core/utils/app_utils.dart';

void main() {
  group('AppUtils', () {
    group('Email Validation', () {
      test('validateEmail returns null for valid email', () {
        final result = AppUtils.validateEmail('test@example.com');
        expect(result, isNull);
      });

      test('validateEmail returns error for invalid email', () {
        final result = AppUtils.validateEmail('invalid-email');
        expect(result, isNotNull);
      });

      test('validateEmail returns error for empty email', () {
        final result = AppUtils.validateEmail('');
        expect(result, isNotNull);
      });

      test('validateEmail returns error for null email', () {
        final result = AppUtils.validateEmail(null);
        expect(result, isNotNull);
      });
    });

    group('Password Validation', () {
      test('validatePassword returns null for valid password', () {
        final result = AppUtils.validatePassword('password123');
        expect(result, isNull);
      });

      test('validatePassword returns error for short password', () {
        final result = AppUtils.validatePassword('pass');
        expect(result, isNotNull);
      });

      test('validatePassword returns error for empty password', () {
        final result = AppUtils.validatePassword('');
        expect(result, isNotNull);
      });
    });

    group('Phone Validation', () {
      test('validatePhone returns null for valid phone', () {
        final result = AppUtils.validatePhone('9871234567');
        expect(result, isNull);
      });

      test('validatePhone returns error for short phone', () {
        final result = AppUtils.validatePhone('987123');
        expect(result, isNotNull);
      });

      test('validatePhone returns error for empty phone', () {
        final result = AppUtils.validatePhone('');
        expect(result, isNotNull);
      });
    });

    group('Phone Formatting', () {
      test('formatPhoneNumber formats 10-digit phone correctly', () {
        final result = AppUtils.formatPhoneNumber('9876543210');
        expect(result, '987 654 3210');
      });

      test('formatPhoneNumber preserves non-numeric characters', () {
        final result = AppUtils.formatPhoneNumber('987-654-3210');
        expect(result, '987 654 3210');
      });
    });

    group('Email Masking', () {
      test('maskEmail masks email correctly', () {
        final result = AppUtils.maskEmail('test123@example.com');
        expect(result, 't***3@example.com');
      });

      test('maskEmail returns original for short email', () {
        final result = AppUtils.maskEmail('a@example.com');
        expect(result, 'a@example.com');
      });
    });

    group('Numeric Check', () {
      test('isNumeric returns true for numeric string', () {
        final result = AppUtils.isNumeric('12345');
        expect(result, true);
      });

      test('isNumeric returns false for non-numeric string', () {
        final result = AppUtils.isNumeric('abc123');
        expect(result, false);
      });

      test('isNumeric returns false for empty string', () {
        final result = AppUtils.isNumeric('');
        expect(result, false);
      });

      test('isNumeric returns false for null', () {
        final result = AppUtils.isNumeric(null);
        expect(result, false);
      });
    });

    group('Time Ago', () {
      test('timeAgo returns "just now" for recent time', () {
        final now = DateTime.now();
        final result = AppUtils.timeAgo(now);
        expect(result, 'just now');
      });

      test('timeAgo returns minutes for time < 1 hour ago', () {
        final pastTime = DateTime.now().subtract(const Duration(minutes: 30));
        final result = AppUtils.timeAgo(pastTime);
        expect(result.contains('m ago'), true);
      });

      test('timeAgo returns hours for time < 24 hours ago', () {
        final pastTime = DateTime.now().subtract(const Duration(hours: 5));
        final result = AppUtils.timeAgo(pastTime);
        expect(result.contains('h ago'), true);
      });

      test('timeAgo returns days for time < 7 days ago', () {
        final pastTime = DateTime.now().subtract(const Duration(days: 3));
        final result = AppUtils.timeAgo(pastTime);
        expect(result.contains('d ago'), true);
      });
    });

    group('isEmpty Check', () {
      test('isEmpty returns true for null', () {
        expect(AppUtils.isEmpty(null), true);
      });

      test('isEmpty returns true for empty string', () {
        expect(AppUtils.isEmpty(''), true);
      });

      test('isEmpty returns true for empty list', () {
        expect(AppUtils.isEmpty([]), true);
      });

      test('isEmpty returns true for empty map', () {
        expect(AppUtils.isEmpty({}), true);
      });

      test('isEmpty returns false for non-empty values', () {
        expect(AppUtils.isEmpty('test'), false);
        expect(AppUtils.isEmpty([1, 2, 3]), false);
        expect(AppUtils.isEmpty({'key': 'value'}), false);
      });
    });
  });
}
