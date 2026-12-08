import '../models/audit_log_entry.dart';
import '../models/level_config.dart';
import '../models/reward_rules.dart';
import '../models/user.dart';

abstract class AdminRepository {
  /// Fetches users with optional search query, role filter, and status filter.
  Future<List<User>> getUsers({String? query, String? role, String? status});

  /// Creates a new Author account with temporary password and sets createdBy.
  Future<User> createAuthorAccount({
    required String name,
    required String email,
    required String temporaryPassword,
    required String adminId,
  });

  /// Enables or disables a user account.
  Future<void> setUserStatus(String userId, String status, {required String adminId});

  /// Completely resets a learner's game progress, streak, credits and certificates.
  Future<void> resetLearnerProgress(String userId, {required String adminId});

  /// Fetches all 10 level configurations.
  Future<List<LevelConfig>> getLevelConfigs();

  /// Updates a level's title and/or pass percentage.
  Future<void> updateLevelConfig(int level, {String? title, int? passPercent, required String adminId});

  /// Fetches the dynamic reward rules / game economy settings.
  Future<RewardRules> getRewardRules();

  /// Updates the dynamic reward rules / game economy settings.
  Future<void> updateRewardRules(RewardRules rules, {required String adminId});

  /// Fetches audit logs with filtering by action type, user ID, keyword and date range.
  Future<List<AuditLogEntry>> getAuditLogs({
    String? actionType,
    String? userId,
    String? query,
    DateTime? fromDate,
    DateTime? toDate,
    int limit = 100,
  });
}
