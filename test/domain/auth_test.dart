import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/core/config/app_config.dart';
import 'package:spell_bd/data/database/app_database.dart';
import 'package:spell_bd/data/repositories/local_auth_repository.dart';
import 'package:spell_bd/domain/models/user.dart';

void main() {
  late AppDatabase db;
  late LocalAuthRepository authRepo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    authRepo = LocalAuthRepository(db: db);
  });

  tearDown(() async {
    await db.close();
  });

  group('LocalAuthRepository', () {
    test('seeds Admin and Author demo accounts on creation', () async {
      // Test getUserByEmail for seeded admin
      final adminRow = await db.getUserByEmail('admin@spelling.local');
      expect(adminRow, isNotNull);
      expect(adminRow!.role, equals('admin'));

      // Test getUserByEmail for seeded author
      final authorRow = await db.getUserByEmail('author@spelling.local');
      expect(authorRow, isNotNull);
      expect(authorRow!.role, equals('author'));
    });

    test('registerLearner creates learner account and initial profile', () async {
      final user = await authRepo.registerLearner(
        displayName: 'Rahim Khan',
        email: 'rahim@test.com',
        password: 'Password123',
      );

      expect(user.displayName, equals('Rahim Khan'));
      expect(user.email, equals('rahim@test.com'));
      expect(user.role, equals(UserRole.learner));
      expect(user.status, equals(UserStatus.active));

      final profile = await authRepo.getLearnerProfile(user.userId);
      expect(profile, isNotNull);
      expect(profile!.creditBalance, equals(AppConfig.startingCredits));
      expect(profile.currentLevel, equals(1));
    });

    test('registerLearner rejects duplicate email address', () async {
      await authRepo.registerLearner(
        displayName: 'User One',
        email: 'duplicate@test.com',
        password: 'Password123',
      );

      expect(
        () => authRepo.registerLearner(
          displayName: 'User Two',
          email: 'duplicate@test.com',
          password: 'Password456',
        ),
        throwsA(isA<StateError>()),
      );
    });

    test('login succeeds with correct password and saves active session', () async {
      await authRepo.registerLearner(
        displayName: 'Login User',
        email: 'login@test.com',
        password: 'Secret1234',
      );

      final loggedIn = await authRepo.login(
        email: 'login@test.com',
        password: 'Secret1234',
      );

      expect(loggedIn.email, equals('login@test.com'));

      final currentUser = await authRepo.getCurrentUser();
      expect(currentUser, isNotNull);
      expect(currentUser!.userId, equals(loggedIn.userId));
    });

    test('login fails with incorrect password', () async {
      await authRepo.registerLearner(
        displayName: 'Login User',
        email: 'login2@test.com',
        password: 'Secret1234',
      );

      expect(
        () => authRepo.login(
          email: 'login2@test.com',
          password: 'WrongPassword1',
        ),
        throwsA(isA<StateError>()),
      );
    });

    test('disabled account is prevented from logging in', () async {
      final user = await authRepo.registerLearner(
        displayName: 'Blocked User',
        email: 'blocked@test.com',
        password: 'Secret1234',
      );

      // Disable account
      await db.updateUserStatus(user.userId, 'disabled');

      expect(
        () => authRepo.login(
          email: 'blocked@test.com',
          password: 'Secret1234',
        ),
        throwsA(isA<StateError>()),
      );
    });

    test('logout clears active session', () async {
      await authRepo.registerLearner(
        displayName: 'Logout User',
        email: 'logout@test.com',
        password: 'Secret1234',
      );

      await authRepo.login(
        email: 'logout@test.com',
        password: 'Secret1234',
      );

      expect(await authRepo.getCurrentUser(), isNotNull);

      await authRepo.logout();

      expect(await authRepo.getCurrentUser(), isNull);
    });
  });
}
