class CertificateModel {
  final String id;
  final int milestone;
  final DateTime issuedAt;
  final String displayName;

  const CertificateModel({
    required this.id,
    required this.milestone,
    required this.issuedAt,
    required this.displayName,
  });
}
