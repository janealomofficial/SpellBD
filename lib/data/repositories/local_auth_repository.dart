import 'dart:async';
import 'package:drift/drift.dart';

import '../../core/config/app_config.dart';
import '../../core/security/password_hasher.dart';
import '../../domain/models/learner_profile.dart';
import '../../domain/models/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../database/app_database.dart';

class LocalAuthRepository implements AuthRepository {
  final AppDatabase db;
  final StreamController<User?> _userStreamController = StreamController<User?>.broadcast();

  LocalAuthRepository({required this.db});

  @override
  Stream<User?> watchCurrentUser() => _userStreamController.stream;

  @override
  Future<User?> getCurrentUser() async {
    final activeUserId = await db.getActiveUserId();
    if (activeUserId == null) return null;
    final row = await db.getUserById(activeUserId);
    if (row == null) return null;
    return _rowToUser(row);
  }

  @override
  Future<User> registerLearner({
    required String displayName,
    required String email,
    required String password,
  }) async {
    final emailError = PasswordHasher.validateEmail(email);
    if (emailError != null) {
      throw ArgumentError(emailError);
    }

    final passwordError = PasswordHasher.validatePassword(password);
    if (passwordError != null) {
      throw ArgumentError(passwordError);
    }

    final cleanName = displayName.trim();
    if (cleanName.isEmpty) {
      throw ArgumentError('Full name cannot be empty.');
    }

    final cleanEmail = email.trim().toLowerCase();
    final existing = await db.getUserByEmail(cleanEmail);
    if (existing != null) {
      throw StateError('An account with this email address already exists.');
    }

    final userId = 'learner_${DateTime.now().millisecondsSinceEpoch}';
    final passwordHash = await PasswordHasher.hashPassword(password);
    final now = DateTime.now();

    await db.insertUser(
      UsersTableCompanion(
        userId: Value(userId),
        displayName: Value(cleanName),
        email: Value(cleanEmail),
        passwordHash: Value(passwordHash),
        role: const Value('learner'),
        timezone: const Value('Asia/Dhaka'),
        status: const Value('active'),
        createdAt: Value(now),
        lastLoginAt: Value(null),
      ),
    );

    await db.insertLearnerProfile(
      LearnerProfilesTableCompanion(
        userId: Value(userId),
        currentLevel: const Value(1),
        creditBalance: const Value(AppConfig.startingCredits),
        uniqueCorrect: const Value(0),
        streakCount: const Value(0),
        isNameLocked: const Value(false),
      ),
    );

    return User(
      userId: userId,
      displayName: cleanName,
      email: cleanEmail,
      role: UserRole.learner,
      timezone: 'Asia/Dhaka',
      status: UserStatus.active,
      createdAt: now,
      lastLoginAt: null,
    );
  }

  @override
  Future<User> login({
    required String email,
    required String password,
  }) async {
    final cleanEmail = email.trim().toLowerCase();
    final row = await db.getUserByEmail(cleanEmail);
    if (row == null) {
      throw StateError('Invalid email or password.');
    }

    if (row.status == 'disabled') {
      throw StateError('This account is disabled. Please contact an administrator.');
    }

    final isValid = await PasswordHasher.verifyPassword(password, row.passwordHash);
    if (!isValid) {
      throw StateError('Invalid email or password.');
    }

    final now = DateTime.now();
    await db.updateLastLogin(row.userId, now);
    await db.setActiveSession(row.userId);

    final user = _rowToUser(row).copyWith(lastLoginAt: now);
    _userStreamController.add(user);
    return user;
  }

  @override
  Future<void> logout() async {
    await db.clearActiveSession();
    _userStreamController.add(null);
  }

  @override
  Future<void> updateDisplayName(String newName) async {
    final currentUser = await getCurrentUser();
    if (currentUser == null) return;

    final profile = await db.getLearnerProfile(currentUser.userId);
    if (profile.isNameLocked) {
      throw StateError('Name is permanently locked because an official certificate has been issued.');
    }

    final cleanName = newName.trim();
    if (cleanName.isEmpty) {
      throw ArgumentError('Display name cannot be empty.');
    }

    await db.updateUser(
      UsersTableCompanion(
        userId: Value(currentUser.userId),
        displayName: Value(cleanName),
      ),
    );

    final updated = currentUser.copyWith(displayName: cleanName);
    _userStreamController.add(updated);
  }

  @override
  Future<LearnerProfile?> getLearnerProfile(String userId) async {
    return db.getLearnerProfile(userId);
  }

  @override
  Future<void> updateLearnerProfile(LearnerProfile profile) async {
    await db.updateLearnerProfile(profile);
  }

  @override
  Future<void> lockLearnerName(String userId) async {
    await db.lockLearnerName(userId);
  }

  User _rowToUser(UsersTableData row) {
    return User(
      userId: row.userId,
      displayName: row.displayName,
      email: row.email,
      role: UserRole.fromString(row.role),
      timezone: row.timezone,
      status: UserStatus.fromString(row.status),
      createdAt: row.createdAt,
      lastLoginAt: row.lastLoginAt,
      createdBy: row.createdBy,
    );
  }
}
