class AuditLogEntry {
  final int logId;
  final String userId;
  final String actionType;
  final String targetTable;
  final String targetId;
  final String? details;
  final DateTime loggedAt;

  const AuditLogEntry({
    required this.logId,
    required this.userId,
    required this.actionType,
    required this.targetTable,
    required this.targetId,
    this.details,
    required this.loggedAt,
  });
}
