
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/validators.dart';

void main() {
  group('Name Validation Tests', () {
    test('Returns error when name is empty', () {
      expect(validateName(''), 'Please enter your name');
    });

    test('Returns error when name is null', () {
      expect(validateName(null), 'Please enter your name');
    });

    test('Returns error when name has fewer than 3 characters', () {
      expect(
        validateName('Al'),
        'Name must have at least 3 characters',
      );
    });

    test('Accepts a valid name', () {
      expect(validateName('Bruce'), null);
    });
  });

  group('Phone Validation Tests', () {
    test('Returns error when phone number is empty', () {
      expect(
        validatePhone(''),
        'Please enter your phone number',
      );
    });

    test('Returns error when phone number is too short', () {
      expect(
        validatePhone('123456789'),
        'Use 10 or 11 digits, numbers only',
      );
    });

    test('Returns error when phone number is too long', () {
      expect(
        validatePhone('123456789012'),
        'Use 10 or 11 digits, numbers only',
      );
    });

    test('Returns error when phone contains letters', () {
      expect(
        validatePhone('012345678A'),
        'Use 10 or 11 digits, numbers only',
      );
    });

    test('Accepts a valid 10-digit phone number', () {
      expect(validatePhone('0123456789'), null);
    });

    test('Accepts a valid 11-digit phone number', () {
      expect(validatePhone('01234567890'), null);
    });
  });

  group('Check-in Date Validation Tests', () {
    test('Returns error when check-in date is null', () {
      expect(
        validateCheckIn(null),
        'Choose a check-in date',
      );
    });

    test('Accepts a valid check-in date', () {
      expect(
        validateCheckIn(DateTime(2026, 12, 25)),
        null,
      );
    });
  });

  group('Hotel Policy Agreement Tests', () {
    test('Returns error when policy is not accepted', () {
      expect(
        validateAgreement(false),
        'Please accept the hotel policy',
      );
    });

    test('Accepts when policy is agreed to', () {
      expect(validateAgreement(true), null);
    });
  });
}
