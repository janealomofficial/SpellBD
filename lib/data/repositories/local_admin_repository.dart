import '../../core/security/password_hasher.dart';
import '../../domain/models/audit_log_entry.dart';
import '../../domain/models/level_config.dart';
import '../../domain/models/reward_rules.dart';
import '../../domain/models/user.dart';
import '../../domain/repositories/admin_repository.dart';
import '../database/app_database.dart';

class LocalAdminRepository implements AdminRepository {
  final AppDatabase db;

  LocalAdminRepository({required this.db});

  @override
  Future<List<User>> getUsers({String? query, String? role, String? status}) async {
    final rows = await db.getFilteredUsers(query: query, role: role, status: status);
    return rows.map((r) => User(
      userId: r.userId,
      displayName: r.displayName,
      email: r.email,
      role: UserRole.fromString(r.role),
      timezone: r.timezone,
      status: UserStatus.fromString(r.status),
      createdAt: r.createdAt,
      lastLoginAt: r.lastLoginAt,
      createdBy: r.createdBy,
    )).toList();
  }

  @override
  Future<User> createAuthorAccount({
    required String name,
    required String email,
    required String temporaryPassword,
    required String adminId,
  }) async {
    final cleanName = name.trim();
    if (cleanName.isEmpty) throw ArgumentError('Author name cannot be empty.');

    final emailErr = PasswordHasher.validateEmail(email);
    if (emailErr != null) throw ArgumentError(emailErr);

    final passErr = PasswordHasher.validatePassword(temporaryPassword);
    if (passErr != null) throw ArgumentError(passErr);

    final existing = await db.getUserByEmail(email.trim().toLowerCase());
    if (existing != null) throw StateError('An account with this email already exists.');

    final userId = 'author_${DateTime.now().millisecondsSinceEpoch}';
    final passwordHash = await PasswordHasher.hashPassword(temporaryPassword);

    await db.createAuthorAccount(
      userId: userId,
      name: cleanName,
      email: email.trim().toLowerCase(),
      passwordHash: passwordHash,
      adminId: adminId,
    );

    return User(
      userId: userId,
      displayName: cleanName,
      email: email.trim().toLowerCase(),
      role: UserRole.author,
      timezone: 'Asia/Dhaka',
      status: UserStatus.active,
      createdAt: DateTime.now(),
      createdBy: adminId,
    );
  }

  @override
  Future<void> setUserStatus(String userId, String status, {required String adminId}) {
    return db.setAccountStatus(userId, status, adminId: adminId);
  }

  @override
  Future<void> resetLearnerProgress(String userId, {required String adminId}) {
    return db.resetLearnerData(userId, adminId: adminId);
  }

  @override
  Future<List<LevelConfig>> getLevelConfigs() async {
    final rows = await db.getAllLevelConfigs();
    return rows.map((r) => LevelConfig(
      level: r.level,
      title: r.title,
      passPercent: r.passPercent,
      updatedAt: r.updatedAt,
    )).toList();
  }

  @override
  Future<void> updateLevelConfig(int level, {String? title, int? passPercent, required String adminId}) {
    return db.updateLevelConfig(level, title: title, passPercent: passPercent, adminId: adminId);
  }

  @override
  Future<RewardRules> getRewardRules() async {
    final map = await db.getAllAppConfigs();
    return RewardRules.fromMap(map);
  }

  @override
  Future<void> updateRewardRules(RewardRules rules, {required String adminId}) {
    return db.setAppConfigsBatch(rules.toMap(), adminId: adminId);
  }

  @override
  Future<List<AuditLogEntry>> getAuditLogs({
    String? actionType,
    String? userId,
    String? query,
    DateTime? fromDate,
    DateTime? toDate,
    int limit = 100,
  }) async {
    final rows = await db.getFilteredAuditLogs(
      actionType: actionType,
      userId: userId,
      query: query,
      fromDate: fromDate,
      toDate: toDate,
      limit: limit,
    );
    return rows.map((r) => AuditLogEntry(
      logId: r.logId,
      userId: r.userId,
      actionType: r.actionType,
      targetTable: r.targetTable,
      targetId: r.targetId,
      details: r.details,
      loggedAt: r.loggedAt,
    )).toList();
  }
}
