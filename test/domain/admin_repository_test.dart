import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/data/database/app_database.dart';
import 'package:spell_bd/data/repositories/local_admin_repository.dart';
import 'package:spell_bd/domain/models/user.dart';
import 'package:spell_bd/domain/models/word_progress.dart';

void main() {
  late AppDatabase db;
  late LocalAdminRepository adminRepo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    adminRepo = LocalAdminRepository(db: db);
  });

  tearDown(() async {
    await db.close();
  });

  group('LocalAdminRepository', () {
    test('getUsers returns seeded users with filtering', () async {
      final allUsers = await adminRepo.getUsers();
      expect(allUsers.length, greaterThanOrEqualTo(3)); // Admin, Author, Learner

      final adminsOnly = await adminRepo.getUsers(role: 'admin');
      expect(adminsOnly.length, equals(1));
      expect(adminsOnly.first.email, equals('admin@spelling.local'));

      final searched = await adminRepo.getUsers(query: 'author');
      expect(searched.any((u) => u.email == 'author@spelling.local'), isTrue);
    });

    test('createAuthorAccount creates author user and records audit log', () async {
      final newAuthor = await adminRepo.createAuthorAccount(
        name: 'Monirul Author',
        email: 'monirul@spelling.local',
        temporaryPassword: 'AuthorSecret123',
        adminId: 'admin-001',
      );

      expect(newAuthor.displayName, equals('Monirul Author'));
      expect(newAuthor.email, equals('monirul@spelling.local'));
      expect(newAuthor.role, equals(UserRole.author));
      expect(newAuthor.createdBy, equals('admin-001'));

      final auditLogs = await adminRepo.getAuditLogs(actionType: 'CREATE_AUTHOR');
      expect(auditLogs.any((l) => l.targetId == newAuthor.userId), isTrue);
    });

    test('setUserStatus toggles user status and records audit log', () async {
      final users = await adminRepo.getUsers(role: 'author');
      final author = users.first;

      await adminRepo.setUserStatus(author.userId, 'disabled', adminId: 'admin-001');

      var updated = await adminRepo.getUsers(query: author.email);
      expect(updated.first.status, equals(UserStatus.disabled));

      var auditLogs = await adminRepo.getAuditLogs(actionType: 'DISABLE_ACCOUNT');
      expect(auditLogs.any((l) => l.targetId == author.userId), isTrue);

      await adminRepo.setUserStatus(author.userId, 'active', adminId: 'admin-001');
      updated = await adminRepo.getUsers(query: author.email);
      expect(updated.first.status, equals(UserStatus.active));

      auditLogs = await adminRepo.getAuditLogs(actionType: 'ENABLE_ACCOUNT');
      expect(auditLogs.any((l) => l.targetId == author.userId), isTrue);
    });

    test('resetLearnerProgress clears learner data and records audit log', () async {
      const learnerId = 'local-learner-001';

      // Insert progress, streak, and credits
      await db.saveWordProgress(
        const WordProgress(wordId: 'test_w', status: WordStatus.mastered, attempts: 2),
        userId: learnerId,
      );
      await db.setLearnerCreditBalance(learnerId, 25);
      await db.updateStreakState(currentStreak: 5, userId: learnerId);

      // Reset
      await adminRepo.resetLearnerProgress(learnerId, adminId: 'admin-001');

      // Verify reset
      final progressMap = await db.getAllProgressMap(userId: learnerId);
      expect(progressMap.isEmpty, isTrue);

      final balance = await db.getLearnerCreditBalance(learnerId);
      expect(balance, equals(3)); // AppConfig.startingCredits

      final streak = await db.getStreakState(userId: learnerId);
      expect(streak.currentStreak, equals(0));

      final auditLogs = await adminRepo.getAuditLogs(actionType: 'RESET_LEARNER_PROGRESS');
      expect(auditLogs.any((l) => l.targetId == learnerId), isTrue);
    });

    test('getLevelConfigs and updateLevelConfig', () async {
      final configs = await adminRepo.getLevelConfigs();
      expect(configs.length, equals(10));
      expect(configs.first.passPercent, equals(70));

      await adminRepo.updateLevelConfig(
        1,
        title: 'Beginner Foundations',
        passPercent: 80,
        adminId: 'admin-001',
      );

      final updatedConfigs = await adminRepo.getLevelConfigs();
      final level1 = updatedConfigs.firstWhere((c) => c.level == 1);
      expect(level1.title, equals('Beginner Foundations'));
      expect(level1.passPercent, equals(80));

      final auditLogs = await adminRepo.getAuditLogs(actionType: 'UPDATE_LEVEL_CONFIG');
      expect(auditLogs.any((l) => l.targetId == 'level_1'), isTrue);
    });

    test('getRewardRules and updateRewardRules', () async {
      final initialRules = await adminRepo.getRewardRules();
      expect(initialRules.freeAttemptsPerWord, equals(3));
      expect(initialRules.retryCost, equals(1));

      final updated = initialRules.copyWith(
        freeAttemptsPerWord: 4,
        retryCost: 2,
        hardWordReward: 3,
        streakReward: 15,
      );

      await adminRepo.updateRewardRules(updated, adminId: 'admin-001');

      final fetched = await adminRepo.getRewardRules();
      expect(fetched.freeAttemptsPerWord, equals(4));
      expect(fetched.retryCost, equals(2));
      expect(fetched.hardWordReward, equals(3));
      expect(fetched.streakReward, equals(15));

      final auditLogs = await adminRepo.getAuditLogs(actionType: 'UPDATE_APP_CONFIG');
      expect(auditLogs.isNotEmpty, isTrue);
    });
  });
}
