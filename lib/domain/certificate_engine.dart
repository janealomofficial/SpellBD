import 'dart:math';

class CertificateEngine {
  static const String _chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';

  /// Generates certificate ID with format: SPL-{milestone}-{6 random alphanumeric chars}
  /// e.g., SPL-500-K7X9Q2
  static String generateCertificateId(int milestone, {Random? random}) {
    final rnd = random ?? Random();
    final buffer = StringBuffer();
    for (int i = 0; i < 6; i++) {
      buffer.write(_chars[rnd.nextInt(_chars.length)]);
    }
    return 'SPL-$milestone-${buffer.toString()}';
  }

  /// Evaluates whether a certificate milestone qualifies for issuance.
  static bool shouldIssueCertificate({
    required int masteredCount,
    required int milestone,
    required bool isAlreadyIssued,
  }) {
    if (isAlreadyIssued) return false;
    return masteredCount >= milestone;
  }
}
