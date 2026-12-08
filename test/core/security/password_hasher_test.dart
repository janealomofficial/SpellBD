import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/core/security/password_hasher.dart';

void main() {
  group('PasswordHasher', () {
    test('hashes password using PBKDF2 format with salt', () async {
      const password = 'SuperSecret123';
      final hash = await PasswordHasher.hashPassword(password);

      expect(hash.startsWith(r'$pbkdf2$'), isTrue);
      final parts = hash.split(r'$');
      // Format: ['', 'pbkdf2', saltB64, hashB64]
      expect(parts.length, equals(4));
      expect(parts[1], equals('pbkdf2'));
      expect(parts[2].isNotEmpty, isTrue);
      expect(parts[3].isNotEmpty, isTrue);
    });

    test('verifies correct password returns true', () async {
      const password = 'CorrectPassword99';
      final hash = await PasswordHasher.hashPassword(password);

      final isValid = await PasswordHasher.verifyPassword(password, hash);
      expect(isValid, isTrue);
    });

    test('verifies wrong password returns false', () async {
      const password = 'CorrectPassword99';
      final hash = await PasswordHasher.hashPassword(password);

      final isValid = await PasswordHasher.verifyPassword('WrongPassword1', hash);
      expect(isValid, isFalse);
    });

    test('password validation rules', () {
      // Under 8 characters
      expect(PasswordHasher.validatePassword('Pass1'), isNotNull);

      // No digit
      expect(PasswordHasher.validatePassword('PasswordOnly'), isNotNull);

      // No letter
      expect(PasswordHasher.validatePassword('123456789'), isNotNull);

      // Valid: >=8 chars with letter and digit
      expect(PasswordHasher.validatePassword('ValidPass123'), isNull);
    });

    test('email validation rules', () {
      expect(PasswordHasher.validateEmail(''), isNotNull);
      expect(PasswordHasher.validateEmail('notanemail'), isNotNull);
      expect(PasswordHasher.validateEmail('missing@domain'), isNotNull);
      expect(PasswordHasher.validateEmail('valid.user@example.com'), isNull);
      expect(PasswordHasher.validateEmail('learner@spelling.local'), isNull);
    });
  });
}
