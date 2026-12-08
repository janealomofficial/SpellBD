import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/core/config/app_config.dart';
import 'package:spell_bd/domain/certificate_engine.dart';

void main() {
  group('CertificateEngine Unit Tests', () {
    test('Certificate ID format adheres strictly to SPL-{milestone}-{6 random chars}', () {
      final certId500 = CertificateEngine.generateCertificateId(500, random: Random(42));
      expect(certId500.startsWith('SPL-500-'), isTrue);
      expect(certId500.length, equals('SPL-500-'.length + 6));

      final certId1000 = CertificateEngine.generateCertificateId(1000, random: Random(42));
      expect(certId1000.startsWith('SPL-1000-'), isTrue);
      expect(certId1000.length, equals('SPL-1000-'.length + 6));
    });

    test('shouldIssueCertificate: milestone 500 issued exactly once', () {
      // 499 words: not eligible
      expect(
        CertificateEngine.shouldIssueCertificate(
          masteredCount: 499,
          milestone: 500,
          isAlreadyIssued: false,
        ),
        isFalse,
      );

      // 500 words: eligible
      expect(
        CertificateEngine.shouldIssueCertificate(
          masteredCount: 500,
          milestone: 500,
          isAlreadyIssued: false,
        ),
        isTrue,
      );

      // Already issued: never reissued
      expect(
        CertificateEngine.shouldIssueCertificate(
          masteredCount: 501,
          milestone: 500,
          isAlreadyIssued: true,
        ),
        isFalse,
      );
    });

    test('shouldIssueCertificate: milestone 1000 issued exactly once', () {
      // 999 words: not eligible
      expect(
        CertificateEngine.shouldIssueCertificate(
          masteredCount: 999,
          milestone: 1000,
          isAlreadyIssued: false,
        ),
        isFalse,
      );

      // 1000 words: eligible
      expect(
        CertificateEngine.shouldIssueCertificate(
          masteredCount: 1000,
          milestone: 1000,
          isAlreadyIssued: false,
        ),
        isTrue,
      );

      // Already issued: never reissued
      expect(
        CertificateEngine.shouldIssueCertificate(
          masteredCount: 1050,
          milestone: 1000,
          isAlreadyIssued: true,
        ),
        isFalse,
      );
    });

    test('countPaidRetryTowardCertificate flag matches AppConfig', () {
      expect(AppConfig.countPaidRetryTowardCertificate, isTrue);
    });
  });
}
