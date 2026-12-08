import '../../domain/certificate_engine.dart';
import '../../domain/models/certificate_model.dart';
import '../../domain/repositories/certificate_repository.dart';
import '../database/app_database.dart';

class LocalCertificateRepository implements CertificateRepository {
  final AppDatabase db;

  LocalCertificateRepository({required this.db});

  @override
  Future<List<CertificateModel>> getCertificates() async {
    return db.getAllCertificates();
  }

  @override
  Future<bool> isMilestoneIssued(int milestone) async {
    return db.isCertificateIssued(milestone);
  }

  @override
  Future<CertificateModel> issueCertificate({
    required int milestone,
    required String displayName,
  }) async {
    final alreadyIssued = await isMilestoneIssued(milestone);
    if (alreadyIssued) {
      throw StateError('Certificate for milestone $milestone is already issued.');
    }

    final certId = CertificateEngine.generateCertificateId(milestone);
    final now = DateTime.now();
    final name = displayName.trim().isEmpty ? 'Learner' : displayName.trim();

    final cert = CertificateModel(
      id: certId,
      milestone: milestone,
      issuedAt: now,
      displayName: name,
    );

    await db.transaction(() async {
      await db.insertCertificate(cert);
      // Lock user's display name upon first certificate issuance
      await db.lockUserName();
    });

    return cert;
  }
}
