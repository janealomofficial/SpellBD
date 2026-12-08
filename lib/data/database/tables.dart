import 'package:drift/drift.dart';

// --- Users & Roles ---

class UsersTable extends Table {
  TextColumn get userId => text()();
  TextColumn get displayName => text()();
  TextColumn get email => text().unique()();
  TextColumn get passwordHash => text()();
  TextColumn get role => text().withDefault(const Constant('learner'))(); // learner, author, admin
  TextColumn get timezone => text().withDefault(const Constant('Asia/Dhaka'))();
  TextColumn get status => text().withDefault(const Constant('active'))(); // active, disabled
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get lastLoginAt => dateTime().nullable()();
  TextColumn get createdBy => text().nullable()();

  @override
  Set<Column> get primaryKey => {userId};
}

class LearnerProfilesTable extends Table {
  TextColumn get userId => text()();
  IntColumn get currentLevel => integer().withDefault(const Constant(1))();
  IntColumn get creditBalance => integer().withDefault(const Constant(3))();
  IntColumn get uniqueCorrect => integer().withDefault(const Constant(0))();
  IntColumn get streakCount => integer().withDefault(const Constant(0))();
  BoolColumn get isNameLocked => boolean().withDefault(const Constant(false))();
  IntColumn get reminderHour => integer().withDefault(const Constant(20))();
  IntColumn get reminderMinute => integer().withDefault(const Constant(0))();
  BoolColumn get soundEnabled => boolean().withDefault(const Constant(true))();
  BoolColumn get hapticsEnabled => boolean().withDefault(const Constant(true))();
  BoolColumn get isDarkMode => boolean().withDefault(const Constant(false))();
  TextColumn get locale => text().withDefault(const Constant('bn'))();
  TextColumn get avatarPath => text().nullable()();

  @override
  Set<Column> get primaryKey => {userId};
}

class ActiveSessionsTable extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get userId => text()();
  DateTimeColumn get createdAt => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

class AuditLogsTable extends Table {
  IntColumn get logId => integer().autoIncrement()();
  TextColumn get userId => text()();
  TextColumn get actionType => text()();
  TextColumn get targetTable => text()();
  TextColumn get targetId => text()();
  TextColumn get details => text().nullable()();
  DateTimeColumn get loggedAt => dateTime()();
}

// --- Configuration & Admin Tables ---

class AppConfigsTable extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {key};
}

class LevelConfigsTable extends Table {
  IntColumn get level => integer()();
  TextColumn get title => text()();
  IntColumn get passPercent => integer().withDefault(const Constant(70))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {level};
}

// --- Word Bank ---

class WordsTable extends Table {
  TextColumn get id => text()();
  TextColumn get bangla => text()();
  TextColumn get acceptedJson => text()();
  IntColumn get level => integer()();
  TextColumn get difficulty => text()();
  TextColumn get example => text().withDefault(const Constant(''))();
  TextColumn get createdBy => text().nullable()();
  DateTimeColumn get updatedAt => dateTime().nullable()();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();

  @override
  Set<Column> get primaryKey => {id};
}

// --- Learner Progress (Scoped by UserID) ---

class WordProgressTable extends Table {
  TextColumn get userId => text().withDefault(const Constant('local-learner-001'))();
  TextColumn get wordId => text()();
  TextColumn get status => text().withDefault(const Constant('new'))();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  IntColumn get missCount => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastAttemptAt => dateTime().nullable()();
  DateTimeColumn get nextReviewAt => dateTime().nullable()();
  BoolColumn get isPaid => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {userId, wordId};
}

class CreditLedgerTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get userId => text().withDefault(const Constant('local-learner-001'))();
  IntColumn get delta => integer()();
  TextColumn get type => text()();
  TextColumn get refId => text().withDefault(const Constant(''))();
  IntColumn get balanceAfter => integer()();
  DateTimeColumn get createdAt => dateTime()();
}

class DailyActivityTable extends Table {
  TextColumn get userId => text().withDefault(const Constant('local-learner-001'))();
  TextColumn get dateStr => text()(); // format YYYY-MM-DD
  TextColumn get wordsAttemptedJson => text().withDefault(const Constant('[]'))();
  IntColumn get count => integer().withDefault(const Constant(0))();
  BoolColumn get isActive => boolean().withDefault(const Constant(false))();
  DateTimeColumn get lastAttemptTimestamp => dateTime()();

  @override
  Set<Column> get primaryKey => {userId, dateStr};
}

class StreakStateTable extends Table {
  TextColumn get userId => text().withDefault(const Constant('local-learner-001'))();
  IntColumn get id => integer().withDefault(const Constant(1))();
  IntColumn get currentStreak => integer().withDefault(const Constant(0))();
  TextColumn get lastActiveDateStr => text().nullable()();
  DateTimeColumn get lastSeenTimestamp => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {userId, id};
}

class CertificatesTable extends Table {
  TextColumn get userId => text().withDefault(const Constant('local-learner-001'))();
  TextColumn get id => text()();
  IntColumn get milestone => integer()();
  DateTimeColumn get issuedAt => dateTime()();
  TextColumn get displayName => text()();
  BoolColumn get isRevoked => boolean().withDefault(const Constant(false))();
  TextColumn get revokedReason => text().nullable()();

  @override
  Set<Column> get primaryKey => {userId, id};
}

// Deprecated legacy table kept for smooth v2 -> v3 migration
class UserProfileTable extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get displayName => text().withDefault(const Constant('Learner'))();
  BoolColumn get isNameLocked => boolean().withDefault(const Constant(false))();
  BoolColumn get hasCompletedOnboarding => boolean().withDefault(const Constant(false))();
  IntColumn get reminderHour => integer().withDefault(const Constant(20))();
  IntColumn get reminderMinute => integer().withDefault(const Constant(0))();
  BoolColumn get soundEnabled => boolean().withDefault(const Constant(true))();
  BoolColumn get hapticsEnabled => boolean().withDefault(const Constant(true))();
  BoolColumn get isDarkMode => boolean().withDefault(const Constant(false))();
  TextColumn get locale => text().withDefault(const Constant('bn'))();
  IntColumn get creditBalance => integer().withDefault(const Constant(3))();

  @override
  Set<Column> get primaryKey => {id};
}
