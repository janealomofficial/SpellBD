import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter/material.dart' show TimeOfDay;

import '../../core/config/app_config.dart';
import '../../core/security/password_hasher.dart';
import '../../domain/models/certificate_model.dart';
import '../../domain/models/credit_ledger_entry.dart';
import '../../domain/models/learner_profile.dart';
import '../../domain/models/most_missed_word.dart';
import '../../domain/models/user_profile.dart';
import '../../domain/models/word.dart';
import '../../domain/models/word_progress.dart';
import 'tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [
  UsersTable,
  LearnerProfilesTable,
  ActiveSessionsTable,
  AuditLogsTable,
  AppConfigsTable,
  LevelConfigsTable,
  WordsTable,
  WordProgressTable,
  UserProfileTable,
  CreditLedgerTable,
  DailyActivityTable,
  StreakStateTable,
  CertificatesTable,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 7;

  static const Map<int, String> defaultLevelTitles = {
    1: 'Foundation / ভিত্তি',
    2: 'Everyday Words / দৈনন্দিন শব্দ',
    3: 'Home & Nature / প্রকৃতি ও পরিবেশ',
    4: 'School & Society / সমাজ ও শিক্ষা',
    5: 'Intermediate / মধ্যবর্তী ধাপ',
    6: 'Science & World / বিজ্ঞান ও বিশ্ব',
    7: 'Advanced / অগ্রসর ধাপ',
    8: 'Mastery / দক্ষতা',
    9: 'Expert / বিশেষজ্ঞ ধাপ',
    10: 'Grandmaster / শীর্ষ পর্যায়',
  };

  static const Map<String, String> defaultAppConfigMap = {
    'freeAttemptsPerWord': '3',
    'retryCost': '1',
    'hardWordReward': '2',
    'streakLength': '7',
    'streakReward': '10',
    'activeDayMinWords': '10',
    'maxBalance': '100',
    'startingCredits': '3',
    'levelPassPercent': '70.0',
  };

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'spell_bd_db',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
  }

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) async {
          await m.createAll();

          // 1. Seed default Admin account (demo)
          final adminHash = await PasswordHasher.hashPassword('Admin1234');
          final now = DateTime.now();
          await into(usersTable).insert(
            UsersTableCompanion(
              userId: const Value('admin-001'),
              displayName: const Value('System Administrator'),
              email: const Value('admin@spelling.local'),
              passwordHash: Value(adminHash),
              role: const Value('admin'),
              timezone: const Value('Asia/Dhaka'),
              status: const Value('active'),
              createdAt: Value(now),
            ),
          );

          // 2. Seed default Author account (demo)
          final authorHash = await PasswordHasher.hashPassword('Author1234');
          await into(usersTable).insert(
            UsersTableCompanion(
              userId: const Value('author-001'),
              displayName: const Value('Content Author'),
              email: const Value('author@spelling.local'),
              passwordHash: Value(authorHash),
              role: const Value('author'),
              timezone: const Value('Asia/Dhaka'),
              status: const Value('active'),
              createdAt: Value(now),
              createdBy: const Value('admin-001'),
            ),
          );

          // 3. Seed default Learner account (demo)
          final learnerHash = await PasswordHasher.hashPassword('Learner1234');
          await into(usersTable).insert(
            UsersTableCompanion(
              userId: const Value('local-learner-001'),
              displayName: const Value('Learner'),
              email: const Value('learner@spelling.local'),
              passwordHash: Value(learnerHash),
              role: const Value('learner'),
              timezone: const Value('Asia/Dhaka'),
              status: const Value('active'),
              createdAt: Value(now),
            ),
          );

          await into(learnerProfilesTable).insert(
            const LearnerProfilesTableCompanion(
              userId: Value('local-learner-001'),
              currentLevel: Value(1),
              creditBalance: Value(AppConfig.startingCredits),
            ),
          );

          // Default active session points to the local learner for seamless offline start
          await into(activeSessionsTable).insert(
            ActiveSessionsTableCompanion(
              id: const Value(1),
              userId: const Value('local-learner-001'),
              createdAt: Value(now),
            ),
          );

          await into(streakStateTable).insertOnConflictUpdate(
            const StreakStateTableCompanion(
              userId: Value('local-learner-001'),
              id: Value(1),
              currentStreak: Value(0),
            ),
          );

          // Seed default Level configurations
          for (final entry in defaultLevelTitles.entries) {
            await into(levelConfigsTable).insertOnConflictUpdate(
              LevelConfigsTableCompanion(
                level: Value(entry.key),
                title: Value(entry.value),
                passPercent: const Value(70),
                updatedAt: Value(now),
              ),
            );
          }

          // Seed default App economy & game configs
          for (final entry in defaultAppConfigMap.entries) {
            await into(appConfigsTable).insertOnConflictUpdate(
              AppConfigsTableCompanion(
                key: Value(entry.key),
                value: Value(entry.value),
                updatedAt: Value(now),
              ),
            );
          }
        },
        onUpgrade: (m, from, to) async {
          if (from < 2) {
            await m.createTable(userProfileTable);
            await m.createTable(creditLedgerTable);
            await m.createTable(dailyActivityTable);
            await m.createTable(streakStateTable);
            await m.createTable(certificatesTable);
            await m.addColumn(wordProgressTable, wordProgressTable.nextReviewAt);
            await m.addColumn(wordProgressTable, wordProgressTable.isPaid);

            await into(userProfileTable).insertOnConflictUpdate(
              const UserProfileTableCompanion(
                id: Value(1),
                creditBalance: Value(AppConfig.startingCredits),
              ),
            );
            await into(streakStateTable).insertOnConflictUpdate(
              const StreakStateTableCompanion(
                id: Value(1),
                currentStreak: Value(0),
              ),
            );
          }

          if (from < 3) {
            // Create new auth and auditing tables
            await m.createTable(usersTable);
            await m.createTable(learnerProfilesTable);
            await m.createTable(activeSessionsTable);
            await m.createTable(auditLogsTable);

            // Add columns to existing tables
            await m.addColumn(wordsTable, wordsTable.createdBy);
            await m.addColumn(wordsTable, wordsTable.updatedAt);
            await m.addColumn(wordsTable, wordsTable.isActive);

            await m.addColumn(wordProgressTable, wordProgressTable.userId);
            await m.addColumn(creditLedgerTable, creditLedgerTable.userId);
            await m.addColumn(dailyActivityTable, dailyActivityTable.userId);
            await m.addColumn(streakStateTable, streakStateTable.userId);
            await m.addColumn(certificatesTable, certificatesTable.userId);
            await m.addColumn(certificatesTable, certificatesTable.isRevoked);
            await m.addColumn(certificatesTable, certificatesTable.revokedReason);

            final now = DateTime.now();

            // Migrate legacy UserProfile data to UsersTable and LearnerProfilesTable
            final oldProfile = await (select(userProfileTable)..where((t) => t.id.equals(1))).getSingleOrNull();
            final learnerHash = await PasswordHasher.hashPassword('Learner1234');
            final learnerName = oldProfile?.displayName ?? 'Learner';
            final creditBal = oldProfile?.creditBalance ?? AppConfig.startingCredits;
            final isLocked = oldProfile?.isNameLocked ?? false;

            await into(usersTable).insertOnConflictUpdate(
              UsersTableCompanion(
                userId: const Value('local-learner-001'),
                displayName: Value(learnerName),
                email: const Value('learner@spelling.local'),
                passwordHash: Value(learnerHash),
                role: const Value('learner'),
                timezone: const Value('Asia/Dhaka'),
                status: const Value('active'),
                createdAt: Value(now),
              ),
            );

            await into(learnerProfilesTable).insertOnConflictUpdate(
              LearnerProfilesTableCompanion(
                userId: const Value('local-learner-001'),
                creditBalance: Value(creditBal),
                isNameLocked: Value(isLocked),
                reminderHour: Value(oldProfile?.reminderHour ?? 20),
                reminderMinute: Value(oldProfile?.reminderMinute ?? 0),
                soundEnabled: Value(oldProfile?.soundEnabled ?? true),
                hapticsEnabled: Value(oldProfile?.hapticsEnabled ?? true),
                isDarkMode: Value(oldProfile?.isDarkMode ?? false),
                locale: Value(oldProfile?.locale ?? 'bn'),
              ),
            );

            // Seed demo Admin and Author accounts
            final adminHash = await PasswordHasher.hashPassword('Admin1234');
            await into(usersTable).insertOnConflictUpdate(
              UsersTableCompanion(
                userId: const Value('admin-001'),
                displayName: const Value('System Administrator'),
                email: const Value('admin@spelling.local'),
                passwordHash: Value(adminHash),
                role: const Value('admin'),
                timezone: const Value('Asia/Dhaka'),
                status: const Value('active'),
                createdAt: Value(now),
              ),
            );

            final authorHash = await PasswordHasher.hashPassword('Author1234');
            await into(usersTable).insertOnConflictUpdate(
              UsersTableCompanion(
                userId: const Value('author-001'),
                displayName: const Value('Content Author'),
                email: const Value('author@spelling.local'),
                passwordHash: Value(authorHash),
                role: const Value('author'),
                timezone: const Value('Asia/Dhaka'),
                status: const Value('active'),
                createdAt: Value(now),
                createdBy: const Value('admin-001'),
              ),
            );

            // Set active session for the existing local learner
            await into(activeSessionsTable).insertOnConflictUpdate(
              ActiveSessionsTableCompanion(
                id: const Value(1),
                userId: const Value('local-learner-001'),
                createdAt: Value(now),
              ),
            );
          }

          if (from < 4) {
            await m.createTable(appConfigsTable);
            await m.createTable(levelConfigsTable);

            final now = DateTime.now();
            for (final entry in defaultLevelTitles.entries) {
              await into(levelConfigsTable).insertOnConflictUpdate(
                LevelConfigsTableCompanion(
                  level: Value(entry.key),
                  title: Value(entry.value),
                  passPercent: const Value(70),
                  updatedAt: Value(now),
                ),
              );
            }

            for (final entry in defaultAppConfigMap.entries) {
              await into(appConfigsTable).insertOnConflictUpdate(
                AppConfigsTableCompanion(
                  key: Value(entry.key),
                  value: Value(entry.value),
                  updatedAt: Value(now),
                ),
              );
            }
          }

          if (from < 5) {
            // Recreate word_progress_table with composite PRIMARY KEY (user_id, word_id)
            await customStatement('''
              CREATE TABLE IF NOT EXISTS word_progress_table_v5 (
                user_id TEXT NOT NULL DEFAULT 'local-learner-001',
                word_id TEXT NOT NULL,
                status TEXT NOT NULL DEFAULT 'new',
                attempts INTEGER NOT NULL DEFAULT 0,
                miss_count INTEGER NOT NULL DEFAULT 0,
                last_attempt_at INTEGER NULL,
                next_review_at INTEGER NULL,
                is_paid INTEGER NOT NULL DEFAULT 0 CHECK ("is_paid" IN (0, 1)),
                PRIMARY KEY (user_id, word_id)
              );
            ''');
            await customStatement('''
              INSERT OR IGNORE INTO word_progress_table_v5 (user_id, word_id, status, attempts, miss_count, last_attempt_at, next_review_at, is_paid)
              SELECT COALESCE(user_id, 'local-learner-001'), word_id, status, attempts, miss_count, last_attempt_at, next_review_at, is_paid FROM word_progress_table;
            ''');
            await customStatement('DROP TABLE IF EXISTS word_progress_table;');
            await customStatement('ALTER TABLE word_progress_table_v5 RENAME TO word_progress_table;');

            // Recreate daily_activity_table with composite PRIMARY KEY (user_id, date_str)
            await customStatement('''
              CREATE TABLE IF NOT EXISTS daily_activity_table_v5 (
                user_id TEXT NOT NULL DEFAULT 'local-learner-001',
                date_str TEXT NOT NULL,
                words_attempted_json TEXT NOT NULL DEFAULT '[]',
                count INTEGER NOT NULL DEFAULT 0,
                is_active INTEGER NOT NULL DEFAULT 0 CHECK ("is_active" IN (0, 1)),
                last_attempt_timestamp INTEGER NOT NULL,
                PRIMARY KEY (user_id, date_str)
              );
            ''');
            await customStatement('''
              INSERT OR IGNORE INTO daily_activity_table_v5 (user_id, date_str, words_attempted_json, count, is_active, last_attempt_timestamp)
              SELECT COALESCE(user_id, 'local-learner-001'), date_str, words_attempted_json, count, is_active, last_attempt_timestamp FROM daily_activity_table;
            ''');
            await customStatement('DROP TABLE IF EXISTS daily_activity_table;');
            await customStatement('ALTER TABLE daily_activity_table_v5 RENAME TO daily_activity_table;');

            // Recreate streak_state_table with PRIMARY KEY (user_id)
            await customStatement('''
              CREATE TABLE IF NOT EXISTS streak_state_table_v5 (
                user_id TEXT NOT NULL DEFAULT 'local-learner-001',
                id INTEGER NOT NULL DEFAULT 1,
                current_streak INTEGER NOT NULL DEFAULT 0,
                last_active_date_str TEXT NULL,
                last_seen_timestamp INTEGER NULL,
                PRIMARY KEY (user_id)
              );
            ''');
            await customStatement('''
              INSERT OR IGNORE INTO streak_state_table_v5 (user_id, id, current_streak, last_active_date_str, last_seen_timestamp)
              SELECT COALESCE(user_id, 'local-learner-001'), id, current_streak, last_active_date_str, last_seen_timestamp FROM streak_state_table;
            ''');
            await customStatement('DROP TABLE IF EXISTS streak_state_table;');
            await customStatement('ALTER TABLE streak_state_table_v5 RENAME TO streak_state_table;');
          }

          if (from < 6) {
            // Recreate streak_state_table with composite PRIMARY KEY (user_id, id)
            await customStatement('''
              CREATE TABLE IF NOT EXISTS streak_state_table_v6 (
                user_id TEXT NOT NULL DEFAULT 'local-learner-001',
                id INTEGER NOT NULL DEFAULT 1,
                current_streak INTEGER NOT NULL DEFAULT 0,
                last_active_date_str TEXT NULL,
                last_seen_timestamp INTEGER NULL,
                PRIMARY KEY (user_id, id)
              );
            ''');
            await customStatement('''
              INSERT OR IGNORE INTO streak_state_table_v6 (user_id, id, current_streak, last_active_date_str, last_seen_timestamp)
              SELECT COALESCE(user_id, 'local-learner-001'), id, current_streak, last_active_date_str, last_seen_timestamp FROM streak_state_table;
            ''');
            await customStatement('DROP TABLE IF EXISTS streak_state_table;');
            await customStatement('ALTER TABLE streak_state_table_v6 RENAME TO streak_state_table;');

            // Backfill any mastered words that missed credit rewards due to the previous constraint exception
            final unrewarded = await customSelect('''
              SELECT p.user_id, p.word_id, w.difficulty 
              FROM word_progress_table p
              JOIN words_table w ON w.id = p.word_id
              WHERE p.status = 'mastered'
            ''').get();

            for (final row in unrewarded) {
              final uId = row.read<String>('user_id');
              final wId = row.read<String>('word_id');
              final diff = row.read<String>('difficulty').toLowerCase();
              final isHard = diff == 'hard';
              final reward = isHard ? 2 : 1;
              final refKey = isHard ? 'hard_word_$wId' : 'word_reward_$wId';

              final existingLedger = await (select(creditLedgerTable)
                ..where((t) => t.userId.equals(uId) & t.refId.equals(refKey))).getSingleOrNull();

              if (existingLedger == null) {
                final curBal = await getLearnerCreditBalance(uId);
                final newBal = (curBal + reward).clamp(0, 100);
                await setLearnerCreditBalance(uId, newBal);
                await into(creditLedgerTable).insert(
                  CreditLedgerTableCompanion.insert(
                    userId: Value(uId),
                    delta: reward,
                    type: isHard ? 'hard_word_reward' : 'word_mastered_reward',
                    refId: Value(refKey),
                    balanceAfter: newBal,
                    createdAt: DateTime.now(),
                  ),
                );
              }
            }
          }

          if (from < 7) {
            await m.addColumn(learnerProfilesTable, learnerProfilesTable.avatarPath);
          }
        },
      );

  // --- User Queries ---

  Future<void> insertUser(UsersTableCompanion user) async {
    await into(usersTable).insert(user);
  }

  Future<UsersTableData?> getUserByEmail(String email) async {
    final query = select(usersTable)..where((t) => t.email.equals(email.trim().toLowerCase()));
    return query.getSingleOrNull();
  }

  Future<UsersTableData?> getUserById(String userId) async {
    final query = select(usersTable)..where((t) => t.userId.equals(userId));
    return query.getSingleOrNull();
  }

  Future<List<UsersTableData>> getAllUsers() async {
    final query = select(usersTable)..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    return query.get();
  }

  Future<void> updateUser(UsersTableCompanion user) async {
    await (update(usersTable)..where((t) => t.userId.equals(user.userId.value))).write(user);
  }

  Future<void> updateUserStatus(String userId, String status) async {
    await (update(usersTable)..where((t) => t.userId.equals(userId))).write(
      UsersTableCompanion(status: Value(status)),
    );
  }

  Future<void> updateLastLogin(String userId, DateTime time) async {
    await (update(usersTable)..where((t) => t.userId.equals(userId))).write(
      UsersTableCompanion(lastLoginAt: Value(time)),
    );
  }

  // --- Learner Profile Queries ---

  Future<void> insertLearnerProfile(LearnerProfilesTableCompanion profile) async {
    await into(learnerProfilesTable).insert(profile);
  }

  Future<LearnerProfilesTableData?> getLearnerProfileData(String userId) async {
    final query = select(learnerProfilesTable)..where((t) => t.userId.equals(userId));
    return query.getSingleOrNull();
  }

  Future<LearnerProfile> getLearnerProfile(String userId) async {
    final row = await getLearnerProfileData(userId);
    if (row == null) {
      await into(learnerProfilesTable).insertOnConflictUpdate(
        LearnerProfilesTableCompanion(
          userId: Value(userId),
          creditBalance: const Value(AppConfig.startingCredits),
        ),
      );
      return LearnerProfile(userId: userId);
    }
    return LearnerProfile(
      userId: row.userId,
      currentLevel: row.currentLevel,
      creditBalance: row.creditBalance,
      uniqueCorrect: row.uniqueCorrect,
      streakCount: row.streakCount,
      isNameLocked: row.isNameLocked,
      reminderTime: androidTime(row.reminderHour, row.reminderMinute),
      soundEnabled: row.soundEnabled,
      hapticsEnabled: row.hapticsEnabled,
      isDarkMode: row.isDarkMode,
      locale: row.locale,
      avatarPath: row.avatarPath,
    );
  }

  Future<void> updateLearnerProfile(LearnerProfile profile) async {
    await (update(learnerProfilesTable)..where((t) => t.userId.equals(profile.userId))).write(
      LearnerProfilesTableCompanion(
        currentLevel: Value(profile.currentLevel),
        creditBalance: Value(profile.creditBalance),
        uniqueCorrect: Value(profile.uniqueCorrect),
        streakCount: Value(profile.streakCount),
        isNameLocked: Value(profile.isNameLocked),
        reminderHour: Value(profile.reminderTime.hour),
        reminderMinute: Value(profile.reminderTime.minute),
        soundEnabled: Value(profile.soundEnabled),
        hapticsEnabled: Value(profile.hapticsEnabled),
        isDarkMode: Value(profile.isDarkMode),
        locale: Value(profile.locale),
        avatarPath: Value(profile.avatarPath),
      ),
    );
  }

  Future<void> lockLearnerName(String userId) async {
    await (update(learnerProfilesTable)..where((t) => t.userId.equals(userId))).write(
      const LearnerProfilesTableCompanion(isNameLocked: Value(true)),
    );
  }

  Future<int> getLearnerCreditBalance(String userId) async {
    final row = await getLearnerProfileData(userId);
    return row?.creditBalance ?? AppConfig.startingCredits;
  }

  Future<void> setLearnerCreditBalance(String userId, int newBalance) async {
    await (update(learnerProfilesTable)..where((t) => t.userId.equals(userId))).write(
      LearnerProfilesTableCompanion(creditBalance: Value(newBalance)),
    );
  }

  // --- Active Session Queries ---

  Future<String?> getActiveUserId() async {
    final row = await (select(activeSessionsTable)..where((t) => t.id.equals(1))).getSingleOrNull();
    return row?.userId;
  }

  Future<void> setActiveSession(String userId) async {
    await into(activeSessionsTable).insertOnConflictUpdate(
      ActiveSessionsTableCompanion(
        id: const Value(1),
        userId: Value(userId),
        createdAt: Value(DateTime.now()),
      ),
    );
  }

  Future<void> clearActiveSession() async {
    await (delete(activeSessionsTable)..where((t) => t.id.equals(1))).go();
  }

  // --- Audit Logs ---

  Future<void> insertAuditLog({
    required String userId,
    required String actionType,
    required String targetTable,
    required String targetId,
    String? details,
  }) async {
    await into(auditLogsTable).insert(
      AuditLogsTableCompanion.insert(
        userId: userId,
        actionType: actionType,
        targetTable: targetTable,
        targetId: targetId,
        details: Value(details),
        loggedAt: DateTime.now(),
      ),
    );
  }

  Future<List<AuditLogsTableData>> getAuditLogs({int limit = 100}) async {
    final query = select(auditLogsTable)
      ..orderBy([(t) => OrderingTerm.desc(t.logId)])
      ..limit(limit);
    return query.get();
  }

  // --- Admin Queries ---

  Future<List<UsersTableData>> getFilteredUsers({String? query, String? role, String? status}) async {
    final q = select(usersTable);
    if (query != null && query.trim().isNotEmpty) {
      final term = '%${query.trim().toLowerCase()}%';
      q.where((t) => t.displayName.lower().like(term) | t.email.lower().like(term));
    }
    if (role != null && role.isNotEmpty) {
      q.where((t) => t.role.equals(role));
    }
    if (status != null && status.isNotEmpty) {
      q.where((t) => t.status.equals(status));
    }
    q.orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    return q.get();
  }

  Future<void> createAuthorAccount({
    required String userId,
    required String name,
    required String email,
    required String passwordHash,
    required String adminId,
  }) async {
    final now = DateTime.now();
    await into(usersTable).insert(
      UsersTableCompanion(
        userId: Value(userId),
        displayName: Value(name),
        email: Value(email.trim().toLowerCase()),
        passwordHash: Value(passwordHash),
        role: const Value('author'),
        timezone: const Value('Asia/Dhaka'),
        status: const Value('active'),
        createdAt: Value(now),
        createdBy: Value(adminId),
      ),
    );

    await insertAuditLog(
      userId: adminId,
      actionType: 'CREATE_AUTHOR',
      targetTable: 'tbluser',
      targetId: userId,
      details: 'Created author account for $email',
    );
  }

  Future<void> setAccountStatus(String userId, String status, {required String adminId}) async {
    await updateUserStatus(userId, status);
    await insertAuditLog(
      userId: adminId,
      actionType: status == 'disabled' ? 'DISABLE_ACCOUNT' : 'ENABLE_ACCOUNT',
      targetTable: 'tbluser',
      targetId: userId,
      details: 'Changed status to $status',
    );
  }

  Future<void> resetLearnerData(String userId, {required String adminId}) async {
    await (delete(wordProgressTable)..where((t) => t.userId.equals(userId))).go();
    await (delete(creditLedgerTable)..where((t) => t.userId.equals(userId))).go();
    await (delete(dailyActivityTable)..where((t) => t.userId.equals(userId))).go();
    await (delete(certificatesTable)..where((t) => t.userId.equals(userId))).go();
    await (update(learnerProfilesTable)..where((t) => t.userId.equals(userId))).write(
      const LearnerProfilesTableCompanion(
        currentLevel: Value(1),
        creditBalance: Value(AppConfig.startingCredits),
        uniqueCorrect: Value(0),
        streakCount: Value(0),
        isNameLocked: Value(false),
      ),
    );
    await (update(streakStateTable)..where((t) => t.userId.equals(userId) & t.id.equals(1))).write(
      const StreakStateTableCompanion(
        currentStreak: Value(0),
        lastActiveDateStr: Value(null),
        lastSeenTimestamp: Value(null),
      ),
    );

    await insertAuditLog(
      userId: adminId,
      actionType: 'RESET_LEARNER_PROGRESS',
      targetTable: 'tbllearnerprofile',
      targetId: userId,
      details: 'Full progress reset for learner $userId',
    );
  }

  // --- Level Configs ---

  Future<List<LevelConfigsTableData>> getAllLevelConfigs() async {
    final query = select(levelConfigsTable)..orderBy([(t) => OrderingTerm.asc(t.level)]);
    final rows = await query.get();
    if (rows.isEmpty) {
      final now = DateTime.now();
      for (final entry in defaultLevelTitles.entries) {
        await into(levelConfigsTable).insertOnConflictUpdate(
          LevelConfigsTableCompanion(
            level: Value(entry.key),
            title: Value(entry.value),
            passPercent: const Value(70),
            updatedAt: Value(now),
          ),
        );
      }
      return (select(levelConfigsTable)..orderBy([(t) => OrderingTerm.asc(t.level)])).get();
    }
    return rows;
  }

  Future<void> updateLevelConfig(int level, {String? title, int? passPercent, required String adminId}) async {
    final now = DateTime.now();
    await (update(levelConfigsTable)..where((t) => t.level.equals(level))).write(
      LevelConfigsTableCompanion(
        title: title != null ? Value(title) : const Value.absent(),
        passPercent: passPercent != null ? Value(passPercent) : const Value.absent(),
        updatedAt: Value(now),
      ),
    );

    await insertAuditLog(
      userId: adminId,
      actionType: 'UPDATE_LEVEL_CONFIG',
      targetTable: 'tbllevelconfig',
      targetId: 'level_$level',
      details: jsonEncode({'title': title, 'passPercent': passPercent}),
    );
  }

  // --- App Configs ---

  Future<Map<String, String>> getAllAppConfigs() async {
    final rows = await select(appConfigsTable).get();
    final result = Map<String, String>.from(defaultAppConfigMap);
    for (final r in rows) {
      result[r.key] = r.value;
    }
    return result;
  }

  Future<String?> getAppConfigValue(String key) async {
    final row = await (select(appConfigsTable)..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value ?? defaultAppConfigMap[key];
  }

  Future<void> setAppConfigValue(String key, String value, {required String adminId}) async {
    final now = DateTime.now();
    await into(appConfigsTable).insertOnConflictUpdate(
      AppConfigsTableCompanion(
        key: Value(key),
        value: Value(value),
        updatedAt: Value(now),
      ),
    );

    await insertAuditLog(
      userId: adminId,
      actionType: 'UPDATE_APP_CONFIG',
      targetTable: 'tblappconfig',
      targetId: key,
      details: value,
    );
  }

  Future<void> setAppConfigsBatch(Map<String, String> configs, {required String adminId}) async {
    final now = DateTime.now();
    await batch((b) {
      b.insertAllOnConflictUpdate(
        appConfigsTable,
        configs.entries.map((e) => AppConfigsTableCompanion.insert(
              key: e.key,
              value: e.value,
              updatedAt: now,
            )),
      );
    });

    await insertAuditLog(
      userId: adminId,
      actionType: 'UPDATE_APP_CONFIG',
      targetTable: 'tblappconfig',
      targetId: 'batch_${configs.length}',
      details: jsonEncode(configs),
    );
  }

  // --- Audit Log Filtering ---

  Future<List<AuditLogsTableData>> getFilteredAuditLogs({
    String? actionType,
    String? userId,
    String? query,
    DateTime? fromDate,
    DateTime? toDate,
    int limit = 100,
  }) async {
    final q = select(auditLogsTable);
    if (actionType != null && actionType.isNotEmpty) {
      q.where((t) => t.actionType.equals(actionType));
    }
    if (userId != null && userId.isNotEmpty) {
      q.where((t) => t.userId.equals(userId));
    }
    if (query != null && query.trim().isNotEmpty) {
      final term = '%${query.trim().toLowerCase()}%';
      q.where((t) => t.details.lower().like(term) | t.targetTable.lower().like(term) | t.targetId.lower().like(term));
    }
    if (fromDate != null) {
      q.where((t) => t.loggedAt.isBiggerOrEqualValue(fromDate));
    }
    if (toDate != null) {
      q.where((t) => t.loggedAt.isSmallerOrEqualValue(toDate));
    }
    q.orderBy([(t) => OrderingTerm.desc(t.logId)]);
    q.limit(limit);
    return q.get();
  }

  // --- Words Queries ---

  Future<void> insertOrUpdateWords(List<Word> words, {String? createdBy}) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(
        wordsTable,
        words.map((w) => WordsTableCompanion.insert(
              id: w.id,
              bangla: w.bangla,
              acceptedJson: jsonEncode(w.accepted),
              level: w.level,
              difficulty: w.difficulty,
              example: Value(w.example),
              createdBy: Value(createdBy),
              updatedAt: Value(DateTime.now()),
              isActive: const Value(true),
            )),
      );
    });
  }

  Future<List<Word>> getAllWords({bool onlyActive = true}) async {
    final query = select(wordsTable);
    if (onlyActive) {
      query.where((t) => t.isActive.equals(true));
    }
    final rows = await query.get();
    return rows.map(_rowToWord).toList();
  }

  Future<List<Word>> getWordsForLevel(int level, {bool onlyActive = true}) async {
    final query = select(wordsTable)..where((t) => t.level.equals(level));
    if (onlyActive) {
      query.where((t) => t.isActive.equals(true));
    }
    final rows = await query.get();
    return rows.map(_rowToWord).toList();
  }

  Future<List<Word>> getWordsByIds(List<String> ids, {bool onlyActive = true}) async {
    if (ids.isEmpty) return [];
    final query = select(wordsTable)..where((t) => t.id.isIn(ids));
    if (onlyActive) {
      query.where((t) => t.isActive.equals(true));
    }
    final rows = await query.get();
    return rows.map(_rowToWord).toList();
  }

  Word _rowToWord(WordsTableData row) {
    List<String> accepted = [];
    try {
      accepted = (jsonDecode(row.acceptedJson) as List<dynamic>)
          .map((e) => e.toString())
          .toList();
    } catch (_) {
      accepted = [row.bangla];
    }

    return Word(
      id: row.id,
      bangla: row.bangla,
      accepted: accepted,
      level: row.level,
      difficulty: row.difficulty,
      example: row.example,
      createdBy: row.createdBy,
      updatedAt: row.updatedAt,
      isActive: row.isActive,
    );
  }

  // --- Author Queries ---

  Future<List<Word>> getAuthorWords({
    String? searchQuery,
    int? level,
    String? difficulty,
    bool? isActive,
  }) async {
    final query = select(wordsTable);
    if (searchQuery != null && searchQuery.trim().isNotEmpty) {
      final term = '%${searchQuery.trim()}%';
      query.where((t) => t.bangla.like(term) | t.acceptedJson.like(term));
    }
    if (level != null) {
      query.where((t) => t.level.equals(level));
    }
    if (difficulty != null && difficulty.isNotEmpty) {
      query.where((t) => t.difficulty.equals(difficulty));
    }
    if (isActive != null) {
      query.where((t) => t.isActive.equals(isActive));
    }
    query.orderBy([(t) => OrderingTerm.asc(t.level), (t) => OrderingTerm.asc(t.bangla)]);
    final rows = await query.get();
    return rows.map(_rowToWord).toList();
  }

  Future<Word?> getWordById(String id) async {
    final query = select(wordsTable)..where((t) => t.id.equals(id));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _rowToWord(row);
  }

  Future<void> addWord(Word word, {required String authorId}) async {
    final now = DateTime.now();
    await into(wordsTable).insert(
      WordsTableCompanion.insert(
        id: word.id,
        bangla: word.bangla,
        acceptedJson: jsonEncode(word.accepted),
        level: word.level,
        difficulty: word.difficulty,
        example: Value(word.example),
        createdBy: Value(authorId),
        updatedAt: Value(now),
        isActive: Value(word.isActive),
      ),
    );

    await insertAuditLog(
      userId: authorId,
      actionType: 'CREATE_WORD',
      targetTable: 'tblword',
      targetId: word.id,
      details: jsonEncode(word.toJson()),
    );
  }

  Future<void> updateWord(Word word, {required String authorId}) async {
    final now = DateTime.now();
    await (update(wordsTable)..where((t) => t.id.equals(word.id))).write(
      WordsTableCompanion(
        bangla: Value(word.bangla),
        acceptedJson: Value(jsonEncode(word.accepted)),
        level: Value(word.level),
        difficulty: Value(word.difficulty),
        example: Value(word.example),
        updatedAt: Value(now),
        isActive: Value(word.isActive),
      ),
    );

    await insertAuditLog(
      userId: authorId,
      actionType: 'UPDATE_WORD',
      targetTable: 'tblword',
      targetId: word.id,
      details: jsonEncode(word.toJson()),
    );
  }

  Future<void> setWordActiveStatus(String wordId, bool isActive, {required String authorId}) async {
    final now = DateTime.now();
    await (update(wordsTable)..where((t) => t.id.equals(wordId))).write(
      WordsTableCompanion(
        isActive: Value(isActive),
        updatedAt: Value(now),
      ),
    );

    await insertAuditLog(
      userId: authorId,
      actionType: isActive ? 'ENABLE_WORD' : 'DISABLE_WORD',
      targetTable: 'tblword',
      targetId: wordId,
      details: jsonEncode({'isActive': isActive}),
    );
  }

  Future<void> importWordsBatch(List<Word> words, {required String authorId}) async {
    await batch((b) {
      b.insertAllOnConflictUpdate(
        wordsTable,
        words.map((w) => WordsTableCompanion.insert(
              id: w.id,
              bangla: w.bangla,
              acceptedJson: jsonEncode(w.accepted),
              level: w.level,
              difficulty: w.difficulty,
              example: Value(w.example),
              createdBy: Value(authorId),
              updatedAt: Value(DateTime.now()),
              isActive: Value(w.isActive),
            )),
      );
    });

    await insertAuditLog(
      userId: authorId,
      actionType: 'IMPORT_CSV',
      targetTable: 'tblword',
      targetId: 'batch_${words.length}',
      details: 'Imported ${words.length} words from CSV',
    );
  }

  Future<List<MostMissedWord>> getMostMissedWords({int limit = 50}) async {
    final query = select(wordProgressTable).join([
      innerJoin(wordsTable, wordsTable.id.equalsExp(wordProgressTable.wordId)),
    ]);
    query.where(wordProgressTable.missCount.isBiggerThanValue(0));
    query.orderBy([OrderingTerm.desc(wordProgressTable.missCount)]);
    query.limit(limit);

    final rows = await query.get();
    return rows.map((r) {
      final progressData = r.readTable(wordProgressTable);
      final wordData = r.readTable(wordsTable);
      final word = _rowToWord(wordData);
      final attempts = progressData.attempts;
      final missCount = progressData.missCount;
      final missRate = attempts > 0 ? (missCount / attempts) * 100 : 0.0;
      return MostMissedWord(
        word: word,
        attempts: attempts,
        missCount: missCount,
        missRate: missRate,
      );
    }).toList();
  }

  // --- Progress Queries (Scoped by UserID) ---

  Future<void> saveWordProgress(
    WordProgress progress, {
    String? userId,
    DateTime? nextReviewAt,
    bool isPaid = false,
  }) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    await into(wordProgressTable).insertOnConflictUpdate(
      WordProgressTableCompanion(
        userId: Value(uId),
        wordId: Value(progress.wordId),
        status: Value(progress.status.toDbString()),
        attempts: Value(progress.attempts),
        missCount: Value(progress.missCount),
        lastAttemptAt: Value(progress.lastAttemptAt ?? DateTime.now()),
        nextReviewAt: Value(nextReviewAt),
        isPaid: Value(isPaid),
      ),
    );
  }

  Future<WordProgress?> getProgressForWord(String wordId, {String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final query = select(wordProgressTable)
      ..where((t) => t.userId.equals(uId) & t.wordId.equals(wordId));
    final row = await query.getSingleOrNull();
    if (row == null) return null;
    return _rowToProgress(row);
  }

  Future<Map<String, WordProgress>> getAllProgressMap({String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final rows = await (select(wordProgressTable)..where((t) => t.userId.equals(uId))).get();
    return {for (final r in rows) r.wordId: _rowToProgress(r)};
  }

  Future<List<String>> getMissedWordIds({String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final query = select(wordProgressTable)
      ..where((t) => t.userId.equals(uId) & (t.missCount.isBiggerThanValue(0) | t.status.equals('learning')));
    final rows = await query.get();
    return rows.map((r) => r.wordId).toList();
  }

  WordProgress _rowToProgress(WordProgressTableData row) {
    return WordProgress(
      wordId: row.wordId,
      status: WordStatus.fromString(row.status),
      attempts: row.attempts,
      missCount: row.missCount,
      lastAttemptAt: row.lastAttemptAt,
    );
  }

  Future<int> getTotalMasteredCount({String? userId, bool countPaidRetry = true}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final count = countAll();
    final query = selectOnly(wordProgressTable)
      ..addColumns([count])
      ..where(wordProgressTable.userId.equals(uId) & wordProgressTable.status.equals('mastered'));

    if (!countPaidRetry) {
      query.where(wordProgressTable.isPaid.equals(false));
    }

    final result = await query.map((row) => row.read(count)).getSingle();
    return result ?? 0;
  }

  Future<int> getMasteredCountForLevel(int level, {String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final joined = select(wordProgressTable).join([
      innerJoin(wordsTable, wordsTable.id.equalsExp(wordProgressTable.wordId)),
    ]);
    joined.where(
      wordProgressTable.userId.equals(uId) &
      wordsTable.level.equals(level) &
      wordProgressTable.status.equals('mastered'),
    );

    final rows = await joined.get();
    return rows.length;
  }

  // --- Credit Queries (Scoped by UserID) ---

  Future<int> getCreditBalance({String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    return getLearnerCreditBalance(uId);
  }

  Future<void> setCreditBalance(int newBalance, {String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    return setLearnerCreditBalance(uId, newBalance);
  }

  Future<List<CreditLedgerEntry>> getCreditLedger({String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final query = select(creditLedgerTable)
      ..where((t) => t.userId.equals(uId))
      ..orderBy([(t) => OrderingTerm.desc(t.id)]);
    final rows = await query.get();
    return rows
        .map((r) => CreditLedgerEntry(
              id: r.id,
              delta: r.delta,
              type: r.type,
              refId: r.refId,
              balanceAfter: r.balanceAfter,
              at: r.createdAt,
            ))
        .toList();
  }

  Future<void> insertCreditLedgerEntry({
    required int delta,
    required String type,
    required String refId,
    required int balanceAfter,
    required DateTime at,
    String? userId,
  }) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    await into(creditLedgerTable).insert(
      CreditLedgerTableCompanion.insert(
        userId: Value(uId),
        delta: delta,
        type: type,
        refId: Value(refId),
        balanceAfter: balanceAfter,
        createdAt: at,
      ),
    );
  }

  Future<bool> hasCreditRewardBeenGranted(String refId, {String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final query = select(creditLedgerTable)
      ..where((t) => t.userId.equals(uId) & t.refId.equals(refId));
    final row = await query.getSingleOrNull();
    return row != null;
  }

  // --- Streak & Activity Queries (Scoped by UserID) ---

  Future<StreakStateTableData> getStreakState({String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final row = await (select(streakStateTable)
          ..where((t) => t.userId.equals(uId) & t.id.equals(1)))
        .getSingleOrNull();
    if (row == null) {
      await into(streakStateTable).insertOnConflictUpdate(
        StreakStateTableCompanion(userId: Value(uId), id: const Value(1), currentStreak: const Value(0)),
      );
      return StreakStateTableData(
        userId: uId,
        id: 1,
        currentStreak: 0,
        lastActiveDateStr: null,
        lastSeenTimestamp: null,
      );
    }
    return row;
  }

  Future<void> updateStreakState({
    required int currentStreak,
    String? lastActiveDateStr,
    DateTime? lastSeenTimestamp,
    String? userId,
  }) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    await (update(streakStateTable)
          ..where((t) => t.userId.equals(uId) & t.id.equals(1)))
        .write(
      StreakStateTableCompanion(
        currentStreak: Value(currentStreak),
        lastActiveDateStr: Value(lastActiveDateStr),
        lastSeenTimestamp: Value(lastSeenTimestamp),
      ),
    );
  }

  Future<DailyActivityTableData?> getDailyActivity(String dateStr, {String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    return (select(dailyActivityTable)
          ..where((t) => t.userId.equals(uId) & t.dateStr.equals(dateStr)))
        .getSingleOrNull();
  }

  Future<void> saveDailyActivity(DailyActivityTableData data, {String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    await into(dailyActivityTable).insertOnConflictUpdate(
      DailyActivityTableCompanion(
        userId: Value(uId),
        dateStr: Value(data.dateStr),
        wordsAttemptedJson: Value(data.wordsAttemptedJson),
        count: Value(data.count),
        isActive: Value(data.isActive),
        lastAttemptTimestamp: Value(data.lastAttemptTimestamp),
      ),
    );
  }

  Future<List<DailyActivityTableData>> getRecentDailyActivities(int days, {String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final query = select(dailyActivityTable)
      ..where((t) => t.userId.equals(uId))
      ..orderBy([(t) => OrderingTerm.desc(t.dateStr)])
      ..limit(days);
    return query.get();
  }

  // --- Certificate Queries (Scoped by UserID) ---

  Future<List<CertificateModel>> getAllCertificates({String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final rows = await (select(certificatesTable)
          ..where((t) => t.userId.equals(uId) & t.isRevoked.equals(false)))
        .get();
    return rows
        .map((r) => CertificateModel(
              id: r.id,
              milestone: r.milestone,
              issuedAt: r.issuedAt,
              displayName: r.displayName,
            ))
        .toList();
  }

  Future<bool> isCertificateIssued(int milestone, {String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    final query = select(certificatesTable)
      ..where((t) => t.userId.equals(uId) & t.milestone.equals(milestone) & t.isRevoked.equals(false));
    final row = await query.getSingleOrNull();
    return row != null;
  }

  Future<void> insertCertificate(CertificateModel cert, {String? userId}) async {
    final uId = userId ?? await getActiveUserId() ?? 'local-learner-001';
    await into(certificatesTable).insert(
      CertificatesTableCompanion.insert(
        userId: Value(uId),
        id: cert.id,
        milestone: cert.milestone,
        issuedAt: cert.issuedAt,
        displayName: cert.displayName,
      ),
    );
  }

  // Backward compatible UserProfile methods (for tests/legacy until fully swapped)
  Future<UserProfile> getUserProfile() async {
    final userId = await getActiveUserId() ?? 'local-learner-001';
    final user = await getUserById(userId);
    final profile = await getLearnerProfile(userId);
    return UserProfile(
      displayName: user?.displayName ?? 'Learner',
      isNameLocked: profile.isNameLocked,
      hasCompletedOnboarding: true,
      reminderTime: profile.reminderTime,
      soundEnabled: profile.soundEnabled,
      hapticsEnabled: profile.hapticsEnabled,
      isDarkMode: profile.isDarkMode,
      locale: profile.locale,
      avatarPath: profile.avatarPath,
    );
  }

  Future<void> updateUserProfile(UserProfile profile) async {
    final userId = await getActiveUserId() ?? 'local-learner-001';
    if (!profile.isNameLocked) {
      await (update(usersTable)..where((t) => t.userId.equals(userId))).write(
        UsersTableCompanion(displayName: Value(profile.displayName)),
      );
    }
    await (update(learnerProfilesTable)..where((t) => t.userId.equals(userId))).write(
      LearnerProfilesTableCompanion(
        isNameLocked: Value(profile.isNameLocked),
        reminderHour: Value(profile.reminderTime.hour),
        reminderMinute: Value(profile.reminderTime.minute),
        soundEnabled: Value(profile.soundEnabled),
        hapticsEnabled: Value(profile.hapticsEnabled),
        isDarkMode: Value(profile.isDarkMode),
        locale: Value(profile.locale),
        avatarPath: Value(profile.avatarPath),
      ),
    );
  }

  Future<void> lockUserName() async {
    final userId = await getActiveUserId() ?? 'local-learner-001';
    await lockLearnerName(userId);
  }

  // Reset database (for dev tools)
  Future<void> resetAllData() async {
    await delete(wordsTable).go();
    await delete(wordProgressTable).go();
    await delete(creditLedgerTable).go();
    await delete(dailyActivityTable).go();
    await delete(certificatesTable).go();
    await (update(learnerProfilesTable)).write(
      const LearnerProfilesTableCompanion(
        creditBalance: Value(AppConfig.startingCredits),
        isNameLocked: Value(false),
      ),
    );
    await (update(streakStateTable)).write(
      const StreakStateTableCompanion(
        currentStreak: Value(0),
        lastActiveDateStr: Value(null),
        lastSeenTimestamp: Value(null),
      ),
    );
  }
}

TimeOfDay androidTime(int hour, int minute) => TimeOfDay(hour: hour, minute: minute);
