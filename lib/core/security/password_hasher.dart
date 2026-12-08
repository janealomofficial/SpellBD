import 'dart:convert';
import 'dart:math';
import 'package:cryptography/cryptography.dart';

class PasswordHasher {
  static final Pbkdf2 _pbkdf2 = Pbkdf2(
    macAlgorithm: Hmac.sha256(),
    iterations: 10000,
    bits: 256,
  );

  /// Hashes a password using PBKDF2-HMAC-SHA256 with a 16-byte random salt.
  /// Result format: `$pbkdf2$<base64_salt>$<base64_hash>`
  static Future<String> hashPassword(String password, {List<int>? customSalt}) async {
    final salt = customSalt ?? _generateSalt();
    final secretKey = SecretKey(utf8.encode(password));
    final derivedKey = await _pbkdf2.deriveKey(
      secretKey: secretKey,
      nonce: salt,
    );
    final hashBytes = await derivedKey.extractBytes();
    final saltB64 = base64Encode(salt);
    final hashB64 = base64Encode(hashBytes);
    return '\$pbkdf2\$$saltB64\$$hashB64';
  }

  /// Verifies a plaintext password against a stored `$pbkdf2$<salt>$<hash>` string.
  static Future<bool> verifyPassword(String password, String storedHash) async {
    try {
      final parts = storedHash.split('\$');
      // parts should be ['', 'pbkdf2', saltB64, hashB64]
      if (parts.length != 4 || parts[1] != 'pbkdf2') {
        return false;
      }
      final salt = base64Decode(parts[2]);
      final expectedHash = parts[3];

      final secretKey = SecretKey(utf8.encode(password));
      final derivedKey = await _pbkdf2.deriveKey(
        secretKey: secretKey,
        nonce: salt,
      );
      final hashBytes = await derivedKey.extractBytes();
      final actualHash = base64Encode(hashBytes);

      return _constantTimeEquals(actualHash, expectedHash);
    } catch (_) {
      return false;
    }
  }

  static List<int> _generateSalt({int length = 16}) {
    final random = Random.secure();
    return List<int>.generate(length, (_) => random.nextInt(256));
  }

  static bool _constantTimeEquals(String a, String b) {
    if (a.length != b.length) return false;
    int result = 0;
    for (int i = 0; i < a.length; i++) {
      result |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return result == 0;
  }

  /// Validates password rules: >= 8 characters, at least 1 letter and 1 digit.
  static String? validatePassword(String password) {
    if (password.length < 8) {
      return 'Password must be at least 8 characters long.';
    }
    final hasLetter = RegExp(r'[A-Za-z]').hasMatch(password);
    final hasDigit = RegExp(r'[0-9]').hasMatch(password);
    if (!hasLetter || !hasDigit) {
      return 'Password must contain at least one letter and one number.';
    }
    return null;
  }

  /// Validates email format.
  static String? validateEmail(String email) {
    final trimmed = email.trim();
    if (trimmed.isEmpty) {
      return 'Email address is required.';
    }
    final emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if (!emailRegex.hasMatch(trimmed)) {
      return 'Please enter a valid email address.';
    }
    return null;
  }
}
