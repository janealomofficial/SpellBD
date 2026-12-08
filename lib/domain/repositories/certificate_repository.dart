import '../models/certificate_model.dart';

abstract class CertificateRepository {
  /// Gets all issued certificates.
  Future<List<CertificateModel>> getCertificates();

  /// Checks if certificate for milestone (500 or 1000) was issued.
  Future<bool> isMilestoneIssued(int milestone);

  /// Issues a new certificate for milestone and locks the profile name.
  Future<CertificateModel> issueCertificate({
    required int milestone,
    required String displayName,
  });
}
