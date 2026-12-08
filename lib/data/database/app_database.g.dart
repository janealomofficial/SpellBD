// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UsersTableTable extends UsersTable
    with TableInfo<$UsersTableTable, UsersTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emailMeta = const VerificationMeta('email');
  @override
  late final GeneratedColumn<String> email = GeneratedColumn<String>(
    'email',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways('UNIQUE'),
  );
  static const VerificationMeta _passwordHashMeta = const VerificationMeta(
    'passwordHash',
  );
  @override
  late final GeneratedColumn<String> passwordHash = GeneratedColumn<String>(
    'password_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('learner'),
  );
  static const VerificationMeta _timezoneMeta = const VerificationMeta(
    'timezone',
  );
  @override
  late final GeneratedColumn<String> timezone = GeneratedColumn<String>(
    'timezone',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Asia/Dhaka'),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('active'),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastLoginAtMeta = const VerificationMeta(
    'lastLoginAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastLoginAt = GeneratedColumn<DateTime>(
    'last_login_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    displayName,
    email,
    passwordHash,
    role,
    timezone,
    status,
    createdAt,
    lastLoginAt,
    createdBy,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UsersTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('email')) {
      context.handle(
        _emailMeta,
        email.isAcceptableOrUnknown(data['email']!, _emailMeta),
      );
    } else if (isInserting) {
      context.missing(_emailMeta);
    }
    if (data.containsKey('password_hash')) {
      context.handle(
        _passwordHashMeta,
        passwordHash.isAcceptableOrUnknown(
          data['password_hash']!,
          _passwordHashMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_passwordHashMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    if (data.containsKey('timezone')) {
      context.handle(
        _timezoneMeta,
        timezone.isAcceptableOrUnknown(data['timezone']!, _timezoneMeta),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('last_login_at')) {
      context.handle(
        _lastLoginAtMeta,
        lastLoginAt.isAcceptableOrUnknown(
          data['last_login_at']!,
          _lastLoginAtMeta,
        ),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  UsersTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UsersTableData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      email: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}email'],
      )!,
      passwordHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}password_hash'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      )!,
      timezone: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}timezone'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      lastLoginAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_login_at'],
      ),
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
    );
  }

  @override
  $UsersTableTable createAlias(String alias) {
    return $UsersTableTable(attachedDatabase, alias);
  }
}

class UsersTableData extends DataClass implements Insertable<UsersTableData> {
  final String userId;
  final String displayName;
  final String email;
  final String passwordHash;
  final String role;
  final String timezone;
  final String status;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final String? createdBy;
  const UsersTableData({
    required this.userId,
    required this.displayName,
    required this.email,
    required this.passwordHash,
    required this.role,
    required this.timezone,
    required this.status,
    required this.createdAt,
    this.lastLoginAt,
    this.createdBy,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['display_name'] = Variable<String>(displayName);
    map['email'] = Variable<String>(email);
    map['password_hash'] = Variable<String>(passwordHash);
    map['role'] = Variable<String>(role);
    map['timezone'] = Variable<String>(timezone);
    map['status'] = Variable<String>(status);
    map['created_at'] = Variable<DateTime>(createdAt);
    if (!nullToAbsent || lastLoginAt != null) {
      map['last_login_at'] = Variable<DateTime>(lastLoginAt);
    }
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    return map;
  }

  UsersTableCompanion toCompanion(bool nullToAbsent) {
    return UsersTableCompanion(
      userId: Value(userId),
      displayName: Value(displayName),
      email: Value(email),
      passwordHash: Value(passwordHash),
      role: Value(role),
      timezone: Value(timezone),
      status: Value(status),
      createdAt: Value(createdAt),
      lastLoginAt: lastLoginAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastLoginAt),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
    );
  }

  factory UsersTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UsersTableData(
      userId: serializer.fromJson<String>(json['userId']),
      displayName: serializer.fromJson<String>(json['displayName']),
      email: serializer.fromJson<String>(json['email']),
      passwordHash: serializer.fromJson<String>(json['passwordHash']),
      role: serializer.fromJson<String>(json['role']),
      timezone: serializer.fromJson<String>(json['timezone']),
      status: serializer.fromJson<String>(json['status']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      lastLoginAt: serializer.fromJson<DateTime?>(json['lastLoginAt']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'displayName': serializer.toJson<String>(displayName),
      'email': serializer.toJson<String>(email),
      'passwordHash': serializer.toJson<String>(passwordHash),
      'role': serializer.toJson<String>(role),
      'timezone': serializer.toJson<String>(timezone),
      'status': serializer.toJson<String>(status),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'lastLoginAt': serializer.toJson<DateTime?>(lastLoginAt),
      'createdBy': serializer.toJson<String?>(createdBy),
    };
  }

  UsersTableData copyWith({
    String? userId,
    String? displayName,
    String? email,
    String? passwordHash,
    String? role,
    String? timezone,
    String? status,
    DateTime? createdAt,
    Value<DateTime?> lastLoginAt = const Value.absent(),
    Value<String?> createdBy = const Value.absent(),
  }) => UsersTableData(
    userId: userId ?? this.userId,
    displayName: displayName ?? this.displayName,
    email: email ?? this.email,
    passwordHash: passwordHash ?? this.passwordHash,
    role: role ?? this.role,
    timezone: timezone ?? this.timezone,
    status: status ?? this.status,
    createdAt: createdAt ?? this.createdAt,
    lastLoginAt: lastLoginAt.present ? lastLoginAt.value : this.lastLoginAt,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
  );
  UsersTableData copyWithCompanion(UsersTableCompanion data) {
    return UsersTableData(
      userId: data.userId.present ? data.userId.value : this.userId,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      email: data.email.present ? data.email.value : this.email,
      passwordHash: data.passwordHash.present
          ? data.passwordHash.value
          : this.passwordHash,
      role: data.role.present ? data.role.value : this.role,
      timezone: data.timezone.present ? data.timezone.value : this.timezone,
      status: data.status.present ? data.status.value : this.status,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      lastLoginAt: data.lastLoginAt.present
          ? data.lastLoginAt.value
          : this.lastLoginAt,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UsersTableData(')
          ..write('userId: $userId, ')
          ..write('displayName: $displayName, ')
          ..write('email: $email, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('role: $role, ')
          ..write('timezone: $timezone, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastLoginAt: $lastLoginAt, ')
          ..write('createdBy: $createdBy')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    displayName,
    email,
    passwordHash,
    role,
    timezone,
    status,
    createdAt,
    lastLoginAt,
    createdBy,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UsersTableData &&
          other.userId == this.userId &&
          other.displayName == this.displayName &&
          other.email == this.email &&
          other.passwordHash == this.passwordHash &&
          other.role == this.role &&
          other.timezone == this.timezone &&
          other.status == this.status &&
          other.createdAt == this.createdAt &&
          other.lastLoginAt == this.lastLoginAt &&
          other.createdBy == this.createdBy);
}

class UsersTableCompanion extends UpdateCompanion<UsersTableData> {
  final Value<String> userId;
  final Value<String> displayName;
  final Value<String> email;
  final Value<String> passwordHash;
  final Value<String> role;
  final Value<String> timezone;
  final Value<String> status;
  final Value<DateTime> createdAt;
  final Value<DateTime?> lastLoginAt;
  final Value<String?> createdBy;
  final Value<int> rowid;
  const UsersTableCompanion({
    this.userId = const Value.absent(),
    this.displayName = const Value.absent(),
    this.email = const Value.absent(),
    this.passwordHash = const Value.absent(),
    this.role = const Value.absent(),
    this.timezone = const Value.absent(),
    this.status = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.lastLoginAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersTableCompanion.insert({
    required String userId,
    required String displayName,
    required String email,
    required String passwordHash,
    this.role = const Value.absent(),
    this.timezone = const Value.absent(),
    this.status = const Value.absent(),
    required DateTime createdAt,
    this.lastLoginAt = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       displayName = Value(displayName),
       email = Value(email),
       passwordHash = Value(passwordHash),
       createdAt = Value(createdAt);
  static Insertable<UsersTableData> custom({
    Expression<String>? userId,
    Expression<String>? displayName,
    Expression<String>? email,
    Expression<String>? passwordHash,
    Expression<String>? role,
    Expression<String>? timezone,
    Expression<String>? status,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? lastLoginAt,
    Expression<String>? createdBy,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (displayName != null) 'display_name': displayName,
      if (email != null) 'email': email,
      if (passwordHash != null) 'password_hash': passwordHash,
      if (role != null) 'role': role,
      if (timezone != null) 'timezone': timezone,
      if (status != null) 'status': status,
      if (createdAt != null) 'created_at': createdAt,
      if (lastLoginAt != null) 'last_login_at': lastLoginAt,
      if (createdBy != null) 'created_by': createdBy,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersTableCompanion copyWith({
    Value<String>? userId,
    Value<String>? displayName,
    Value<String>? email,
    Value<String>? passwordHash,
    Value<String>? role,
    Value<String>? timezone,
    Value<String>? status,
    Value<DateTime>? createdAt,
    Value<DateTime?>? lastLoginAt,
    Value<String?>? createdBy,
    Value<int>? rowid,
  }) {
    return UsersTableCompanion(
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      passwordHash: passwordHash ?? this.passwordHash,
      role: role ?? this.role,
      timezone: timezone ?? this.timezone,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      createdBy: createdBy ?? this.createdBy,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (email.present) {
      map['email'] = Variable<String>(email.value);
    }
    if (passwordHash.present) {
      map['password_hash'] = Variable<String>(passwordHash.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (timezone.present) {
      map['timezone'] = Variable<String>(timezone.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (lastLoginAt.present) {
      map['last_login_at'] = Variable<DateTime>(lastLoginAt.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersTableCompanion(')
          ..write('userId: $userId, ')
          ..write('displayName: $displayName, ')
          ..write('email: $email, ')
          ..write('passwordHash: $passwordHash, ')
          ..write('role: $role, ')
          ..write('timezone: $timezone, ')
          ..write('status: $status, ')
          ..write('createdAt: $createdAt, ')
          ..write('lastLoginAt: $lastLoginAt, ')
          ..write('createdBy: $createdBy, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LearnerProfilesTableTable extends LearnerProfilesTable
    with TableInfo<$LearnerProfilesTableTable, LearnerProfilesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LearnerProfilesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _currentLevelMeta = const VerificationMeta(
    'currentLevel',
  );
  @override
  late final GeneratedColumn<int> currentLevel = GeneratedColumn<int>(
    'current_level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _creditBalanceMeta = const VerificationMeta(
    'creditBalance',
  );
  @override
  late final GeneratedColumn<int> creditBalance = GeneratedColumn<int>(
    'credit_balance',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  static const VerificationMeta _uniqueCorrectMeta = const VerificationMeta(
    'uniqueCorrect',
  );
  @override
  late final GeneratedColumn<int> uniqueCorrect = GeneratedColumn<int>(
    'unique_correct',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _streakCountMeta = const VerificationMeta(
    'streakCount',
  );
  @override
  late final GeneratedColumn<int> streakCount = GeneratedColumn<int>(
    'streak_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isNameLockedMeta = const VerificationMeta(
    'isNameLocked',
  );
  @override
  late final GeneratedColumn<bool> isNameLocked = GeneratedColumn<bool>(
    'is_name_locked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_name_locked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _reminderHourMeta = const VerificationMeta(
    'reminderHour',
  );
  @override
  late final GeneratedColumn<int> reminderHour = GeneratedColumn<int>(
    'reminder_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(20),
  );
  static const VerificationMeta _reminderMinuteMeta = const VerificationMeta(
    'reminderMinute',
  );
  @override
  late final GeneratedColumn<int> reminderMinute = GeneratedColumn<int>(
    'reminder_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _soundEnabledMeta = const VerificationMeta(
    'soundEnabled',
  );
  @override
  late final GeneratedColumn<bool> soundEnabled = GeneratedColumn<bool>(
    'sound_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sound_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hapticsEnabledMeta = const VerificationMeta(
    'hapticsEnabled',
  );
  @override
  late final GeneratedColumn<bool> hapticsEnabled = GeneratedColumn<bool>(
    'haptics_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("haptics_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isDarkModeMeta = const VerificationMeta(
    'isDarkMode',
  );
  @override
  late final GeneratedColumn<bool> isDarkMode = GeneratedColumn<bool>(
    'is_dark_mode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dark_mode" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _localeMeta = const VerificationMeta('locale');
  @override
  late final GeneratedColumn<String> locale = GeneratedColumn<String>(
    'locale',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('bn'),
  );
  static const VerificationMeta _avatarPathMeta = const VerificationMeta(
    'avatarPath',
  );
  @override
  late final GeneratedColumn<String> avatarPath = GeneratedColumn<String>(
    'avatar_path',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    currentLevel,
    creditBalance,
    uniqueCorrect,
    streakCount,
    isNameLocked,
    reminderHour,
    reminderMinute,
    soundEnabled,
    hapticsEnabled,
    isDarkMode,
    locale,
    avatarPath,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'learner_profiles_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<LearnerProfilesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('current_level')) {
      context.handle(
        _currentLevelMeta,
        currentLevel.isAcceptableOrUnknown(
          data['current_level']!,
          _currentLevelMeta,
        ),
      );
    }
    if (data.containsKey('credit_balance')) {
      context.handle(
        _creditBalanceMeta,
        creditBalance.isAcceptableOrUnknown(
          data['credit_balance']!,
          _creditBalanceMeta,
        ),
      );
    }
    if (data.containsKey('unique_correct')) {
      context.handle(
        _uniqueCorrectMeta,
        uniqueCorrect.isAcceptableOrUnknown(
          data['unique_correct']!,
          _uniqueCorrectMeta,
        ),
      );
    }
    if (data.containsKey('streak_count')) {
      context.handle(
        _streakCountMeta,
        streakCount.isAcceptableOrUnknown(
          data['streak_count']!,
          _streakCountMeta,
        ),
      );
    }
    if (data.containsKey('is_name_locked')) {
      context.handle(
        _isNameLockedMeta,
        isNameLocked.isAcceptableOrUnknown(
          data['is_name_locked']!,
          _isNameLockedMeta,
        ),
      );
    }
    if (data.containsKey('reminder_hour')) {
      context.handle(
        _reminderHourMeta,
        reminderHour.isAcceptableOrUnknown(
          data['reminder_hour']!,
          _reminderHourMeta,
        ),
      );
    }
    if (data.containsKey('reminder_minute')) {
      context.handle(
        _reminderMinuteMeta,
        reminderMinute.isAcceptableOrUnknown(
          data['reminder_minute']!,
          _reminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('sound_enabled')) {
      context.handle(
        _soundEnabledMeta,
        soundEnabled.isAcceptableOrUnknown(
          data['sound_enabled']!,
          _soundEnabledMeta,
        ),
      );
    }
    if (data.containsKey('haptics_enabled')) {
      context.handle(
        _hapticsEnabledMeta,
        hapticsEnabled.isAcceptableOrUnknown(
          data['haptics_enabled']!,
          _hapticsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('is_dark_mode')) {
      context.handle(
        _isDarkModeMeta,
        isDarkMode.isAcceptableOrUnknown(
          data['is_dark_mode']!,
          _isDarkModeMeta,
        ),
      );
    }
    if (data.containsKey('locale')) {
      context.handle(
        _localeMeta,
        locale.isAcceptableOrUnknown(data['locale']!, _localeMeta),
      );
    }
    if (data.containsKey('avatar_path')) {
      context.handle(
        _avatarPathMeta,
        avatarPath.isAcceptableOrUnknown(data['avatar_path']!, _avatarPathMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId};
  @override
  LearnerProfilesTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LearnerProfilesTableData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      currentLevel: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_level'],
      )!,
      creditBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_balance'],
      )!,
      uniqueCorrect: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unique_correct'],
      )!,
      streakCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}streak_count'],
      )!,
      isNameLocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_name_locked'],
      )!,
      reminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_hour'],
      )!,
      reminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minute'],
      )!,
      soundEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sound_enabled'],
      )!,
      hapticsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}haptics_enabled'],
      )!,
      isDarkMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dark_mode'],
      )!,
      locale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale'],
      )!,
      avatarPath: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}avatar_path'],
      ),
    );
  }

  @override
  $LearnerProfilesTableTable createAlias(String alias) {
    return $LearnerProfilesTableTable(attachedDatabase, alias);
  }
}

class LearnerProfilesTableData extends DataClass
    implements Insertable<LearnerProfilesTableData> {
  final String userId;
  final int currentLevel;
  final int creditBalance;
  final int uniqueCorrect;
  final int streakCount;
  final bool isNameLocked;
  final int reminderHour;
  final int reminderMinute;
  final bool soundEnabled;
  final bool hapticsEnabled;
  final bool isDarkMode;
  final String locale;
  final String? avatarPath;
  const LearnerProfilesTableData({
    required this.userId,
    required this.currentLevel,
    required this.creditBalance,
    required this.uniqueCorrect,
    required this.streakCount,
    required this.isNameLocked,
    required this.reminderHour,
    required this.reminderMinute,
    required this.soundEnabled,
    required this.hapticsEnabled,
    required this.isDarkMode,
    required this.locale,
    this.avatarPath,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['current_level'] = Variable<int>(currentLevel);
    map['credit_balance'] = Variable<int>(creditBalance);
    map['unique_correct'] = Variable<int>(uniqueCorrect);
    map['streak_count'] = Variable<int>(streakCount);
    map['is_name_locked'] = Variable<bool>(isNameLocked);
    map['reminder_hour'] = Variable<int>(reminderHour);
    map['reminder_minute'] = Variable<int>(reminderMinute);
    map['sound_enabled'] = Variable<bool>(soundEnabled);
    map['haptics_enabled'] = Variable<bool>(hapticsEnabled);
    map['is_dark_mode'] = Variable<bool>(isDarkMode);
    map['locale'] = Variable<String>(locale);
    if (!nullToAbsent || avatarPath != null) {
      map['avatar_path'] = Variable<String>(avatarPath);
    }
    return map;
  }

  LearnerProfilesTableCompanion toCompanion(bool nullToAbsent) {
    return LearnerProfilesTableCompanion(
      userId: Value(userId),
      currentLevel: Value(currentLevel),
      creditBalance: Value(creditBalance),
      uniqueCorrect: Value(uniqueCorrect),
      streakCount: Value(streakCount),
      isNameLocked: Value(isNameLocked),
      reminderHour: Value(reminderHour),
      reminderMinute: Value(reminderMinute),
      soundEnabled: Value(soundEnabled),
      hapticsEnabled: Value(hapticsEnabled),
      isDarkMode: Value(isDarkMode),
      locale: Value(locale),
      avatarPath: avatarPath == null && nullToAbsent
          ? const Value.absent()
          : Value(avatarPath),
    );
  }

  factory LearnerProfilesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LearnerProfilesTableData(
      userId: serializer.fromJson<String>(json['userId']),
      currentLevel: serializer.fromJson<int>(json['currentLevel']),
      creditBalance: serializer.fromJson<int>(json['creditBalance']),
      uniqueCorrect: serializer.fromJson<int>(json['uniqueCorrect']),
      streakCount: serializer.fromJson<int>(json['streakCount']),
      isNameLocked: serializer.fromJson<bool>(json['isNameLocked']),
      reminderHour: serializer.fromJson<int>(json['reminderHour']),
      reminderMinute: serializer.fromJson<int>(json['reminderMinute']),
      soundEnabled: serializer.fromJson<bool>(json['soundEnabled']),
      hapticsEnabled: serializer.fromJson<bool>(json['hapticsEnabled']),
      isDarkMode: serializer.fromJson<bool>(json['isDarkMode']),
      locale: serializer.fromJson<String>(json['locale']),
      avatarPath: serializer.fromJson<String?>(json['avatarPath']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'currentLevel': serializer.toJson<int>(currentLevel),
      'creditBalance': serializer.toJson<int>(creditBalance),
      'uniqueCorrect': serializer.toJson<int>(uniqueCorrect),
      'streakCount': serializer.toJson<int>(streakCount),
      'isNameLocked': serializer.toJson<bool>(isNameLocked),
      'reminderHour': serializer.toJson<int>(reminderHour),
      'reminderMinute': serializer.toJson<int>(reminderMinute),
      'soundEnabled': serializer.toJson<bool>(soundEnabled),
      'hapticsEnabled': serializer.toJson<bool>(hapticsEnabled),
      'isDarkMode': serializer.toJson<bool>(isDarkMode),
      'locale': serializer.toJson<String>(locale),
      'avatarPath': serializer.toJson<String?>(avatarPath),
    };
  }

  LearnerProfilesTableData copyWith({
    String? userId,
    int? currentLevel,
    int? creditBalance,
    int? uniqueCorrect,
    int? streakCount,
    bool? isNameLocked,
    int? reminderHour,
    int? reminderMinute,
    bool? soundEnabled,
    bool? hapticsEnabled,
    bool? isDarkMode,
    String? locale,
    Value<String?> avatarPath = const Value.absent(),
  }) => LearnerProfilesTableData(
    userId: userId ?? this.userId,
    currentLevel: currentLevel ?? this.currentLevel,
    creditBalance: creditBalance ?? this.creditBalance,
    uniqueCorrect: uniqueCorrect ?? this.uniqueCorrect,
    streakCount: streakCount ?? this.streakCount,
    isNameLocked: isNameLocked ?? this.isNameLocked,
    reminderHour: reminderHour ?? this.reminderHour,
    reminderMinute: reminderMinute ?? this.reminderMinute,
    soundEnabled: soundEnabled ?? this.soundEnabled,
    hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
    isDarkMode: isDarkMode ?? this.isDarkMode,
    locale: locale ?? this.locale,
    avatarPath: avatarPath.present ? avatarPath.value : this.avatarPath,
  );
  LearnerProfilesTableData copyWithCompanion(
    LearnerProfilesTableCompanion data,
  ) {
    return LearnerProfilesTableData(
      userId: data.userId.present ? data.userId.value : this.userId,
      currentLevel: data.currentLevel.present
          ? data.currentLevel.value
          : this.currentLevel,
      creditBalance: data.creditBalance.present
          ? data.creditBalance.value
          : this.creditBalance,
      uniqueCorrect: data.uniqueCorrect.present
          ? data.uniqueCorrect.value
          : this.uniqueCorrect,
      streakCount: data.streakCount.present
          ? data.streakCount.value
          : this.streakCount,
      isNameLocked: data.isNameLocked.present
          ? data.isNameLocked.value
          : this.isNameLocked,
      reminderHour: data.reminderHour.present
          ? data.reminderHour.value
          : this.reminderHour,
      reminderMinute: data.reminderMinute.present
          ? data.reminderMinute.value
          : this.reminderMinute,
      soundEnabled: data.soundEnabled.present
          ? data.soundEnabled.value
          : this.soundEnabled,
      hapticsEnabled: data.hapticsEnabled.present
          ? data.hapticsEnabled.value
          : this.hapticsEnabled,
      isDarkMode: data.isDarkMode.present
          ? data.isDarkMode.value
          : this.isDarkMode,
      locale: data.locale.present ? data.locale.value : this.locale,
      avatarPath: data.avatarPath.present
          ? data.avatarPath.value
          : this.avatarPath,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LearnerProfilesTableData(')
          ..write('userId: $userId, ')
          ..write('currentLevel: $currentLevel, ')
          ..write('creditBalance: $creditBalance, ')
          ..write('uniqueCorrect: $uniqueCorrect, ')
          ..write('streakCount: $streakCount, ')
          ..write('isNameLocked: $isNameLocked, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('soundEnabled: $soundEnabled, ')
          ..write('hapticsEnabled: $hapticsEnabled, ')
          ..write('isDarkMode: $isDarkMode, ')
          ..write('locale: $locale, ')
          ..write('avatarPath: $avatarPath')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    currentLevel,
    creditBalance,
    uniqueCorrect,
    streakCount,
    isNameLocked,
    reminderHour,
    reminderMinute,
    soundEnabled,
    hapticsEnabled,
    isDarkMode,
    locale,
    avatarPath,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LearnerProfilesTableData &&
          other.userId == this.userId &&
          other.currentLevel == this.currentLevel &&
          other.creditBalance == this.creditBalance &&
          other.uniqueCorrect == this.uniqueCorrect &&
          other.streakCount == this.streakCount &&
          other.isNameLocked == this.isNameLocked &&
          other.reminderHour == this.reminderHour &&
          other.reminderMinute == this.reminderMinute &&
          other.soundEnabled == this.soundEnabled &&
          other.hapticsEnabled == this.hapticsEnabled &&
          other.isDarkMode == this.isDarkMode &&
          other.locale == this.locale &&
          other.avatarPath == this.avatarPath);
}

class LearnerProfilesTableCompanion
    extends UpdateCompanion<LearnerProfilesTableData> {
  final Value<String> userId;
  final Value<int> currentLevel;
  final Value<int> creditBalance;
  final Value<int> uniqueCorrect;
  final Value<int> streakCount;
  final Value<bool> isNameLocked;
  final Value<int> reminderHour;
  final Value<int> reminderMinute;
  final Value<bool> soundEnabled;
  final Value<bool> hapticsEnabled;
  final Value<bool> isDarkMode;
  final Value<String> locale;
  final Value<String?> avatarPath;
  final Value<int> rowid;
  const LearnerProfilesTableCompanion({
    this.userId = const Value.absent(),
    this.currentLevel = const Value.absent(),
    this.creditBalance = const Value.absent(),
    this.uniqueCorrect = const Value.absent(),
    this.streakCount = const Value.absent(),
    this.isNameLocked = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.soundEnabled = const Value.absent(),
    this.hapticsEnabled = const Value.absent(),
    this.isDarkMode = const Value.absent(),
    this.locale = const Value.absent(),
    this.avatarPath = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LearnerProfilesTableCompanion.insert({
    required String userId,
    this.currentLevel = const Value.absent(),
    this.creditBalance = const Value.absent(),
    this.uniqueCorrect = const Value.absent(),
    this.streakCount = const Value.absent(),
    this.isNameLocked = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.soundEnabled = const Value.absent(),
    this.hapticsEnabled = const Value.absent(),
    this.isDarkMode = const Value.absent(),
    this.locale = const Value.absent(),
    this.avatarPath = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : userId = Value(userId);
  static Insertable<LearnerProfilesTableData> custom({
    Expression<String>? userId,
    Expression<int>? currentLevel,
    Expression<int>? creditBalance,
    Expression<int>? uniqueCorrect,
    Expression<int>? streakCount,
    Expression<bool>? isNameLocked,
    Expression<int>? reminderHour,
    Expression<int>? reminderMinute,
    Expression<bool>? soundEnabled,
    Expression<bool>? hapticsEnabled,
    Expression<bool>? isDarkMode,
    Expression<String>? locale,
    Expression<String>? avatarPath,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (currentLevel != null) 'current_level': currentLevel,
      if (creditBalance != null) 'credit_balance': creditBalance,
      if (uniqueCorrect != null) 'unique_correct': uniqueCorrect,
      if (streakCount != null) 'streak_count': streakCount,
      if (isNameLocked != null) 'is_name_locked': isNameLocked,
      if (reminderHour != null) 'reminder_hour': reminderHour,
      if (reminderMinute != null) 'reminder_minute': reminderMinute,
      if (soundEnabled != null) 'sound_enabled': soundEnabled,
      if (hapticsEnabled != null) 'haptics_enabled': hapticsEnabled,
      if (isDarkMode != null) 'is_dark_mode': isDarkMode,
      if (locale != null) 'locale': locale,
      if (avatarPath != null) 'avatar_path': avatarPath,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LearnerProfilesTableCompanion copyWith({
    Value<String>? userId,
    Value<int>? currentLevel,
    Value<int>? creditBalance,
    Value<int>? uniqueCorrect,
    Value<int>? streakCount,
    Value<bool>? isNameLocked,
    Value<int>? reminderHour,
    Value<int>? reminderMinute,
    Value<bool>? soundEnabled,
    Value<bool>? hapticsEnabled,
    Value<bool>? isDarkMode,
    Value<String>? locale,
    Value<String?>? avatarPath,
    Value<int>? rowid,
  }) {
    return LearnerProfilesTableCompanion(
      userId: userId ?? this.userId,
      currentLevel: currentLevel ?? this.currentLevel,
      creditBalance: creditBalance ?? this.creditBalance,
      uniqueCorrect: uniqueCorrect ?? this.uniqueCorrect,
      streakCount: streakCount ?? this.streakCount,
      isNameLocked: isNameLocked ?? this.isNameLocked,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      locale: locale ?? this.locale,
      avatarPath: avatarPath ?? this.avatarPath,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (currentLevel.present) {
      map['current_level'] = Variable<int>(currentLevel.value);
    }
    if (creditBalance.present) {
      map['credit_balance'] = Variable<int>(creditBalance.value);
    }
    if (uniqueCorrect.present) {
      map['unique_correct'] = Variable<int>(uniqueCorrect.value);
    }
    if (streakCount.present) {
      map['streak_count'] = Variable<int>(streakCount.value);
    }
    if (isNameLocked.present) {
      map['is_name_locked'] = Variable<bool>(isNameLocked.value);
    }
    if (reminderHour.present) {
      map['reminder_hour'] = Variable<int>(reminderHour.value);
    }
    if (reminderMinute.present) {
      map['reminder_minute'] = Variable<int>(reminderMinute.value);
    }
    if (soundEnabled.present) {
      map['sound_enabled'] = Variable<bool>(soundEnabled.value);
    }
    if (hapticsEnabled.present) {
      map['haptics_enabled'] = Variable<bool>(hapticsEnabled.value);
    }
    if (isDarkMode.present) {
      map['is_dark_mode'] = Variable<bool>(isDarkMode.value);
    }
    if (locale.present) {
      map['locale'] = Variable<String>(locale.value);
    }
    if (avatarPath.present) {
      map['avatar_path'] = Variable<String>(avatarPath.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LearnerProfilesTableCompanion(')
          ..write('userId: $userId, ')
          ..write('currentLevel: $currentLevel, ')
          ..write('creditBalance: $creditBalance, ')
          ..write('uniqueCorrect: $uniqueCorrect, ')
          ..write('streakCount: $streakCount, ')
          ..write('isNameLocked: $isNameLocked, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('soundEnabled: $soundEnabled, ')
          ..write('hapticsEnabled: $hapticsEnabled, ')
          ..write('isDarkMode: $isDarkMode, ')
          ..write('locale: $locale, ')
          ..write('avatarPath: $avatarPath, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ActiveSessionsTableTable extends ActiveSessionsTable
    with TableInfo<$ActiveSessionsTableTable, ActiveSessionsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ActiveSessionsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, userId, createdAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'active_sessions_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<ActiveSessionsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ActiveSessionsTableData map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ActiveSessionsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $ActiveSessionsTableTable createAlias(String alias) {
    return $ActiveSessionsTableTable(attachedDatabase, alias);
  }
}

class ActiveSessionsTableData extends DataClass
    implements Insertable<ActiveSessionsTableData> {
  final int id;
  final String userId;
  final DateTime createdAt;
  const ActiveSessionsTableData({
    required this.id,
    required this.userId,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['user_id'] = Variable<String>(userId);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  ActiveSessionsTableCompanion toCompanion(bool nullToAbsent) {
    return ActiveSessionsTableCompanion(
      id: Value(id),
      userId: Value(userId),
      createdAt: Value(createdAt),
    );
  }

  factory ActiveSessionsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ActiveSessionsTableData(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'userId': serializer.toJson<String>(userId),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  ActiveSessionsTableData copyWith({
    int? id,
    String? userId,
    DateTime? createdAt,
  }) => ActiveSessionsTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    createdAt: createdAt ?? this.createdAt,
  );
  ActiveSessionsTableData copyWithCompanion(ActiveSessionsTableCompanion data) {
    return ActiveSessionsTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ActiveSessionsTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, userId, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ActiveSessionsTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.createdAt == this.createdAt);
}

class ActiveSessionsTableCompanion
    extends UpdateCompanion<ActiveSessionsTableData> {
  final Value<int> id;
  final Value<String> userId;
  final Value<DateTime> createdAt;
  const ActiveSessionsTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  ActiveSessionsTableCompanion.insert({
    this.id = const Value.absent(),
    required String userId,
    required DateTime createdAt,
  }) : userId = Value(userId),
       createdAt = Value(createdAt);
  static Insertable<ActiveSessionsTableData> custom({
    Expression<int>? id,
    Expression<String>? userId,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  ActiveSessionsTableCompanion copyWith({
    Value<int>? id,
    Value<String>? userId,
    Value<DateTime>? createdAt,
  }) {
    return ActiveSessionsTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ActiveSessionsTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $AuditLogsTableTable extends AuditLogsTable
    with TableInfo<$AuditLogsTableTable, AuditLogsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AuditLogsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _logIdMeta = const VerificationMeta('logId');
  @override
  late final GeneratedColumn<int> logId = GeneratedColumn<int>(
    'log_id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _actionTypeMeta = const VerificationMeta(
    'actionType',
  );
  @override
  late final GeneratedColumn<String> actionType = GeneratedColumn<String>(
    'action_type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetTableMeta = const VerificationMeta(
    'targetTable',
  );
  @override
  late final GeneratedColumn<String> targetTable = GeneratedColumn<String>(
    'target_table',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _targetIdMeta = const VerificationMeta(
    'targetId',
  );
  @override
  late final GeneratedColumn<String> targetId = GeneratedColumn<String>(
    'target_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _detailsMeta = const VerificationMeta(
    'details',
  );
  @override
  late final GeneratedColumn<String> details = GeneratedColumn<String>(
    'details',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _loggedAtMeta = const VerificationMeta(
    'loggedAt',
  );
  @override
  late final GeneratedColumn<DateTime> loggedAt = GeneratedColumn<DateTime>(
    'logged_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    logId,
    userId,
    actionType,
    targetTable,
    targetId,
    details,
    loggedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'audit_logs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AuditLogsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('log_id')) {
      context.handle(
        _logIdMeta,
        logId.isAcceptableOrUnknown(data['log_id']!, _logIdMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('action_type')) {
      context.handle(
        _actionTypeMeta,
        actionType.isAcceptableOrUnknown(data['action_type']!, _actionTypeMeta),
      );
    } else if (isInserting) {
      context.missing(_actionTypeMeta);
    }
    if (data.containsKey('target_table')) {
      context.handle(
        _targetTableMeta,
        targetTable.isAcceptableOrUnknown(
          data['target_table']!,
          _targetTableMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_targetTableMeta);
    }
    if (data.containsKey('target_id')) {
      context.handle(
        _targetIdMeta,
        targetId.isAcceptableOrUnknown(data['target_id']!, _targetIdMeta),
      );
    } else if (isInserting) {
      context.missing(_targetIdMeta);
    }
    if (data.containsKey('details')) {
      context.handle(
        _detailsMeta,
        details.isAcceptableOrUnknown(data['details']!, _detailsMeta),
      );
    }
    if (data.containsKey('logged_at')) {
      context.handle(
        _loggedAtMeta,
        loggedAt.isAcceptableOrUnknown(data['logged_at']!, _loggedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_loggedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {logId};
  @override
  AuditLogsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AuditLogsTableData(
      logId: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}log_id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      actionType: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}action_type'],
      )!,
      targetTable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_table'],
      )!,
      targetId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}target_id'],
      )!,
      details: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}details'],
      ),
      loggedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}logged_at'],
      )!,
    );
  }

  @override
  $AuditLogsTableTable createAlias(String alias) {
    return $AuditLogsTableTable(attachedDatabase, alias);
  }
}

class AuditLogsTableData extends DataClass
    implements Insertable<AuditLogsTableData> {
  final int logId;
  final String userId;
  final String actionType;
  final String targetTable;
  final String targetId;
  final String? details;
  final DateTime loggedAt;
  const AuditLogsTableData({
    required this.logId,
    required this.userId,
    required this.actionType,
    required this.targetTable,
    required this.targetId,
    this.details,
    required this.loggedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['log_id'] = Variable<int>(logId);
    map['user_id'] = Variable<String>(userId);
    map['action_type'] = Variable<String>(actionType);
    map['target_table'] = Variable<String>(targetTable);
    map['target_id'] = Variable<String>(targetId);
    if (!nullToAbsent || details != null) {
      map['details'] = Variable<String>(details);
    }
    map['logged_at'] = Variable<DateTime>(loggedAt);
    return map;
  }

  AuditLogsTableCompanion toCompanion(bool nullToAbsent) {
    return AuditLogsTableCompanion(
      logId: Value(logId),
      userId: Value(userId),
      actionType: Value(actionType),
      targetTable: Value(targetTable),
      targetId: Value(targetId),
      details: details == null && nullToAbsent
          ? const Value.absent()
          : Value(details),
      loggedAt: Value(loggedAt),
    );
  }

  factory AuditLogsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AuditLogsTableData(
      logId: serializer.fromJson<int>(json['logId']),
      userId: serializer.fromJson<String>(json['userId']),
      actionType: serializer.fromJson<String>(json['actionType']),
      targetTable: serializer.fromJson<String>(json['targetTable']),
      targetId: serializer.fromJson<String>(json['targetId']),
      details: serializer.fromJson<String?>(json['details']),
      loggedAt: serializer.fromJson<DateTime>(json['loggedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'logId': serializer.toJson<int>(logId),
      'userId': serializer.toJson<String>(userId),
      'actionType': serializer.toJson<String>(actionType),
      'targetTable': serializer.toJson<String>(targetTable),
      'targetId': serializer.toJson<String>(targetId),
      'details': serializer.toJson<String?>(details),
      'loggedAt': serializer.toJson<DateTime>(loggedAt),
    };
  }

  AuditLogsTableData copyWith({
    int? logId,
    String? userId,
    String? actionType,
    String? targetTable,
    String? targetId,
    Value<String?> details = const Value.absent(),
    DateTime? loggedAt,
  }) => AuditLogsTableData(
    logId: logId ?? this.logId,
    userId: userId ?? this.userId,
    actionType: actionType ?? this.actionType,
    targetTable: targetTable ?? this.targetTable,
    targetId: targetId ?? this.targetId,
    details: details.present ? details.value : this.details,
    loggedAt: loggedAt ?? this.loggedAt,
  );
  AuditLogsTableData copyWithCompanion(AuditLogsTableCompanion data) {
    return AuditLogsTableData(
      logId: data.logId.present ? data.logId.value : this.logId,
      userId: data.userId.present ? data.userId.value : this.userId,
      actionType: data.actionType.present
          ? data.actionType.value
          : this.actionType,
      targetTable: data.targetTable.present
          ? data.targetTable.value
          : this.targetTable,
      targetId: data.targetId.present ? data.targetId.value : this.targetId,
      details: data.details.present ? data.details.value : this.details,
      loggedAt: data.loggedAt.present ? data.loggedAt.value : this.loggedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsTableData(')
          ..write('logId: $logId, ')
          ..write('userId: $userId, ')
          ..write('actionType: $actionType, ')
          ..write('targetTable: $targetTable, ')
          ..write('targetId: $targetId, ')
          ..write('details: $details, ')
          ..write('loggedAt: $loggedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    logId,
    userId,
    actionType,
    targetTable,
    targetId,
    details,
    loggedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AuditLogsTableData &&
          other.logId == this.logId &&
          other.userId == this.userId &&
          other.actionType == this.actionType &&
          other.targetTable == this.targetTable &&
          other.targetId == this.targetId &&
          other.details == this.details &&
          other.loggedAt == this.loggedAt);
}

class AuditLogsTableCompanion extends UpdateCompanion<AuditLogsTableData> {
  final Value<int> logId;
  final Value<String> userId;
  final Value<String> actionType;
  final Value<String> targetTable;
  final Value<String> targetId;
  final Value<String?> details;
  final Value<DateTime> loggedAt;
  const AuditLogsTableCompanion({
    this.logId = const Value.absent(),
    this.userId = const Value.absent(),
    this.actionType = const Value.absent(),
    this.targetTable = const Value.absent(),
    this.targetId = const Value.absent(),
    this.details = const Value.absent(),
    this.loggedAt = const Value.absent(),
  });
  AuditLogsTableCompanion.insert({
    this.logId = const Value.absent(),
    required String userId,
    required String actionType,
    required String targetTable,
    required String targetId,
    this.details = const Value.absent(),
    required DateTime loggedAt,
  }) : userId = Value(userId),
       actionType = Value(actionType),
       targetTable = Value(targetTable),
       targetId = Value(targetId),
       loggedAt = Value(loggedAt);
  static Insertable<AuditLogsTableData> custom({
    Expression<int>? logId,
    Expression<String>? userId,
    Expression<String>? actionType,
    Expression<String>? targetTable,
    Expression<String>? targetId,
    Expression<String>? details,
    Expression<DateTime>? loggedAt,
  }) {
    return RawValuesInsertable({
      if (logId != null) 'log_id': logId,
      if (userId != null) 'user_id': userId,
      if (actionType != null) 'action_type': actionType,
      if (targetTable != null) 'target_table': targetTable,
      if (targetId != null) 'target_id': targetId,
      if (details != null) 'details': details,
      if (loggedAt != null) 'logged_at': loggedAt,
    });
  }

  AuditLogsTableCompanion copyWith({
    Value<int>? logId,
    Value<String>? userId,
    Value<String>? actionType,
    Value<String>? targetTable,
    Value<String>? targetId,
    Value<String?>? details,
    Value<DateTime>? loggedAt,
  }) {
    return AuditLogsTableCompanion(
      logId: logId ?? this.logId,
      userId: userId ?? this.userId,
      actionType: actionType ?? this.actionType,
      targetTable: targetTable ?? this.targetTable,
      targetId: targetId ?? this.targetId,
      details: details ?? this.details,
      loggedAt: loggedAt ?? this.loggedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (logId.present) {
      map['log_id'] = Variable<int>(logId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (actionType.present) {
      map['action_type'] = Variable<String>(actionType.value);
    }
    if (targetTable.present) {
      map['target_table'] = Variable<String>(targetTable.value);
    }
    if (targetId.present) {
      map['target_id'] = Variable<String>(targetId.value);
    }
    if (details.present) {
      map['details'] = Variable<String>(details.value);
    }
    if (loggedAt.present) {
      map['logged_at'] = Variable<DateTime>(loggedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AuditLogsTableCompanion(')
          ..write('logId: $logId, ')
          ..write('userId: $userId, ')
          ..write('actionType: $actionType, ')
          ..write('targetTable: $targetTable, ')
          ..write('targetId: $targetId, ')
          ..write('details: $details, ')
          ..write('loggedAt: $loggedAt')
          ..write(')'))
        .toString();
  }
}

class $AppConfigsTableTable extends AppConfigsTable
    with TableInfo<$AppConfigsTableTable, AppConfigsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $AppConfigsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'app_configs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<AppConfigsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  AppConfigsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AppConfigsTableData(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $AppConfigsTableTable createAlias(String alias) {
    return $AppConfigsTableTable(attachedDatabase, alias);
  }
}

class AppConfigsTableData extends DataClass
    implements Insertable<AppConfigsTableData> {
  final String key;
  final String value;
  final DateTime updatedAt;
  const AppConfigsTableData({
    required this.key,
    required this.value,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  AppConfigsTableCompanion toCompanion(bool nullToAbsent) {
    return AppConfigsTableCompanion(
      key: Value(key),
      value: Value(value),
      updatedAt: Value(updatedAt),
    );
  }

  factory AppConfigsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AppConfigsTableData(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  AppConfigsTableData copyWith({
    String? key,
    String? value,
    DateTime? updatedAt,
  }) => AppConfigsTableData(
    key: key ?? this.key,
    value: value ?? this.value,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  AppConfigsTableData copyWithCompanion(AppConfigsTableCompanion data) {
    return AppConfigsTableData(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AppConfigsTableData(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AppConfigsTableData &&
          other.key == this.key &&
          other.value == this.value &&
          other.updatedAt == this.updatedAt);
}

class AppConfigsTableCompanion extends UpdateCompanion<AppConfigsTableData> {
  final Value<String> key;
  final Value<String> value;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const AppConfigsTableCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AppConfigsTableCompanion.insert({
    required String key,
    required String value,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value),
       updatedAt = Value(updatedAt);
  static Insertable<AppConfigsTableData> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AppConfigsTableCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return AppConfigsTableCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AppConfigsTableCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LevelConfigsTableTable extends LevelConfigsTable
    with TableInfo<$LevelConfigsTableTable, LevelConfigsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LevelConfigsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _passPercentMeta = const VerificationMeta(
    'passPercent',
  );
  @override
  late final GeneratedColumn<int> passPercent = GeneratedColumn<int>(
    'pass_percent',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(70),
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [level, title, passPercent, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'level_configs_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<LevelConfigsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('pass_percent')) {
      context.handle(
        _passPercentMeta,
        passPercent.isAcceptableOrUnknown(
          data['pass_percent']!,
          _passPercentMeta,
        ),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {level};
  @override
  LevelConfigsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LevelConfigsTableData(
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      passPercent: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pass_percent'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LevelConfigsTableTable createAlias(String alias) {
    return $LevelConfigsTableTable(attachedDatabase, alias);
  }
}

class LevelConfigsTableData extends DataClass
    implements Insertable<LevelConfigsTableData> {
  final int level;
  final String title;
  final int passPercent;
  final DateTime updatedAt;
  const LevelConfigsTableData({
    required this.level,
    required this.title,
    required this.passPercent,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['level'] = Variable<int>(level);
    map['title'] = Variable<String>(title);
    map['pass_percent'] = Variable<int>(passPercent);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  LevelConfigsTableCompanion toCompanion(bool nullToAbsent) {
    return LevelConfigsTableCompanion(
      level: Value(level),
      title: Value(title),
      passPercent: Value(passPercent),
      updatedAt: Value(updatedAt),
    );
  }

  factory LevelConfigsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LevelConfigsTableData(
      level: serializer.fromJson<int>(json['level']),
      title: serializer.fromJson<String>(json['title']),
      passPercent: serializer.fromJson<int>(json['passPercent']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'level': serializer.toJson<int>(level),
      'title': serializer.toJson<String>(title),
      'passPercent': serializer.toJson<int>(passPercent),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LevelConfigsTableData copyWith({
    int? level,
    String? title,
    int? passPercent,
    DateTime? updatedAt,
  }) => LevelConfigsTableData(
    level: level ?? this.level,
    title: title ?? this.title,
    passPercent: passPercent ?? this.passPercent,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LevelConfigsTableData copyWithCompanion(LevelConfigsTableCompanion data) {
    return LevelConfigsTableData(
      level: data.level.present ? data.level.value : this.level,
      title: data.title.present ? data.title.value : this.title,
      passPercent: data.passPercent.present
          ? data.passPercent.value
          : this.passPercent,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LevelConfigsTableData(')
          ..write('level: $level, ')
          ..write('title: $title, ')
          ..write('passPercent: $passPercent, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(level, title, passPercent, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LevelConfigsTableData &&
          other.level == this.level &&
          other.title == this.title &&
          other.passPercent == this.passPercent &&
          other.updatedAt == this.updatedAt);
}

class LevelConfigsTableCompanion
    extends UpdateCompanion<LevelConfigsTableData> {
  final Value<int> level;
  final Value<String> title;
  final Value<int> passPercent;
  final Value<DateTime> updatedAt;
  const LevelConfigsTableCompanion({
    this.level = const Value.absent(),
    this.title = const Value.absent(),
    this.passPercent = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  LevelConfigsTableCompanion.insert({
    this.level = const Value.absent(),
    required String title,
    this.passPercent = const Value.absent(),
    required DateTime updatedAt,
  }) : title = Value(title),
       updatedAt = Value(updatedAt);
  static Insertable<LevelConfigsTableData> custom({
    Expression<int>? level,
    Expression<String>? title,
    Expression<int>? passPercent,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (level != null) 'level': level,
      if (title != null) 'title': title,
      if (passPercent != null) 'pass_percent': passPercent,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  LevelConfigsTableCompanion copyWith({
    Value<int>? level,
    Value<String>? title,
    Value<int>? passPercent,
    Value<DateTime>? updatedAt,
  }) {
    return LevelConfigsTableCompanion(
      level: level ?? this.level,
      title: title ?? this.title,
      passPercent: passPercent ?? this.passPercent,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (passPercent.present) {
      map['pass_percent'] = Variable<int>(passPercent.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LevelConfigsTableCompanion(')
          ..write('level: $level, ')
          ..write('title: $title, ')
          ..write('passPercent: $passPercent, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $WordsTableTable extends WordsTable
    with TableInfo<$WordsTableTable, WordsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _banglaMeta = const VerificationMeta('bangla');
  @override
  late final GeneratedColumn<String> bangla = GeneratedColumn<String>(
    'bangla',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _acceptedJsonMeta = const VerificationMeta(
    'acceptedJson',
  );
  @override
  late final GeneratedColumn<String> acceptedJson = GeneratedColumn<String>(
    'accepted_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _levelMeta = const VerificationMeta('level');
  @override
  late final GeneratedColumn<int> level = GeneratedColumn<int>(
    'level',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _difficultyMeta = const VerificationMeta(
    'difficulty',
  );
  @override
  late final GeneratedColumn<String> difficulty = GeneratedColumn<String>(
    'difficulty',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exampleMeta = const VerificationMeta(
    'example',
  );
  @override
  late final GeneratedColumn<String> example = GeneratedColumn<String>(
    'example',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _createdByMeta = const VerificationMeta(
    'createdBy',
  );
  @override
  late final GeneratedColumn<String> createdBy = GeneratedColumn<String>(
    'created_by',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    bangla,
    acceptedJson,
    level,
    difficulty,
    example,
    createdBy,
    updatedAt,
    isActive,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'words_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<WordsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('bangla')) {
      context.handle(
        _banglaMeta,
        bangla.isAcceptableOrUnknown(data['bangla']!, _banglaMeta),
      );
    } else if (isInserting) {
      context.missing(_banglaMeta);
    }
    if (data.containsKey('accepted_json')) {
      context.handle(
        _acceptedJsonMeta,
        acceptedJson.isAcceptableOrUnknown(
          data['accepted_json']!,
          _acceptedJsonMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acceptedJsonMeta);
    }
    if (data.containsKey('level')) {
      context.handle(
        _levelMeta,
        level.isAcceptableOrUnknown(data['level']!, _levelMeta),
      );
    } else if (isInserting) {
      context.missing(_levelMeta);
    }
    if (data.containsKey('difficulty')) {
      context.handle(
        _difficultyMeta,
        difficulty.isAcceptableOrUnknown(data['difficulty']!, _difficultyMeta),
      );
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    if (data.containsKey('example')) {
      context.handle(
        _exampleMeta,
        example.isAcceptableOrUnknown(data['example']!, _exampleMeta),
      );
    }
    if (data.containsKey('created_by')) {
      context.handle(
        _createdByMeta,
        createdBy.isAcceptableOrUnknown(data['created_by']!, _createdByMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WordsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      bangla: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}bangla'],
      )!,
      acceptedJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accepted_json'],
      )!,
      level: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}level'],
      )!,
      difficulty: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}difficulty'],
      )!,
      example: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}example'],
      )!,
      createdBy: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
    );
  }

  @override
  $WordsTableTable createAlias(String alias) {
    return $WordsTableTable(attachedDatabase, alias);
  }
}

class WordsTableData extends DataClass implements Insertable<WordsTableData> {
  final String id;
  final String bangla;
  final String acceptedJson;
  final int level;
  final String difficulty;
  final String example;
  final String? createdBy;
  final DateTime? updatedAt;
  final bool isActive;
  const WordsTableData({
    required this.id,
    required this.bangla,
    required this.acceptedJson,
    required this.level,
    required this.difficulty,
    required this.example,
    this.createdBy,
    this.updatedAt,
    required this.isActive,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['bangla'] = Variable<String>(bangla);
    map['accepted_json'] = Variable<String>(acceptedJson);
    map['level'] = Variable<int>(level);
    map['difficulty'] = Variable<String>(difficulty);
    map['example'] = Variable<String>(example);
    if (!nullToAbsent || createdBy != null) {
      map['created_by'] = Variable<String>(createdBy);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    map['is_active'] = Variable<bool>(isActive);
    return map;
  }

  WordsTableCompanion toCompanion(bool nullToAbsent) {
    return WordsTableCompanion(
      id: Value(id),
      bangla: Value(bangla),
      acceptedJson: Value(acceptedJson),
      level: Value(level),
      difficulty: Value(difficulty),
      example: Value(example),
      createdBy: createdBy == null && nullToAbsent
          ? const Value.absent()
          : Value(createdBy),
      updatedAt: updatedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(updatedAt),
      isActive: Value(isActive),
    );
  }

  factory WordsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordsTableData(
      id: serializer.fromJson<String>(json['id']),
      bangla: serializer.fromJson<String>(json['bangla']),
      acceptedJson: serializer.fromJson<String>(json['acceptedJson']),
      level: serializer.fromJson<int>(json['level']),
      difficulty: serializer.fromJson<String>(json['difficulty']),
      example: serializer.fromJson<String>(json['example']),
      createdBy: serializer.fromJson<String?>(json['createdBy']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      isActive: serializer.fromJson<bool>(json['isActive']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'bangla': serializer.toJson<String>(bangla),
      'acceptedJson': serializer.toJson<String>(acceptedJson),
      'level': serializer.toJson<int>(level),
      'difficulty': serializer.toJson<String>(difficulty),
      'example': serializer.toJson<String>(example),
      'createdBy': serializer.toJson<String?>(createdBy),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'isActive': serializer.toJson<bool>(isActive),
    };
  }

  WordsTableData copyWith({
    String? id,
    String? bangla,
    String? acceptedJson,
    int? level,
    String? difficulty,
    String? example,
    Value<String?> createdBy = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    bool? isActive,
  }) => WordsTableData(
    id: id ?? this.id,
    bangla: bangla ?? this.bangla,
    acceptedJson: acceptedJson ?? this.acceptedJson,
    level: level ?? this.level,
    difficulty: difficulty ?? this.difficulty,
    example: example ?? this.example,
    createdBy: createdBy.present ? createdBy.value : this.createdBy,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    isActive: isActive ?? this.isActive,
  );
  WordsTableData copyWithCompanion(WordsTableCompanion data) {
    return WordsTableData(
      id: data.id.present ? data.id.value : this.id,
      bangla: data.bangla.present ? data.bangla.value : this.bangla,
      acceptedJson: data.acceptedJson.present
          ? data.acceptedJson.value
          : this.acceptedJson,
      level: data.level.present ? data.level.value : this.level,
      difficulty: data.difficulty.present
          ? data.difficulty.value
          : this.difficulty,
      example: data.example.present ? data.example.value : this.example,
      createdBy: data.createdBy.present ? data.createdBy.value : this.createdBy,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordsTableData(')
          ..write('id: $id, ')
          ..write('bangla: $bangla, ')
          ..write('acceptedJson: $acceptedJson, ')
          ..write('level: $level, ')
          ..write('difficulty: $difficulty, ')
          ..write('example: $example, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isActive: $isActive')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    bangla,
    acceptedJson,
    level,
    difficulty,
    example,
    createdBy,
    updatedAt,
    isActive,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordsTableData &&
          other.id == this.id &&
          other.bangla == this.bangla &&
          other.acceptedJson == this.acceptedJson &&
          other.level == this.level &&
          other.difficulty == this.difficulty &&
          other.example == this.example &&
          other.createdBy == this.createdBy &&
          other.updatedAt == this.updatedAt &&
          other.isActive == this.isActive);
}

class WordsTableCompanion extends UpdateCompanion<WordsTableData> {
  final Value<String> id;
  final Value<String> bangla;
  final Value<String> acceptedJson;
  final Value<int> level;
  final Value<String> difficulty;
  final Value<String> example;
  final Value<String?> createdBy;
  final Value<DateTime?> updatedAt;
  final Value<bool> isActive;
  final Value<int> rowid;
  const WordsTableCompanion({
    this.id = const Value.absent(),
    this.bangla = const Value.absent(),
    this.acceptedJson = const Value.absent(),
    this.level = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.example = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordsTableCompanion.insert({
    required String id,
    required String bangla,
    required String acceptedJson,
    required int level,
    required String difficulty,
    this.example = const Value.absent(),
    this.createdBy = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.isActive = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       bangla = Value(bangla),
       acceptedJson = Value(acceptedJson),
       level = Value(level),
       difficulty = Value(difficulty);
  static Insertable<WordsTableData> custom({
    Expression<String>? id,
    Expression<String>? bangla,
    Expression<String>? acceptedJson,
    Expression<int>? level,
    Expression<String>? difficulty,
    Expression<String>? example,
    Expression<String>? createdBy,
    Expression<DateTime>? updatedAt,
    Expression<bool>? isActive,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (bangla != null) 'bangla': bangla,
      if (acceptedJson != null) 'accepted_json': acceptedJson,
      if (level != null) 'level': level,
      if (difficulty != null) 'difficulty': difficulty,
      if (example != null) 'example': example,
      if (createdBy != null) 'created_by': createdBy,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (isActive != null) 'is_active': isActive,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordsTableCompanion copyWith({
    Value<String>? id,
    Value<String>? bangla,
    Value<String>? acceptedJson,
    Value<int>? level,
    Value<String>? difficulty,
    Value<String>? example,
    Value<String?>? createdBy,
    Value<DateTime?>? updatedAt,
    Value<bool>? isActive,
    Value<int>? rowid,
  }) {
    return WordsTableCompanion(
      id: id ?? this.id,
      bangla: bangla ?? this.bangla,
      acceptedJson: acceptedJson ?? this.acceptedJson,
      level: level ?? this.level,
      difficulty: difficulty ?? this.difficulty,
      example: example ?? this.example,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (bangla.present) {
      map['bangla'] = Variable<String>(bangla.value);
    }
    if (acceptedJson.present) {
      map['accepted_json'] = Variable<String>(acceptedJson.value);
    }
    if (level.present) {
      map['level'] = Variable<int>(level.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<String>(difficulty.value);
    }
    if (example.present) {
      map['example'] = Variable<String>(example.value);
    }
    if (createdBy.present) {
      map['created_by'] = Variable<String>(createdBy.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordsTableCompanion(')
          ..write('id: $id, ')
          ..write('bangla: $bangla, ')
          ..write('acceptedJson: $acceptedJson, ')
          ..write('level: $level, ')
          ..write('difficulty: $difficulty, ')
          ..write('example: $example, ')
          ..write('createdBy: $createdBy, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('isActive: $isActive, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WordProgressTableTable extends WordProgressTable
    with TableInfo<$WordProgressTableTable, WordProgressTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WordProgressTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local-learner-001'),
  );
  static const VerificationMeta _wordIdMeta = const VerificationMeta('wordId');
  @override
  late final GeneratedColumn<String> wordId = GeneratedColumn<String>(
    'word_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('new'),
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _missCountMeta = const VerificationMeta(
    'missCount',
  );
  @override
  late final GeneratedColumn<int> missCount = GeneratedColumn<int>(
    'miss_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastAttemptAtMeta = const VerificationMeta(
    'lastAttemptAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastAttemptAt =
      GeneratedColumn<DateTime>(
        'last_attempt_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _nextReviewAtMeta = const VerificationMeta(
    'nextReviewAt',
  );
  @override
  late final GeneratedColumn<DateTime> nextReviewAt = GeneratedColumn<DateTime>(
    'next_review_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isPaidMeta = const VerificationMeta('isPaid');
  @override
  late final GeneratedColumn<bool> isPaid = GeneratedColumn<bool>(
    'is_paid',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_paid" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    wordId,
    status,
    attempts,
    missCount,
    lastAttemptAt,
    nextReviewAt,
    isPaid,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'word_progress_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<WordProgressTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('word_id')) {
      context.handle(
        _wordIdMeta,
        wordId.isAcceptableOrUnknown(data['word_id']!, _wordIdMeta),
      );
    } else if (isInserting) {
      context.missing(_wordIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('miss_count')) {
      context.handle(
        _missCountMeta,
        missCount.isAcceptableOrUnknown(data['miss_count']!, _missCountMeta),
      );
    }
    if (data.containsKey('last_attempt_at')) {
      context.handle(
        _lastAttemptAtMeta,
        lastAttemptAt.isAcceptableOrUnknown(
          data['last_attempt_at']!,
          _lastAttemptAtMeta,
        ),
      );
    }
    if (data.containsKey('next_review_at')) {
      context.handle(
        _nextReviewAtMeta,
        nextReviewAt.isAcceptableOrUnknown(
          data['next_review_at']!,
          _nextReviewAtMeta,
        ),
      );
    }
    if (data.containsKey('is_paid')) {
      context.handle(
        _isPaidMeta,
        isPaid.isAcceptableOrUnknown(data['is_paid']!, _isPaidMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, wordId};
  @override
  WordProgressTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WordProgressTableData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      wordId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}word_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      missCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}miss_count'],
      )!,
      lastAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_attempt_at'],
      ),
      nextReviewAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}next_review_at'],
      ),
      isPaid: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_paid'],
      )!,
    );
  }

  @override
  $WordProgressTableTable createAlias(String alias) {
    return $WordProgressTableTable(attachedDatabase, alias);
  }
}

class WordProgressTableData extends DataClass
    implements Insertable<WordProgressTableData> {
  final String userId;
  final String wordId;
  final String status;
  final int attempts;
  final int missCount;
  final DateTime? lastAttemptAt;
  final DateTime? nextReviewAt;
  final bool isPaid;
  const WordProgressTableData({
    required this.userId,
    required this.wordId,
    required this.status,
    required this.attempts,
    required this.missCount,
    this.lastAttemptAt,
    this.nextReviewAt,
    required this.isPaid,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['word_id'] = Variable<String>(wordId);
    map['status'] = Variable<String>(status);
    map['attempts'] = Variable<int>(attempts);
    map['miss_count'] = Variable<int>(missCount);
    if (!nullToAbsent || lastAttemptAt != null) {
      map['last_attempt_at'] = Variable<DateTime>(lastAttemptAt);
    }
    if (!nullToAbsent || nextReviewAt != null) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt);
    }
    map['is_paid'] = Variable<bool>(isPaid);
    return map;
  }

  WordProgressTableCompanion toCompanion(bool nullToAbsent) {
    return WordProgressTableCompanion(
      userId: Value(userId),
      wordId: Value(wordId),
      status: Value(status),
      attempts: Value(attempts),
      missCount: Value(missCount),
      lastAttemptAt: lastAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(lastAttemptAt),
      nextReviewAt: nextReviewAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextReviewAt),
      isPaid: Value(isPaid),
    );
  }

  factory WordProgressTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WordProgressTableData(
      userId: serializer.fromJson<String>(json['userId']),
      wordId: serializer.fromJson<String>(json['wordId']),
      status: serializer.fromJson<String>(json['status']),
      attempts: serializer.fromJson<int>(json['attempts']),
      missCount: serializer.fromJson<int>(json['missCount']),
      lastAttemptAt: serializer.fromJson<DateTime?>(json['lastAttemptAt']),
      nextReviewAt: serializer.fromJson<DateTime?>(json['nextReviewAt']),
      isPaid: serializer.fromJson<bool>(json['isPaid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'wordId': serializer.toJson<String>(wordId),
      'status': serializer.toJson<String>(status),
      'attempts': serializer.toJson<int>(attempts),
      'missCount': serializer.toJson<int>(missCount),
      'lastAttemptAt': serializer.toJson<DateTime?>(lastAttemptAt),
      'nextReviewAt': serializer.toJson<DateTime?>(nextReviewAt),
      'isPaid': serializer.toJson<bool>(isPaid),
    };
  }

  WordProgressTableData copyWith({
    String? userId,
    String? wordId,
    String? status,
    int? attempts,
    int? missCount,
    Value<DateTime?> lastAttemptAt = const Value.absent(),
    Value<DateTime?> nextReviewAt = const Value.absent(),
    bool? isPaid,
  }) => WordProgressTableData(
    userId: userId ?? this.userId,
    wordId: wordId ?? this.wordId,
    status: status ?? this.status,
    attempts: attempts ?? this.attempts,
    missCount: missCount ?? this.missCount,
    lastAttemptAt: lastAttemptAt.present
        ? lastAttemptAt.value
        : this.lastAttemptAt,
    nextReviewAt: nextReviewAt.present ? nextReviewAt.value : this.nextReviewAt,
    isPaid: isPaid ?? this.isPaid,
  );
  WordProgressTableData copyWithCompanion(WordProgressTableCompanion data) {
    return WordProgressTableData(
      userId: data.userId.present ? data.userId.value : this.userId,
      wordId: data.wordId.present ? data.wordId.value : this.wordId,
      status: data.status.present ? data.status.value : this.status,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      missCount: data.missCount.present ? data.missCount.value : this.missCount,
      lastAttemptAt: data.lastAttemptAt.present
          ? data.lastAttemptAt.value
          : this.lastAttemptAt,
      nextReviewAt: data.nextReviewAt.present
          ? data.nextReviewAt.value
          : this.nextReviewAt,
      isPaid: data.isPaid.present ? data.isPaid.value : this.isPaid,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WordProgressTableData(')
          ..write('userId: $userId, ')
          ..write('wordId: $wordId, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('missCount: $missCount, ')
          ..write('lastAttemptAt: $lastAttemptAt, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('isPaid: $isPaid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    wordId,
    status,
    attempts,
    missCount,
    lastAttemptAt,
    nextReviewAt,
    isPaid,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WordProgressTableData &&
          other.userId == this.userId &&
          other.wordId == this.wordId &&
          other.status == this.status &&
          other.attempts == this.attempts &&
          other.missCount == this.missCount &&
          other.lastAttemptAt == this.lastAttemptAt &&
          other.nextReviewAt == this.nextReviewAt &&
          other.isPaid == this.isPaid);
}

class WordProgressTableCompanion
    extends UpdateCompanion<WordProgressTableData> {
  final Value<String> userId;
  final Value<String> wordId;
  final Value<String> status;
  final Value<int> attempts;
  final Value<int> missCount;
  final Value<DateTime?> lastAttemptAt;
  final Value<DateTime?> nextReviewAt;
  final Value<bool> isPaid;
  final Value<int> rowid;
  const WordProgressTableCompanion({
    this.userId = const Value.absent(),
    this.wordId = const Value.absent(),
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.missCount = const Value.absent(),
    this.lastAttemptAt = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.isPaid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WordProgressTableCompanion.insert({
    this.userId = const Value.absent(),
    required String wordId,
    this.status = const Value.absent(),
    this.attempts = const Value.absent(),
    this.missCount = const Value.absent(),
    this.lastAttemptAt = const Value.absent(),
    this.nextReviewAt = const Value.absent(),
    this.isPaid = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : wordId = Value(wordId);
  static Insertable<WordProgressTableData> custom({
    Expression<String>? userId,
    Expression<String>? wordId,
    Expression<String>? status,
    Expression<int>? attempts,
    Expression<int>? missCount,
    Expression<DateTime>? lastAttemptAt,
    Expression<DateTime>? nextReviewAt,
    Expression<bool>? isPaid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (wordId != null) 'word_id': wordId,
      if (status != null) 'status': status,
      if (attempts != null) 'attempts': attempts,
      if (missCount != null) 'miss_count': missCount,
      if (lastAttemptAt != null) 'last_attempt_at': lastAttemptAt,
      if (nextReviewAt != null) 'next_review_at': nextReviewAt,
      if (isPaid != null) 'is_paid': isPaid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WordProgressTableCompanion copyWith({
    Value<String>? userId,
    Value<String>? wordId,
    Value<String>? status,
    Value<int>? attempts,
    Value<int>? missCount,
    Value<DateTime?>? lastAttemptAt,
    Value<DateTime?>? nextReviewAt,
    Value<bool>? isPaid,
    Value<int>? rowid,
  }) {
    return WordProgressTableCompanion(
      userId: userId ?? this.userId,
      wordId: wordId ?? this.wordId,
      status: status ?? this.status,
      attempts: attempts ?? this.attempts,
      missCount: missCount ?? this.missCount,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
      nextReviewAt: nextReviewAt ?? this.nextReviewAt,
      isPaid: isPaid ?? this.isPaid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (wordId.present) {
      map['word_id'] = Variable<String>(wordId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (missCount.present) {
      map['miss_count'] = Variable<int>(missCount.value);
    }
    if (lastAttemptAt.present) {
      map['last_attempt_at'] = Variable<DateTime>(lastAttemptAt.value);
    }
    if (nextReviewAt.present) {
      map['next_review_at'] = Variable<DateTime>(nextReviewAt.value);
    }
    if (isPaid.present) {
      map['is_paid'] = Variable<bool>(isPaid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WordProgressTableCompanion(')
          ..write('userId: $userId, ')
          ..write('wordId: $wordId, ')
          ..write('status: $status, ')
          ..write('attempts: $attempts, ')
          ..write('missCount: $missCount, ')
          ..write('lastAttemptAt: $lastAttemptAt, ')
          ..write('nextReviewAt: $nextReviewAt, ')
          ..write('isPaid: $isPaid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserProfileTableTable extends UserProfileTable
    with TableInfo<$UserProfileTableTable, UserProfileTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfileTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('Learner'),
  );
  static const VerificationMeta _isNameLockedMeta = const VerificationMeta(
    'isNameLocked',
  );
  @override
  late final GeneratedColumn<bool> isNameLocked = GeneratedColumn<bool>(
    'is_name_locked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_name_locked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _hasCompletedOnboardingMeta =
      const VerificationMeta('hasCompletedOnboarding');
  @override
  late final GeneratedColumn<bool> hasCompletedOnboarding =
      GeneratedColumn<bool>(
        'has_completed_onboarding',
        aliasedName,
        false,
        type: DriftSqlType.bool,
        requiredDuringInsert: false,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_completed_onboarding" IN (0, 1))',
        ),
        defaultValue: const Constant(false),
      );
  static const VerificationMeta _reminderHourMeta = const VerificationMeta(
    'reminderHour',
  );
  @override
  late final GeneratedColumn<int> reminderHour = GeneratedColumn<int>(
    'reminder_hour',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(20),
  );
  static const VerificationMeta _reminderMinuteMeta = const VerificationMeta(
    'reminderMinute',
  );
  @override
  late final GeneratedColumn<int> reminderMinute = GeneratedColumn<int>(
    'reminder_minute',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _soundEnabledMeta = const VerificationMeta(
    'soundEnabled',
  );
  @override
  late final GeneratedColumn<bool> soundEnabled = GeneratedColumn<bool>(
    'sound_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("sound_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _hapticsEnabledMeta = const VerificationMeta(
    'hapticsEnabled',
  );
  @override
  late final GeneratedColumn<bool> hapticsEnabled = GeneratedColumn<bool>(
    'haptics_enabled',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("haptics_enabled" IN (0, 1))',
    ),
    defaultValue: const Constant(true),
  );
  static const VerificationMeta _isDarkModeMeta = const VerificationMeta(
    'isDarkMode',
  );
  @override
  late final GeneratedColumn<bool> isDarkMode = GeneratedColumn<bool>(
    'is_dark_mode',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_dark_mode" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _localeMeta = const VerificationMeta('locale');
  @override
  late final GeneratedColumn<String> locale = GeneratedColumn<String>(
    'locale',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('bn'),
  );
  static const VerificationMeta _creditBalanceMeta = const VerificationMeta(
    'creditBalance',
  );
  @override
  late final GeneratedColumn<int> creditBalance = GeneratedColumn<int>(
    'credit_balance',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(3),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    displayName,
    isNameLocked,
    hasCompletedOnboarding,
    reminderHour,
    reminderMinute,
    soundEnabled,
    hapticsEnabled,
    isDarkMode,
    locale,
    creditBalance,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profile_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfileTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    }
    if (data.containsKey('is_name_locked')) {
      context.handle(
        _isNameLockedMeta,
        isNameLocked.isAcceptableOrUnknown(
          data['is_name_locked']!,
          _isNameLockedMeta,
        ),
      );
    }
    if (data.containsKey('has_completed_onboarding')) {
      context.handle(
        _hasCompletedOnboardingMeta,
        hasCompletedOnboarding.isAcceptableOrUnknown(
          data['has_completed_onboarding']!,
          _hasCompletedOnboardingMeta,
        ),
      );
    }
    if (data.containsKey('reminder_hour')) {
      context.handle(
        _reminderHourMeta,
        reminderHour.isAcceptableOrUnknown(
          data['reminder_hour']!,
          _reminderHourMeta,
        ),
      );
    }
    if (data.containsKey('reminder_minute')) {
      context.handle(
        _reminderMinuteMeta,
        reminderMinute.isAcceptableOrUnknown(
          data['reminder_minute']!,
          _reminderMinuteMeta,
        ),
      );
    }
    if (data.containsKey('sound_enabled')) {
      context.handle(
        _soundEnabledMeta,
        soundEnabled.isAcceptableOrUnknown(
          data['sound_enabled']!,
          _soundEnabledMeta,
        ),
      );
    }
    if (data.containsKey('haptics_enabled')) {
      context.handle(
        _hapticsEnabledMeta,
        hapticsEnabled.isAcceptableOrUnknown(
          data['haptics_enabled']!,
          _hapticsEnabledMeta,
        ),
      );
    }
    if (data.containsKey('is_dark_mode')) {
      context.handle(
        _isDarkModeMeta,
        isDarkMode.isAcceptableOrUnknown(
          data['is_dark_mode']!,
          _isDarkModeMeta,
        ),
      );
    }
    if (data.containsKey('locale')) {
      context.handle(
        _localeMeta,
        locale.isAcceptableOrUnknown(data['locale']!, _localeMeta),
      );
    }
    if (data.containsKey('credit_balance')) {
      context.handle(
        _creditBalanceMeta,
        creditBalance.isAcceptableOrUnknown(
          data['credit_balance']!,
          _creditBalanceMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfileTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      isNameLocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_name_locked'],
      )!,
      hasCompletedOnboarding: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}has_completed_onboarding'],
      )!,
      reminderHour: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_hour'],
      )!,
      reminderMinute: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minute'],
      )!,
      soundEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}sound_enabled'],
      )!,
      hapticsEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}haptics_enabled'],
      )!,
      isDarkMode: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_dark_mode'],
      )!,
      locale: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}locale'],
      )!,
      creditBalance: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}credit_balance'],
      )!,
    );
  }

  @override
  $UserProfileTableTable createAlias(String alias) {
    return $UserProfileTableTable(attachedDatabase, alias);
  }
}

class UserProfileTableData extends DataClass
    implements Insertable<UserProfileTableData> {
  final int id;
  final String displayName;
  final bool isNameLocked;
  final bool hasCompletedOnboarding;
  final int reminderHour;
  final int reminderMinute;
  final bool soundEnabled;
  final bool hapticsEnabled;
  final bool isDarkMode;
  final String locale;
  final int creditBalance;
  const UserProfileTableData({
    required this.id,
    required this.displayName,
    required this.isNameLocked,
    required this.hasCompletedOnboarding,
    required this.reminderHour,
    required this.reminderMinute,
    required this.soundEnabled,
    required this.hapticsEnabled,
    required this.isDarkMode,
    required this.locale,
    required this.creditBalance,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['display_name'] = Variable<String>(displayName);
    map['is_name_locked'] = Variable<bool>(isNameLocked);
    map['has_completed_onboarding'] = Variable<bool>(hasCompletedOnboarding);
    map['reminder_hour'] = Variable<int>(reminderHour);
    map['reminder_minute'] = Variable<int>(reminderMinute);
    map['sound_enabled'] = Variable<bool>(soundEnabled);
    map['haptics_enabled'] = Variable<bool>(hapticsEnabled);
    map['is_dark_mode'] = Variable<bool>(isDarkMode);
    map['locale'] = Variable<String>(locale);
    map['credit_balance'] = Variable<int>(creditBalance);
    return map;
  }

  UserProfileTableCompanion toCompanion(bool nullToAbsent) {
    return UserProfileTableCompanion(
      id: Value(id),
      displayName: Value(displayName),
      isNameLocked: Value(isNameLocked),
      hasCompletedOnboarding: Value(hasCompletedOnboarding),
      reminderHour: Value(reminderHour),
      reminderMinute: Value(reminderMinute),
      soundEnabled: Value(soundEnabled),
      hapticsEnabled: Value(hapticsEnabled),
      isDarkMode: Value(isDarkMode),
      locale: Value(locale),
      creditBalance: Value(creditBalance),
    );
  }

  factory UserProfileTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileTableData(
      id: serializer.fromJson<int>(json['id']),
      displayName: serializer.fromJson<String>(json['displayName']),
      isNameLocked: serializer.fromJson<bool>(json['isNameLocked']),
      hasCompletedOnboarding: serializer.fromJson<bool>(
        json['hasCompletedOnboarding'],
      ),
      reminderHour: serializer.fromJson<int>(json['reminderHour']),
      reminderMinute: serializer.fromJson<int>(json['reminderMinute']),
      soundEnabled: serializer.fromJson<bool>(json['soundEnabled']),
      hapticsEnabled: serializer.fromJson<bool>(json['hapticsEnabled']),
      isDarkMode: serializer.fromJson<bool>(json['isDarkMode']),
      locale: serializer.fromJson<String>(json['locale']),
      creditBalance: serializer.fromJson<int>(json['creditBalance']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'displayName': serializer.toJson<String>(displayName),
      'isNameLocked': serializer.toJson<bool>(isNameLocked),
      'hasCompletedOnboarding': serializer.toJson<bool>(hasCompletedOnboarding),
      'reminderHour': serializer.toJson<int>(reminderHour),
      'reminderMinute': serializer.toJson<int>(reminderMinute),
      'soundEnabled': serializer.toJson<bool>(soundEnabled),
      'hapticsEnabled': serializer.toJson<bool>(hapticsEnabled),
      'isDarkMode': serializer.toJson<bool>(isDarkMode),
      'locale': serializer.toJson<String>(locale),
      'creditBalance': serializer.toJson<int>(creditBalance),
    };
  }

  UserProfileTableData copyWith({
    int? id,
    String? displayName,
    bool? isNameLocked,
    bool? hasCompletedOnboarding,
    int? reminderHour,
    int? reminderMinute,
    bool? soundEnabled,
    bool? hapticsEnabled,
    bool? isDarkMode,
    String? locale,
    int? creditBalance,
  }) => UserProfileTableData(
    id: id ?? this.id,
    displayName: displayName ?? this.displayName,
    isNameLocked: isNameLocked ?? this.isNameLocked,
    hasCompletedOnboarding:
        hasCompletedOnboarding ?? this.hasCompletedOnboarding,
    reminderHour: reminderHour ?? this.reminderHour,
    reminderMinute: reminderMinute ?? this.reminderMinute,
    soundEnabled: soundEnabled ?? this.soundEnabled,
    hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
    isDarkMode: isDarkMode ?? this.isDarkMode,
    locale: locale ?? this.locale,
    creditBalance: creditBalance ?? this.creditBalance,
  );
  UserProfileTableData copyWithCompanion(UserProfileTableCompanion data) {
    return UserProfileTableData(
      id: data.id.present ? data.id.value : this.id,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      isNameLocked: data.isNameLocked.present
          ? data.isNameLocked.value
          : this.isNameLocked,
      hasCompletedOnboarding: data.hasCompletedOnboarding.present
          ? data.hasCompletedOnboarding.value
          : this.hasCompletedOnboarding,
      reminderHour: data.reminderHour.present
          ? data.reminderHour.value
          : this.reminderHour,
      reminderMinute: data.reminderMinute.present
          ? data.reminderMinute.value
          : this.reminderMinute,
      soundEnabled: data.soundEnabled.present
          ? data.soundEnabled.value
          : this.soundEnabled,
      hapticsEnabled: data.hapticsEnabled.present
          ? data.hapticsEnabled.value
          : this.hapticsEnabled,
      isDarkMode: data.isDarkMode.present
          ? data.isDarkMode.value
          : this.isDarkMode,
      locale: data.locale.present ? data.locale.value : this.locale,
      creditBalance: data.creditBalance.present
          ? data.creditBalance.value
          : this.creditBalance,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileTableData(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('isNameLocked: $isNameLocked, ')
          ..write('hasCompletedOnboarding: $hasCompletedOnboarding, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('soundEnabled: $soundEnabled, ')
          ..write('hapticsEnabled: $hapticsEnabled, ')
          ..write('isDarkMode: $isDarkMode, ')
          ..write('locale: $locale, ')
          ..write('creditBalance: $creditBalance')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    displayName,
    isNameLocked,
    hasCompletedOnboarding,
    reminderHour,
    reminderMinute,
    soundEnabled,
    hapticsEnabled,
    isDarkMode,
    locale,
    creditBalance,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileTableData &&
          other.id == this.id &&
          other.displayName == this.displayName &&
          other.isNameLocked == this.isNameLocked &&
          other.hasCompletedOnboarding == this.hasCompletedOnboarding &&
          other.reminderHour == this.reminderHour &&
          other.reminderMinute == this.reminderMinute &&
          other.soundEnabled == this.soundEnabled &&
          other.hapticsEnabled == this.hapticsEnabled &&
          other.isDarkMode == this.isDarkMode &&
          other.locale == this.locale &&
          other.creditBalance == this.creditBalance);
}

class UserProfileTableCompanion extends UpdateCompanion<UserProfileTableData> {
  final Value<int> id;
  final Value<String> displayName;
  final Value<bool> isNameLocked;
  final Value<bool> hasCompletedOnboarding;
  final Value<int> reminderHour;
  final Value<int> reminderMinute;
  final Value<bool> soundEnabled;
  final Value<bool> hapticsEnabled;
  final Value<bool> isDarkMode;
  final Value<String> locale;
  final Value<int> creditBalance;
  const UserProfileTableCompanion({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.isNameLocked = const Value.absent(),
    this.hasCompletedOnboarding = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.soundEnabled = const Value.absent(),
    this.hapticsEnabled = const Value.absent(),
    this.isDarkMode = const Value.absent(),
    this.locale = const Value.absent(),
    this.creditBalance = const Value.absent(),
  });
  UserProfileTableCompanion.insert({
    this.id = const Value.absent(),
    this.displayName = const Value.absent(),
    this.isNameLocked = const Value.absent(),
    this.hasCompletedOnboarding = const Value.absent(),
    this.reminderHour = const Value.absent(),
    this.reminderMinute = const Value.absent(),
    this.soundEnabled = const Value.absent(),
    this.hapticsEnabled = const Value.absent(),
    this.isDarkMode = const Value.absent(),
    this.locale = const Value.absent(),
    this.creditBalance = const Value.absent(),
  });
  static Insertable<UserProfileTableData> custom({
    Expression<int>? id,
    Expression<String>? displayName,
    Expression<bool>? isNameLocked,
    Expression<bool>? hasCompletedOnboarding,
    Expression<int>? reminderHour,
    Expression<int>? reminderMinute,
    Expression<bool>? soundEnabled,
    Expression<bool>? hapticsEnabled,
    Expression<bool>? isDarkMode,
    Expression<String>? locale,
    Expression<int>? creditBalance,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (displayName != null) 'display_name': displayName,
      if (isNameLocked != null) 'is_name_locked': isNameLocked,
      if (hasCompletedOnboarding != null)
        'has_completed_onboarding': hasCompletedOnboarding,
      if (reminderHour != null) 'reminder_hour': reminderHour,
      if (reminderMinute != null) 'reminder_minute': reminderMinute,
      if (soundEnabled != null) 'sound_enabled': soundEnabled,
      if (hapticsEnabled != null) 'haptics_enabled': hapticsEnabled,
      if (isDarkMode != null) 'is_dark_mode': isDarkMode,
      if (locale != null) 'locale': locale,
      if (creditBalance != null) 'credit_balance': creditBalance,
    });
  }

  UserProfileTableCompanion copyWith({
    Value<int>? id,
    Value<String>? displayName,
    Value<bool>? isNameLocked,
    Value<bool>? hasCompletedOnboarding,
    Value<int>? reminderHour,
    Value<int>? reminderMinute,
    Value<bool>? soundEnabled,
    Value<bool>? hapticsEnabled,
    Value<bool>? isDarkMode,
    Value<String>? locale,
    Value<int>? creditBalance,
  }) {
    return UserProfileTableCompanion(
      id: id ?? this.id,
      displayName: displayName ?? this.displayName,
      isNameLocked: isNameLocked ?? this.isNameLocked,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderMinute ?? this.reminderMinute,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      locale: locale ?? this.locale,
      creditBalance: creditBalance ?? this.creditBalance,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (isNameLocked.present) {
      map['is_name_locked'] = Variable<bool>(isNameLocked.value);
    }
    if (hasCompletedOnboarding.present) {
      map['has_completed_onboarding'] = Variable<bool>(
        hasCompletedOnboarding.value,
      );
    }
    if (reminderHour.present) {
      map['reminder_hour'] = Variable<int>(reminderHour.value);
    }
    if (reminderMinute.present) {
      map['reminder_minute'] = Variable<int>(reminderMinute.value);
    }
    if (soundEnabled.present) {
      map['sound_enabled'] = Variable<bool>(soundEnabled.value);
    }
    if (hapticsEnabled.present) {
      map['haptics_enabled'] = Variable<bool>(hapticsEnabled.value);
    }
    if (isDarkMode.present) {
      map['is_dark_mode'] = Variable<bool>(isDarkMode.value);
    }
    if (locale.present) {
      map['locale'] = Variable<String>(locale.value);
    }
    if (creditBalance.present) {
      map['credit_balance'] = Variable<int>(creditBalance.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileTableCompanion(')
          ..write('id: $id, ')
          ..write('displayName: $displayName, ')
          ..write('isNameLocked: $isNameLocked, ')
          ..write('hasCompletedOnboarding: $hasCompletedOnboarding, ')
          ..write('reminderHour: $reminderHour, ')
          ..write('reminderMinute: $reminderMinute, ')
          ..write('soundEnabled: $soundEnabled, ')
          ..write('hapticsEnabled: $hapticsEnabled, ')
          ..write('isDarkMode: $isDarkMode, ')
          ..write('locale: $locale, ')
          ..write('creditBalance: $creditBalance')
          ..write(')'))
        .toString();
  }
}

class $CreditLedgerTableTable extends CreditLedgerTable
    with TableInfo<$CreditLedgerTableTable, CreditLedgerTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CreditLedgerTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local-learner-001'),
  );
  static const VerificationMeta _deltaMeta = const VerificationMeta('delta');
  @override
  late final GeneratedColumn<int> delta = GeneratedColumn<int>(
    'delta',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _refIdMeta = const VerificationMeta('refId');
  @override
  late final GeneratedColumn<String> refId = GeneratedColumn<String>(
    'ref_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant(''),
  );
  static const VerificationMeta _balanceAfterMeta = const VerificationMeta(
    'balanceAfter',
  );
  @override
  late final GeneratedColumn<int> balanceAfter = GeneratedColumn<int>(
    'balance_after',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    userId,
    delta,
    type,
    refId,
    balanceAfter,
    createdAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'credit_ledger_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CreditLedgerTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('delta')) {
      context.handle(
        _deltaMeta,
        delta.isAcceptableOrUnknown(data['delta']!, _deltaMeta),
      );
    } else if (isInserting) {
      context.missing(_deltaMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('ref_id')) {
      context.handle(
        _refIdMeta,
        refId.isAcceptableOrUnknown(data['ref_id']!, _refIdMeta),
      );
    }
    if (data.containsKey('balance_after')) {
      context.handle(
        _balanceAfterMeta,
        balanceAfter.isAcceptableOrUnknown(
          data['balance_after']!,
          _balanceAfterMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_balanceAfterMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CreditLedgerTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CreditLedgerTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      delta: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}delta'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      refId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ref_id'],
      )!,
      balanceAfter: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}balance_after'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
    );
  }

  @override
  $CreditLedgerTableTable createAlias(String alias) {
    return $CreditLedgerTableTable(attachedDatabase, alias);
  }
}

class CreditLedgerTableData extends DataClass
    implements Insertable<CreditLedgerTableData> {
  final int id;
  final String userId;
  final int delta;
  final String type;
  final String refId;
  final int balanceAfter;
  final DateTime createdAt;
  const CreditLedgerTableData({
    required this.id,
    required this.userId,
    required this.delta,
    required this.type,
    required this.refId,
    required this.balanceAfter,
    required this.createdAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['user_id'] = Variable<String>(userId);
    map['delta'] = Variable<int>(delta);
    map['type'] = Variable<String>(type);
    map['ref_id'] = Variable<String>(refId);
    map['balance_after'] = Variable<int>(balanceAfter);
    map['created_at'] = Variable<DateTime>(createdAt);
    return map;
  }

  CreditLedgerTableCompanion toCompanion(bool nullToAbsent) {
    return CreditLedgerTableCompanion(
      id: Value(id),
      userId: Value(userId),
      delta: Value(delta),
      type: Value(type),
      refId: Value(refId),
      balanceAfter: Value(balanceAfter),
      createdAt: Value(createdAt),
    );
  }

  factory CreditLedgerTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CreditLedgerTableData(
      id: serializer.fromJson<int>(json['id']),
      userId: serializer.fromJson<String>(json['userId']),
      delta: serializer.fromJson<int>(json['delta']),
      type: serializer.fromJson<String>(json['type']),
      refId: serializer.fromJson<String>(json['refId']),
      balanceAfter: serializer.fromJson<int>(json['balanceAfter']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'userId': serializer.toJson<String>(userId),
      'delta': serializer.toJson<int>(delta),
      'type': serializer.toJson<String>(type),
      'refId': serializer.toJson<String>(refId),
      'balanceAfter': serializer.toJson<int>(balanceAfter),
      'createdAt': serializer.toJson<DateTime>(createdAt),
    };
  }

  CreditLedgerTableData copyWith({
    int? id,
    String? userId,
    int? delta,
    String? type,
    String? refId,
    int? balanceAfter,
    DateTime? createdAt,
  }) => CreditLedgerTableData(
    id: id ?? this.id,
    userId: userId ?? this.userId,
    delta: delta ?? this.delta,
    type: type ?? this.type,
    refId: refId ?? this.refId,
    balanceAfter: balanceAfter ?? this.balanceAfter,
    createdAt: createdAt ?? this.createdAt,
  );
  CreditLedgerTableData copyWithCompanion(CreditLedgerTableCompanion data) {
    return CreditLedgerTableData(
      id: data.id.present ? data.id.value : this.id,
      userId: data.userId.present ? data.userId.value : this.userId,
      delta: data.delta.present ? data.delta.value : this.delta,
      type: data.type.present ? data.type.value : this.type,
      refId: data.refId.present ? data.refId.value : this.refId,
      balanceAfter: data.balanceAfter.present
          ? data.balanceAfter.value
          : this.balanceAfter,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CreditLedgerTableData(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('delta: $delta, ')
          ..write('type: $type, ')
          ..write('refId: $refId, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, userId, delta, type, refId, balanceAfter, createdAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CreditLedgerTableData &&
          other.id == this.id &&
          other.userId == this.userId &&
          other.delta == this.delta &&
          other.type == this.type &&
          other.refId == this.refId &&
          other.balanceAfter == this.balanceAfter &&
          other.createdAt == this.createdAt);
}

class CreditLedgerTableCompanion
    extends UpdateCompanion<CreditLedgerTableData> {
  final Value<int> id;
  final Value<String> userId;
  final Value<int> delta;
  final Value<String> type;
  final Value<String> refId;
  final Value<int> balanceAfter;
  final Value<DateTime> createdAt;
  const CreditLedgerTableCompanion({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    this.delta = const Value.absent(),
    this.type = const Value.absent(),
    this.refId = const Value.absent(),
    this.balanceAfter = const Value.absent(),
    this.createdAt = const Value.absent(),
  });
  CreditLedgerTableCompanion.insert({
    this.id = const Value.absent(),
    this.userId = const Value.absent(),
    required int delta,
    required String type,
    this.refId = const Value.absent(),
    required int balanceAfter,
    required DateTime createdAt,
  }) : delta = Value(delta),
       type = Value(type),
       balanceAfter = Value(balanceAfter),
       createdAt = Value(createdAt);
  static Insertable<CreditLedgerTableData> custom({
    Expression<int>? id,
    Expression<String>? userId,
    Expression<int>? delta,
    Expression<String>? type,
    Expression<String>? refId,
    Expression<int>? balanceAfter,
    Expression<DateTime>? createdAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (userId != null) 'user_id': userId,
      if (delta != null) 'delta': delta,
      if (type != null) 'type': type,
      if (refId != null) 'ref_id': refId,
      if (balanceAfter != null) 'balance_after': balanceAfter,
      if (createdAt != null) 'created_at': createdAt,
    });
  }

  CreditLedgerTableCompanion copyWith({
    Value<int>? id,
    Value<String>? userId,
    Value<int>? delta,
    Value<String>? type,
    Value<String>? refId,
    Value<int>? balanceAfter,
    Value<DateTime>? createdAt,
  }) {
    return CreditLedgerTableCompanion(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      delta: delta ?? this.delta,
      type: type ?? this.type,
      refId: refId ?? this.refId,
      balanceAfter: balanceAfter ?? this.balanceAfter,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (delta.present) {
      map['delta'] = Variable<int>(delta.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (refId.present) {
      map['ref_id'] = Variable<String>(refId.value);
    }
    if (balanceAfter.present) {
      map['balance_after'] = Variable<int>(balanceAfter.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CreditLedgerTableCompanion(')
          ..write('id: $id, ')
          ..write('userId: $userId, ')
          ..write('delta: $delta, ')
          ..write('type: $type, ')
          ..write('refId: $refId, ')
          ..write('balanceAfter: $balanceAfter, ')
          ..write('createdAt: $createdAt')
          ..write(')'))
        .toString();
  }
}

class $DailyActivityTableTable extends DailyActivityTable
    with TableInfo<$DailyActivityTableTable, DailyActivityTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DailyActivityTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local-learner-001'),
  );
  static const VerificationMeta _dateStrMeta = const VerificationMeta(
    'dateStr',
  );
  @override
  late final GeneratedColumn<String> dateStr = GeneratedColumn<String>(
    'date_str',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _wordsAttemptedJsonMeta =
      const VerificationMeta('wordsAttemptedJson');
  @override
  late final GeneratedColumn<String> wordsAttemptedJson =
      GeneratedColumn<String>(
        'words_attempted_json',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        defaultValue: const Constant('[]'),
      );
  static const VerificationMeta _countMeta = const VerificationMeta('count');
  @override
  late final GeneratedColumn<int> count = GeneratedColumn<int>(
    'count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _isActiveMeta = const VerificationMeta(
    'isActive',
  );
  @override
  late final GeneratedColumn<bool> isActive = GeneratedColumn<bool>(
    'is_active',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_active" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastAttemptTimestampMeta =
      const VerificationMeta('lastAttemptTimestamp');
  @override
  late final GeneratedColumn<DateTime> lastAttemptTimestamp =
      GeneratedColumn<DateTime>(
        'last_attempt_timestamp',
        aliasedName,
        false,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: true,
      );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    dateStr,
    wordsAttemptedJson,
    count,
    isActive,
    lastAttemptTimestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'daily_activity_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<DailyActivityTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('date_str')) {
      context.handle(
        _dateStrMeta,
        dateStr.isAcceptableOrUnknown(data['date_str']!, _dateStrMeta),
      );
    } else if (isInserting) {
      context.missing(_dateStrMeta);
    }
    if (data.containsKey('words_attempted_json')) {
      context.handle(
        _wordsAttemptedJsonMeta,
        wordsAttemptedJson.isAcceptableOrUnknown(
          data['words_attempted_json']!,
          _wordsAttemptedJsonMeta,
        ),
      );
    }
    if (data.containsKey('count')) {
      context.handle(
        _countMeta,
        count.isAcceptableOrUnknown(data['count']!, _countMeta),
      );
    }
    if (data.containsKey('is_active')) {
      context.handle(
        _isActiveMeta,
        isActive.isAcceptableOrUnknown(data['is_active']!, _isActiveMeta),
      );
    }
    if (data.containsKey('last_attempt_timestamp')) {
      context.handle(
        _lastAttemptTimestampMeta,
        lastAttemptTimestamp.isAcceptableOrUnknown(
          data['last_attempt_timestamp']!,
          _lastAttemptTimestampMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastAttemptTimestampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, dateStr};
  @override
  DailyActivityTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DailyActivityTableData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      dateStr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}date_str'],
      )!,
      wordsAttemptedJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}words_attempted_json'],
      )!,
      count: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}count'],
      )!,
      isActive: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_active'],
      )!,
      lastAttemptTimestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_attempt_timestamp'],
      )!,
    );
  }

  @override
  $DailyActivityTableTable createAlias(String alias) {
    return $DailyActivityTableTable(attachedDatabase, alias);
  }
}

class DailyActivityTableData extends DataClass
    implements Insertable<DailyActivityTableData> {
  final String userId;
  final String dateStr;
  final String wordsAttemptedJson;
  final int count;
  final bool isActive;
  final DateTime lastAttemptTimestamp;
  const DailyActivityTableData({
    required this.userId,
    required this.dateStr,
    required this.wordsAttemptedJson,
    required this.count,
    required this.isActive,
    required this.lastAttemptTimestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['date_str'] = Variable<String>(dateStr);
    map['words_attempted_json'] = Variable<String>(wordsAttemptedJson);
    map['count'] = Variable<int>(count);
    map['is_active'] = Variable<bool>(isActive);
    map['last_attempt_timestamp'] = Variable<DateTime>(lastAttemptTimestamp);
    return map;
  }

  DailyActivityTableCompanion toCompanion(bool nullToAbsent) {
    return DailyActivityTableCompanion(
      userId: Value(userId),
      dateStr: Value(dateStr),
      wordsAttemptedJson: Value(wordsAttemptedJson),
      count: Value(count),
      isActive: Value(isActive),
      lastAttemptTimestamp: Value(lastAttemptTimestamp),
    );
  }

  factory DailyActivityTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DailyActivityTableData(
      userId: serializer.fromJson<String>(json['userId']),
      dateStr: serializer.fromJson<String>(json['dateStr']),
      wordsAttemptedJson: serializer.fromJson<String>(
        json['wordsAttemptedJson'],
      ),
      count: serializer.fromJson<int>(json['count']),
      isActive: serializer.fromJson<bool>(json['isActive']),
      lastAttemptTimestamp: serializer.fromJson<DateTime>(
        json['lastAttemptTimestamp'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'dateStr': serializer.toJson<String>(dateStr),
      'wordsAttemptedJson': serializer.toJson<String>(wordsAttemptedJson),
      'count': serializer.toJson<int>(count),
      'isActive': serializer.toJson<bool>(isActive),
      'lastAttemptTimestamp': serializer.toJson<DateTime>(lastAttemptTimestamp),
    };
  }

  DailyActivityTableData copyWith({
    String? userId,
    String? dateStr,
    String? wordsAttemptedJson,
    int? count,
    bool? isActive,
    DateTime? lastAttemptTimestamp,
  }) => DailyActivityTableData(
    userId: userId ?? this.userId,
    dateStr: dateStr ?? this.dateStr,
    wordsAttemptedJson: wordsAttemptedJson ?? this.wordsAttemptedJson,
    count: count ?? this.count,
    isActive: isActive ?? this.isActive,
    lastAttemptTimestamp: lastAttemptTimestamp ?? this.lastAttemptTimestamp,
  );
  DailyActivityTableData copyWithCompanion(DailyActivityTableCompanion data) {
    return DailyActivityTableData(
      userId: data.userId.present ? data.userId.value : this.userId,
      dateStr: data.dateStr.present ? data.dateStr.value : this.dateStr,
      wordsAttemptedJson: data.wordsAttemptedJson.present
          ? data.wordsAttemptedJson.value
          : this.wordsAttemptedJson,
      count: data.count.present ? data.count.value : this.count,
      isActive: data.isActive.present ? data.isActive.value : this.isActive,
      lastAttemptTimestamp: data.lastAttemptTimestamp.present
          ? data.lastAttemptTimestamp.value
          : this.lastAttemptTimestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DailyActivityTableData(')
          ..write('userId: $userId, ')
          ..write('dateStr: $dateStr, ')
          ..write('wordsAttemptedJson: $wordsAttemptedJson, ')
          ..write('count: $count, ')
          ..write('isActive: $isActive, ')
          ..write('lastAttemptTimestamp: $lastAttemptTimestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    dateStr,
    wordsAttemptedJson,
    count,
    isActive,
    lastAttemptTimestamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DailyActivityTableData &&
          other.userId == this.userId &&
          other.dateStr == this.dateStr &&
          other.wordsAttemptedJson == this.wordsAttemptedJson &&
          other.count == this.count &&
          other.isActive == this.isActive &&
          other.lastAttemptTimestamp == this.lastAttemptTimestamp);
}

class DailyActivityTableCompanion
    extends UpdateCompanion<DailyActivityTableData> {
  final Value<String> userId;
  final Value<String> dateStr;
  final Value<String> wordsAttemptedJson;
  final Value<int> count;
  final Value<bool> isActive;
  final Value<DateTime> lastAttemptTimestamp;
  final Value<int> rowid;
  const DailyActivityTableCompanion({
    this.userId = const Value.absent(),
    this.dateStr = const Value.absent(),
    this.wordsAttemptedJson = const Value.absent(),
    this.count = const Value.absent(),
    this.isActive = const Value.absent(),
    this.lastAttemptTimestamp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DailyActivityTableCompanion.insert({
    this.userId = const Value.absent(),
    required String dateStr,
    this.wordsAttemptedJson = const Value.absent(),
    this.count = const Value.absent(),
    this.isActive = const Value.absent(),
    required DateTime lastAttemptTimestamp,
    this.rowid = const Value.absent(),
  }) : dateStr = Value(dateStr),
       lastAttemptTimestamp = Value(lastAttemptTimestamp);
  static Insertable<DailyActivityTableData> custom({
    Expression<String>? userId,
    Expression<String>? dateStr,
    Expression<String>? wordsAttemptedJson,
    Expression<int>? count,
    Expression<bool>? isActive,
    Expression<DateTime>? lastAttemptTimestamp,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (dateStr != null) 'date_str': dateStr,
      if (wordsAttemptedJson != null)
        'words_attempted_json': wordsAttemptedJson,
      if (count != null) 'count': count,
      if (isActive != null) 'is_active': isActive,
      if (lastAttemptTimestamp != null)
        'last_attempt_timestamp': lastAttemptTimestamp,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DailyActivityTableCompanion copyWith({
    Value<String>? userId,
    Value<String>? dateStr,
    Value<String>? wordsAttemptedJson,
    Value<int>? count,
    Value<bool>? isActive,
    Value<DateTime>? lastAttemptTimestamp,
    Value<int>? rowid,
  }) {
    return DailyActivityTableCompanion(
      userId: userId ?? this.userId,
      dateStr: dateStr ?? this.dateStr,
      wordsAttemptedJson: wordsAttemptedJson ?? this.wordsAttemptedJson,
      count: count ?? this.count,
      isActive: isActive ?? this.isActive,
      lastAttemptTimestamp: lastAttemptTimestamp ?? this.lastAttemptTimestamp,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (dateStr.present) {
      map['date_str'] = Variable<String>(dateStr.value);
    }
    if (wordsAttemptedJson.present) {
      map['words_attempted_json'] = Variable<String>(wordsAttemptedJson.value);
    }
    if (count.present) {
      map['count'] = Variable<int>(count.value);
    }
    if (isActive.present) {
      map['is_active'] = Variable<bool>(isActive.value);
    }
    if (lastAttemptTimestamp.present) {
      map['last_attempt_timestamp'] = Variable<DateTime>(
        lastAttemptTimestamp.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DailyActivityTableCompanion(')
          ..write('userId: $userId, ')
          ..write('dateStr: $dateStr, ')
          ..write('wordsAttemptedJson: $wordsAttemptedJson, ')
          ..write('count: $count, ')
          ..write('isActive: $isActive, ')
          ..write('lastAttemptTimestamp: $lastAttemptTimestamp, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $StreakStateTableTable extends StreakStateTable
    with TableInfo<$StreakStateTableTable, StreakStateTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $StreakStateTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local-learner-001'),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _currentStreakMeta = const VerificationMeta(
    'currentStreak',
  );
  @override
  late final GeneratedColumn<int> currentStreak = GeneratedColumn<int>(
    'current_streak',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastActiveDateStrMeta = const VerificationMeta(
    'lastActiveDateStr',
  );
  @override
  late final GeneratedColumn<String> lastActiveDateStr =
      GeneratedColumn<String>(
        'last_active_date_str',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _lastSeenTimestampMeta = const VerificationMeta(
    'lastSeenTimestamp',
  );
  @override
  late final GeneratedColumn<DateTime> lastSeenTimestamp =
      GeneratedColumn<DateTime>(
        'last_seen_timestamp',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    id,
    currentStreak,
    lastActiveDateStr,
    lastSeenTimestamp,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'streak_state_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<StreakStateTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('current_streak')) {
      context.handle(
        _currentStreakMeta,
        currentStreak.isAcceptableOrUnknown(
          data['current_streak']!,
          _currentStreakMeta,
        ),
      );
    }
    if (data.containsKey('last_active_date_str')) {
      context.handle(
        _lastActiveDateStrMeta,
        lastActiveDateStr.isAcceptableOrUnknown(
          data['last_active_date_str']!,
          _lastActiveDateStrMeta,
        ),
      );
    }
    if (data.containsKey('last_seen_timestamp')) {
      context.handle(
        _lastSeenTimestampMeta,
        lastSeenTimestamp.isAcceptableOrUnknown(
          data['last_seen_timestamp']!,
          _lastSeenTimestampMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, id};
  @override
  StreakStateTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StreakStateTableData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      currentStreak: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}current_streak'],
      )!,
      lastActiveDateStr: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_active_date_str'],
      ),
      lastSeenTimestamp: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_seen_timestamp'],
      ),
    );
  }

  @override
  $StreakStateTableTable createAlias(String alias) {
    return $StreakStateTableTable(attachedDatabase, alias);
  }
}

class StreakStateTableData extends DataClass
    implements Insertable<StreakStateTableData> {
  final String userId;
  final int id;
  final int currentStreak;
  final String? lastActiveDateStr;
  final DateTime? lastSeenTimestamp;
  const StreakStateTableData({
    required this.userId,
    required this.id,
    required this.currentStreak,
    this.lastActiveDateStr,
    this.lastSeenTimestamp,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['id'] = Variable<int>(id);
    map['current_streak'] = Variable<int>(currentStreak);
    if (!nullToAbsent || lastActiveDateStr != null) {
      map['last_active_date_str'] = Variable<String>(lastActiveDateStr);
    }
    if (!nullToAbsent || lastSeenTimestamp != null) {
      map['last_seen_timestamp'] = Variable<DateTime>(lastSeenTimestamp);
    }
    return map;
  }

  StreakStateTableCompanion toCompanion(bool nullToAbsent) {
    return StreakStateTableCompanion(
      userId: Value(userId),
      id: Value(id),
      currentStreak: Value(currentStreak),
      lastActiveDateStr: lastActiveDateStr == null && nullToAbsent
          ? const Value.absent()
          : Value(lastActiveDateStr),
      lastSeenTimestamp: lastSeenTimestamp == null && nullToAbsent
          ? const Value.absent()
          : Value(lastSeenTimestamp),
    );
  }

  factory StreakStateTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StreakStateTableData(
      userId: serializer.fromJson<String>(json['userId']),
      id: serializer.fromJson<int>(json['id']),
      currentStreak: serializer.fromJson<int>(json['currentStreak']),
      lastActiveDateStr: serializer.fromJson<String?>(
        json['lastActiveDateStr'],
      ),
      lastSeenTimestamp: serializer.fromJson<DateTime?>(
        json['lastSeenTimestamp'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'id': serializer.toJson<int>(id),
      'currentStreak': serializer.toJson<int>(currentStreak),
      'lastActiveDateStr': serializer.toJson<String?>(lastActiveDateStr),
      'lastSeenTimestamp': serializer.toJson<DateTime?>(lastSeenTimestamp),
    };
  }

  StreakStateTableData copyWith({
    String? userId,
    int? id,
    int? currentStreak,
    Value<String?> lastActiveDateStr = const Value.absent(),
    Value<DateTime?> lastSeenTimestamp = const Value.absent(),
  }) => StreakStateTableData(
    userId: userId ?? this.userId,
    id: id ?? this.id,
    currentStreak: currentStreak ?? this.currentStreak,
    lastActiveDateStr: lastActiveDateStr.present
        ? lastActiveDateStr.value
        : this.lastActiveDateStr,
    lastSeenTimestamp: lastSeenTimestamp.present
        ? lastSeenTimestamp.value
        : this.lastSeenTimestamp,
  );
  StreakStateTableData copyWithCompanion(StreakStateTableCompanion data) {
    return StreakStateTableData(
      userId: data.userId.present ? data.userId.value : this.userId,
      id: data.id.present ? data.id.value : this.id,
      currentStreak: data.currentStreak.present
          ? data.currentStreak.value
          : this.currentStreak,
      lastActiveDateStr: data.lastActiveDateStr.present
          ? data.lastActiveDateStr.value
          : this.lastActiveDateStr,
      lastSeenTimestamp: data.lastSeenTimestamp.present
          ? data.lastSeenTimestamp.value
          : this.lastSeenTimestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StreakStateTableData(')
          ..write('userId: $userId, ')
          ..write('id: $id, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('lastActiveDateStr: $lastActiveDateStr, ')
          ..write('lastSeenTimestamp: $lastSeenTimestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    id,
    currentStreak,
    lastActiveDateStr,
    lastSeenTimestamp,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StreakStateTableData &&
          other.userId == this.userId &&
          other.id == this.id &&
          other.currentStreak == this.currentStreak &&
          other.lastActiveDateStr == this.lastActiveDateStr &&
          other.lastSeenTimestamp == this.lastSeenTimestamp);
}

class StreakStateTableCompanion extends UpdateCompanion<StreakStateTableData> {
  final Value<String> userId;
  final Value<int> id;
  final Value<int> currentStreak;
  final Value<String?> lastActiveDateStr;
  final Value<DateTime?> lastSeenTimestamp;
  final Value<int> rowid;
  const StreakStateTableCompanion({
    this.userId = const Value.absent(),
    this.id = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.lastActiveDateStr = const Value.absent(),
    this.lastSeenTimestamp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StreakStateTableCompanion.insert({
    this.userId = const Value.absent(),
    this.id = const Value.absent(),
    this.currentStreak = const Value.absent(),
    this.lastActiveDateStr = const Value.absent(),
    this.lastSeenTimestamp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<StreakStateTableData> custom({
    Expression<String>? userId,
    Expression<int>? id,
    Expression<int>? currentStreak,
    Expression<String>? lastActiveDateStr,
    Expression<DateTime>? lastSeenTimestamp,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (id != null) 'id': id,
      if (currentStreak != null) 'current_streak': currentStreak,
      if (lastActiveDateStr != null) 'last_active_date_str': lastActiveDateStr,
      if (lastSeenTimestamp != null) 'last_seen_timestamp': lastSeenTimestamp,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StreakStateTableCompanion copyWith({
    Value<String>? userId,
    Value<int>? id,
    Value<int>? currentStreak,
    Value<String?>? lastActiveDateStr,
    Value<DateTime?>? lastSeenTimestamp,
    Value<int>? rowid,
  }) {
    return StreakStateTableCompanion(
      userId: userId ?? this.userId,
      id: id ?? this.id,
      currentStreak: currentStreak ?? this.currentStreak,
      lastActiveDateStr: lastActiveDateStr ?? this.lastActiveDateStr,
      lastSeenTimestamp: lastSeenTimestamp ?? this.lastSeenTimestamp,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (currentStreak.present) {
      map['current_streak'] = Variable<int>(currentStreak.value);
    }
    if (lastActiveDateStr.present) {
      map['last_active_date_str'] = Variable<String>(lastActiveDateStr.value);
    }
    if (lastSeenTimestamp.present) {
      map['last_seen_timestamp'] = Variable<DateTime>(lastSeenTimestamp.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StreakStateTableCompanion(')
          ..write('userId: $userId, ')
          ..write('id: $id, ')
          ..write('currentStreak: $currentStreak, ')
          ..write('lastActiveDateStr: $lastActiveDateStr, ')
          ..write('lastSeenTimestamp: $lastSeenTimestamp, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CertificatesTableTable extends CertificatesTable
    with TableInfo<$CertificatesTableTable, CertificatesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CertificatesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('local-learner-001'),
  );
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _milestoneMeta = const VerificationMeta(
    'milestone',
  );
  @override
  late final GeneratedColumn<int> milestone = GeneratedColumn<int>(
    'milestone',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _issuedAtMeta = const VerificationMeta(
    'issuedAt',
  );
  @override
  late final GeneratedColumn<DateTime> issuedAt = GeneratedColumn<DateTime>(
    'issued_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _displayNameMeta = const VerificationMeta(
    'displayName',
  );
  @override
  late final GeneratedColumn<String> displayName = GeneratedColumn<String>(
    'display_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _isRevokedMeta = const VerificationMeta(
    'isRevoked',
  );
  @override
  late final GeneratedColumn<bool> isRevoked = GeneratedColumn<bool>(
    'is_revoked',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_revoked" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _revokedReasonMeta = const VerificationMeta(
    'revokedReason',
  );
  @override
  late final GeneratedColumn<String> revokedReason = GeneratedColumn<String>(
    'revoked_reason',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    id,
    milestone,
    issuedAt,
    displayName,
    isRevoked,
    revokedReason,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'certificates_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CertificatesTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('milestone')) {
      context.handle(
        _milestoneMeta,
        milestone.isAcceptableOrUnknown(data['milestone']!, _milestoneMeta),
      );
    } else if (isInserting) {
      context.missing(_milestoneMeta);
    }
    if (data.containsKey('issued_at')) {
      context.handle(
        _issuedAtMeta,
        issuedAt.isAcceptableOrUnknown(data['issued_at']!, _issuedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_issuedAtMeta);
    }
    if (data.containsKey('display_name')) {
      context.handle(
        _displayNameMeta,
        displayName.isAcceptableOrUnknown(
          data['display_name']!,
          _displayNameMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_displayNameMeta);
    }
    if (data.containsKey('is_revoked')) {
      context.handle(
        _isRevokedMeta,
        isRevoked.isAcceptableOrUnknown(data['is_revoked']!, _isRevokedMeta),
      );
    }
    if (data.containsKey('revoked_reason')) {
      context.handle(
        _revokedReasonMeta,
        revokedReason.isAcceptableOrUnknown(
          data['revoked_reason']!,
          _revokedReasonMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, id};
  @override
  CertificatesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CertificatesTableData(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      milestone: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}milestone'],
      )!,
      issuedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}issued_at'],
      )!,
      displayName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}display_name'],
      )!,
      isRevoked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_revoked'],
      )!,
      revokedReason: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}revoked_reason'],
      ),
    );
  }

  @override
  $CertificatesTableTable createAlias(String alias) {
    return $CertificatesTableTable(attachedDatabase, alias);
  }
}

class CertificatesTableData extends DataClass
    implements Insertable<CertificatesTableData> {
  final String userId;
  final String id;
  final int milestone;
  final DateTime issuedAt;
  final String displayName;
  final bool isRevoked;
  final String? revokedReason;
  const CertificatesTableData({
    required this.userId,
    required this.id,
    required this.milestone,
    required this.issuedAt,
    required this.displayName,
    required this.isRevoked,
    this.revokedReason,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['id'] = Variable<String>(id);
    map['milestone'] = Variable<int>(milestone);
    map['issued_at'] = Variable<DateTime>(issuedAt);
    map['display_name'] = Variable<String>(displayName);
    map['is_revoked'] = Variable<bool>(isRevoked);
    if (!nullToAbsent || revokedReason != null) {
      map['revoked_reason'] = Variable<String>(revokedReason);
    }
    return map;
  }

  CertificatesTableCompanion toCompanion(bool nullToAbsent) {
    return CertificatesTableCompanion(
      userId: Value(userId),
      id: Value(id),
      milestone: Value(milestone),
      issuedAt: Value(issuedAt),
      displayName: Value(displayName),
      isRevoked: Value(isRevoked),
      revokedReason: revokedReason == null && nullToAbsent
          ? const Value.absent()
          : Value(revokedReason),
    );
  }

  factory CertificatesTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CertificatesTableData(
      userId: serializer.fromJson<String>(json['userId']),
      id: serializer.fromJson<String>(json['id']),
      milestone: serializer.fromJson<int>(json['milestone']),
      issuedAt: serializer.fromJson<DateTime>(json['issuedAt']),
      displayName: serializer.fromJson<String>(json['displayName']),
      isRevoked: serializer.fromJson<bool>(json['isRevoked']),
      revokedReason: serializer.fromJson<String?>(json['revokedReason']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'id': serializer.toJson<String>(id),
      'milestone': serializer.toJson<int>(milestone),
      'issuedAt': serializer.toJson<DateTime>(issuedAt),
      'displayName': serializer.toJson<String>(displayName),
      'isRevoked': serializer.toJson<bool>(isRevoked),
      'revokedReason': serializer.toJson<String?>(revokedReason),
    };
  }

  CertificatesTableData copyWith({
    String? userId,
    String? id,
    int? milestone,
    DateTime? issuedAt,
    String? displayName,
    bool? isRevoked,
    Value<String?> revokedReason = const Value.absent(),
  }) => CertificatesTableData(
    userId: userId ?? this.userId,
    id: id ?? this.id,
    milestone: milestone ?? this.milestone,
    issuedAt: issuedAt ?? this.issuedAt,
    displayName: displayName ?? this.displayName,
    isRevoked: isRevoked ?? this.isRevoked,
    revokedReason: revokedReason.present
        ? revokedReason.value
        : this.revokedReason,
  );
  CertificatesTableData copyWithCompanion(CertificatesTableCompanion data) {
    return CertificatesTableData(
      userId: data.userId.present ? data.userId.value : this.userId,
      id: data.id.present ? data.id.value : this.id,
      milestone: data.milestone.present ? data.milestone.value : this.milestone,
      issuedAt: data.issuedAt.present ? data.issuedAt.value : this.issuedAt,
      displayName: data.displayName.present
          ? data.displayName.value
          : this.displayName,
      isRevoked: data.isRevoked.present ? data.isRevoked.value : this.isRevoked,
      revokedReason: data.revokedReason.present
          ? data.revokedReason.value
          : this.revokedReason,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CertificatesTableData(')
          ..write('userId: $userId, ')
          ..write('id: $id, ')
          ..write('milestone: $milestone, ')
          ..write('issuedAt: $issuedAt, ')
          ..write('displayName: $displayName, ')
          ..write('isRevoked: $isRevoked, ')
          ..write('revokedReason: $revokedReason')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    id,
    milestone,
    issuedAt,
    displayName,
    isRevoked,
    revokedReason,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CertificatesTableData &&
          other.userId == this.userId &&
          other.id == this.id &&
          other.milestone == this.milestone &&
          other.issuedAt == this.issuedAt &&
          other.displayName == this.displayName &&
          other.isRevoked == this.isRevoked &&
          other.revokedReason == this.revokedReason);
}

class CertificatesTableCompanion
    extends UpdateCompanion<CertificatesTableData> {
  final Value<String> userId;
  final Value<String> id;
  final Value<int> milestone;
  final Value<DateTime> issuedAt;
  final Value<String> displayName;
  final Value<bool> isRevoked;
  final Value<String?> revokedReason;
  final Value<int> rowid;
  const CertificatesTableCompanion({
    this.userId = const Value.absent(),
    this.id = const Value.absent(),
    this.milestone = const Value.absent(),
    this.issuedAt = const Value.absent(),
    this.displayName = const Value.absent(),
    this.isRevoked = const Value.absent(),
    this.revokedReason = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CertificatesTableCompanion.insert({
    this.userId = const Value.absent(),
    required String id,
    required int milestone,
    required DateTime issuedAt,
    required String displayName,
    this.isRevoked = const Value.absent(),
    this.revokedReason = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       milestone = Value(milestone),
       issuedAt = Value(issuedAt),
       displayName = Value(displayName);
  static Insertable<CertificatesTableData> custom({
    Expression<String>? userId,
    Expression<String>? id,
    Expression<int>? milestone,
    Expression<DateTime>? issuedAt,
    Expression<String>? displayName,
    Expression<bool>? isRevoked,
    Expression<String>? revokedReason,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (id != null) 'id': id,
      if (milestone != null) 'milestone': milestone,
      if (issuedAt != null) 'issued_at': issuedAt,
      if (displayName != null) 'display_name': displayName,
      if (isRevoked != null) 'is_revoked': isRevoked,
      if (revokedReason != null) 'revoked_reason': revokedReason,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CertificatesTableCompanion copyWith({
    Value<String>? userId,
    Value<String>? id,
    Value<int>? milestone,
    Value<DateTime>? issuedAt,
    Value<String>? displayName,
    Value<bool>? isRevoked,
    Value<String?>? revokedReason,
    Value<int>? rowid,
  }) {
    return CertificatesTableCompanion(
      userId: userId ?? this.userId,
      id: id ?? this.id,
      milestone: milestone ?? this.milestone,
      issuedAt: issuedAt ?? this.issuedAt,
      displayName: displayName ?? this.displayName,
      isRevoked: isRevoked ?? this.isRevoked,
      revokedReason: revokedReason ?? this.revokedReason,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (milestone.present) {
      map['milestone'] = Variable<int>(milestone.value);
    }
    if (issuedAt.present) {
      map['issued_at'] = Variable<DateTime>(issuedAt.value);
    }
    if (displayName.present) {
      map['display_name'] = Variable<String>(displayName.value);
    }
    if (isRevoked.present) {
      map['is_revoked'] = Variable<bool>(isRevoked.value);
    }
    if (revokedReason.present) {
      map['revoked_reason'] = Variable<String>(revokedReason.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CertificatesTableCompanion(')
          ..write('userId: $userId, ')
          ..write('id: $id, ')
          ..write('milestone: $milestone, ')
          ..write('issuedAt: $issuedAt, ')
          ..write('displayName: $displayName, ')
          ..write('isRevoked: $isRevoked, ')
          ..write('revokedReason: $revokedReason, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UsersTableTable usersTable = $UsersTableTable(this);
  late final $LearnerProfilesTableTable learnerProfilesTable =
      $LearnerProfilesTableTable(this);
  late final $ActiveSessionsTableTable activeSessionsTable =
      $ActiveSessionsTableTable(this);
  late final $AuditLogsTableTable auditLogsTable = $AuditLogsTableTable(this);
  late final $AppConfigsTableTable appConfigsTable = $AppConfigsTableTable(
    this,
  );
  late final $LevelConfigsTableTable levelConfigsTable =
      $LevelConfigsTableTable(this);
  late final $WordsTableTable wordsTable = $WordsTableTable(this);
  late final $WordProgressTableTable wordProgressTable =
      $WordProgressTableTable(this);
  late final $UserProfileTableTable userProfileTable = $UserProfileTableTable(
    this,
  );
  late final $CreditLedgerTableTable creditLedgerTable =
      $CreditLedgerTableTable(this);
  late final $DailyActivityTableTable dailyActivityTable =
      $DailyActivityTableTable(this);
  late final $StreakStateTableTable streakStateTable = $StreakStateTableTable(
    this,
  );
  late final $CertificatesTableTable certificatesTable =
      $CertificatesTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    usersTable,
    learnerProfilesTable,
    activeSessionsTable,
    auditLogsTable,
    appConfigsTable,
    levelConfigsTable,
    wordsTable,
    wordProgressTable,
    userProfileTable,
    creditLedgerTable,
    dailyActivityTable,
    streakStateTable,
    certificatesTable,
  ];
}

typedef $$UsersTableTableCreateCompanionBuilder =
    UsersTableCompanion Function({
      required String userId,
      required String displayName,
      required String email,
      required String passwordHash,
      Value<String> role,
      Value<String> timezone,
      Value<String> status,
      required DateTime createdAt,
      Value<DateTime?> lastLoginAt,
      Value<String?> createdBy,
      Value<int> rowid,
    });
typedef $$UsersTableTableUpdateCompanionBuilder =
    UsersTableCompanion Function({
      Value<String> userId,
      Value<String> displayName,
      Value<String> email,
      Value<String> passwordHash,
      Value<String> role,
      Value<String> timezone,
      Value<String> status,
      Value<DateTime> createdAt,
      Value<DateTime?> lastLoginAt,
      Value<String?> createdBy,
      Value<int> rowid,
    });

class $$UsersTableTableFilterComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastLoginAt => $composableBuilder(
    column: $table.lastLoginAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UsersTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get email => $composableBuilder(
    column: $table.email,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get timezone => $composableBuilder(
    column: $table.timezone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastLoginAt => $composableBuilder(
    column: $table.lastLoginAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UsersTableTable> {
  $$UsersTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<String> get email =>
      $composableBuilder(column: $table.email, builder: (column) => column);

  GeneratedColumn<String> get passwordHash => $composableBuilder(
    column: $table.passwordHash,
    builder: (column) => column,
  );

  GeneratedColumn<String> get role =>
      $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get timezone =>
      $composableBuilder(column: $table.timezone, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastLoginAt => $composableBuilder(
    column: $table.lastLoginAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);
}

class $$UsersTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UsersTableTable,
          UsersTableData,
          $$UsersTableTableFilterComposer,
          $$UsersTableTableOrderingComposer,
          $$UsersTableTableAnnotationComposer,
          $$UsersTableTableCreateCompanionBuilder,
          $$UsersTableTableUpdateCompanionBuilder,
          (
            UsersTableData,
            BaseReferences<_$AppDatabase, $UsersTableTable, UsersTableData>,
          ),
          UsersTableData,
          PrefetchHooks Function()
        > {
  $$UsersTableTableTableManager(_$AppDatabase db, $UsersTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UsersTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UsersTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UsersTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<String> email = const Value.absent(),
                Value<String> passwordHash = const Value.absent(),
                Value<String> role = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime?> lastLoginAt = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersTableCompanion(
                userId: userId,
                displayName: displayName,
                email: email,
                passwordHash: passwordHash,
                role: role,
                timezone: timezone,
                status: status,
                createdAt: createdAt,
                lastLoginAt: lastLoginAt,
                createdBy: createdBy,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String displayName,
                required String email,
                required String passwordHash,
                Value<String> role = const Value.absent(),
                Value<String> timezone = const Value.absent(),
                Value<String> status = const Value.absent(),
                required DateTime createdAt,
                Value<DateTime?> lastLoginAt = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersTableCompanion.insert(
                userId: userId,
                displayName: displayName,
                email: email,
                passwordHash: passwordHash,
                role: role,
                timezone: timezone,
                status: status,
                createdAt: createdAt,
                lastLoginAt: lastLoginAt,
                createdBy: createdBy,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsersTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UsersTableTable,
      UsersTableData,
      $$UsersTableTableFilterComposer,
      $$UsersTableTableOrderingComposer,
      $$UsersTableTableAnnotationComposer,
      $$UsersTableTableCreateCompanionBuilder,
      $$UsersTableTableUpdateCompanionBuilder,
      (
        UsersTableData,
        BaseReferences<_$AppDatabase, $UsersTableTable, UsersTableData>,
      ),
      UsersTableData,
      PrefetchHooks Function()
    >;
typedef $$LearnerProfilesTableTableCreateCompanionBuilder =
    LearnerProfilesTableCompanion Function({
      required String userId,
      Value<int> currentLevel,
      Value<int> creditBalance,
      Value<int> uniqueCorrect,
      Value<int> streakCount,
      Value<bool> isNameLocked,
      Value<int> reminderHour,
      Value<int> reminderMinute,
      Value<bool> soundEnabled,
      Value<bool> hapticsEnabled,
      Value<bool> isDarkMode,
      Value<String> locale,
      Value<String?> avatarPath,
      Value<int> rowid,
    });
typedef $$LearnerProfilesTableTableUpdateCompanionBuilder =
    LearnerProfilesTableCompanion Function({
      Value<String> userId,
      Value<int> currentLevel,
      Value<int> creditBalance,
      Value<int> uniqueCorrect,
      Value<int> streakCount,
      Value<bool> isNameLocked,
      Value<int> reminderHour,
      Value<int> reminderMinute,
      Value<bool> soundEnabled,
      Value<bool> hapticsEnabled,
      Value<bool> isDarkMode,
      Value<String> locale,
      Value<String?> avatarPath,
      Value<int> rowid,
    });

class $$LearnerProfilesTableTableFilterComposer
    extends Composer<_$AppDatabase, $LearnerProfilesTableTable> {
  $$LearnerProfilesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentLevel => $composableBuilder(
    column: $table.currentLevel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditBalance => $composableBuilder(
    column: $table.creditBalance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get uniqueCorrect => $composableBuilder(
    column: $table.uniqueCorrect,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get streakCount => $composableBuilder(
    column: $table.streakCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isNameLocked => $composableBuilder(
    column: $table.isNameLocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDarkMode => $composableBuilder(
    column: $table.isDarkMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LearnerProfilesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $LearnerProfilesTableTable> {
  $$LearnerProfilesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentLevel => $composableBuilder(
    column: $table.currentLevel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditBalance => $composableBuilder(
    column: $table.creditBalance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get uniqueCorrect => $composableBuilder(
    column: $table.uniqueCorrect,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get streakCount => $composableBuilder(
    column: $table.streakCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isNameLocked => $composableBuilder(
    column: $table.isNameLocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDarkMode => $composableBuilder(
    column: $table.isDarkMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LearnerProfilesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $LearnerProfilesTableTable> {
  $$LearnerProfilesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get currentLevel => $composableBuilder(
    column: $table.currentLevel,
    builder: (column) => column,
  );

  GeneratedColumn<int> get creditBalance => $composableBuilder(
    column: $table.creditBalance,
    builder: (column) => column,
  );

  GeneratedColumn<int> get uniqueCorrect => $composableBuilder(
    column: $table.uniqueCorrect,
    builder: (column) => column,
  );

  GeneratedColumn<int> get streakCount => $composableBuilder(
    column: $table.streakCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isNameLocked => $composableBuilder(
    column: $table.isNameLocked,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDarkMode => $composableBuilder(
    column: $table.isDarkMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get locale =>
      $composableBuilder(column: $table.locale, builder: (column) => column);

  GeneratedColumn<String> get avatarPath => $composableBuilder(
    column: $table.avatarPath,
    builder: (column) => column,
  );
}

class $$LearnerProfilesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LearnerProfilesTableTable,
          LearnerProfilesTableData,
          $$LearnerProfilesTableTableFilterComposer,
          $$LearnerProfilesTableTableOrderingComposer,
          $$LearnerProfilesTableTableAnnotationComposer,
          $$LearnerProfilesTableTableCreateCompanionBuilder,
          $$LearnerProfilesTableTableUpdateCompanionBuilder,
          (
            LearnerProfilesTableData,
            BaseReferences<
              _$AppDatabase,
              $LearnerProfilesTableTable,
              LearnerProfilesTableData
            >,
          ),
          LearnerProfilesTableData,
          PrefetchHooks Function()
        > {
  $$LearnerProfilesTableTableTableManager(
    _$AppDatabase db,
    $LearnerProfilesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LearnerProfilesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LearnerProfilesTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$LearnerProfilesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<int> currentLevel = const Value.absent(),
                Value<int> creditBalance = const Value.absent(),
                Value<int> uniqueCorrect = const Value.absent(),
                Value<int> streakCount = const Value.absent(),
                Value<bool> isNameLocked = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
                Value<bool> soundEnabled = const Value.absent(),
                Value<bool> hapticsEnabled = const Value.absent(),
                Value<bool> isDarkMode = const Value.absent(),
                Value<String> locale = const Value.absent(),
                Value<String?> avatarPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LearnerProfilesTableCompanion(
                userId: userId,
                currentLevel: currentLevel,
                creditBalance: creditBalance,
                uniqueCorrect: uniqueCorrect,
                streakCount: streakCount,
                isNameLocked: isNameLocked,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                soundEnabled: soundEnabled,
                hapticsEnabled: hapticsEnabled,
                isDarkMode: isDarkMode,
                locale: locale,
                avatarPath: avatarPath,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                Value<int> currentLevel = const Value.absent(),
                Value<int> creditBalance = const Value.absent(),
                Value<int> uniqueCorrect = const Value.absent(),
                Value<int> streakCount = const Value.absent(),
                Value<bool> isNameLocked = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
                Value<bool> soundEnabled = const Value.absent(),
                Value<bool> hapticsEnabled = const Value.absent(),
                Value<bool> isDarkMode = const Value.absent(),
                Value<String> locale = const Value.absent(),
                Value<String?> avatarPath = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LearnerProfilesTableCompanion.insert(
                userId: userId,
                currentLevel: currentLevel,
                creditBalance: creditBalance,
                uniqueCorrect: uniqueCorrect,
                streakCount: streakCount,
                isNameLocked: isNameLocked,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                soundEnabled: soundEnabled,
                hapticsEnabled: hapticsEnabled,
                isDarkMode: isDarkMode,
                locale: locale,
                avatarPath: avatarPath,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LearnerProfilesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LearnerProfilesTableTable,
      LearnerProfilesTableData,
      $$LearnerProfilesTableTableFilterComposer,
      $$LearnerProfilesTableTableOrderingComposer,
      $$LearnerProfilesTableTableAnnotationComposer,
      $$LearnerProfilesTableTableCreateCompanionBuilder,
      $$LearnerProfilesTableTableUpdateCompanionBuilder,
      (
        LearnerProfilesTableData,
        BaseReferences<
          _$AppDatabase,
          $LearnerProfilesTableTable,
          LearnerProfilesTableData
        >,
      ),
      LearnerProfilesTableData,
      PrefetchHooks Function()
    >;
typedef $$ActiveSessionsTableTableCreateCompanionBuilder =
    ActiveSessionsTableCompanion Function({
      Value<int> id,
      required String userId,
      required DateTime createdAt,
    });
typedef $$ActiveSessionsTableTableUpdateCompanionBuilder =
    ActiveSessionsTableCompanion Function({
      Value<int> id,
      Value<String> userId,
      Value<DateTime> createdAt,
    });

class $$ActiveSessionsTableTableFilterComposer
    extends Composer<_$AppDatabase, $ActiveSessionsTableTable> {
  $$ActiveSessionsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ActiveSessionsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ActiveSessionsTableTable> {
  $$ActiveSessionsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ActiveSessionsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ActiveSessionsTableTable> {
  $$ActiveSessionsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$ActiveSessionsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ActiveSessionsTableTable,
          ActiveSessionsTableData,
          $$ActiveSessionsTableTableFilterComposer,
          $$ActiveSessionsTableTableOrderingComposer,
          $$ActiveSessionsTableTableAnnotationComposer,
          $$ActiveSessionsTableTableCreateCompanionBuilder,
          $$ActiveSessionsTableTableUpdateCompanionBuilder,
          (
            ActiveSessionsTableData,
            BaseReferences<
              _$AppDatabase,
              $ActiveSessionsTableTable,
              ActiveSessionsTableData
            >,
          ),
          ActiveSessionsTableData,
          PrefetchHooks Function()
        > {
  $$ActiveSessionsTableTableTableManager(
    _$AppDatabase db,
    $ActiveSessionsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ActiveSessionsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ActiveSessionsTableTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ActiveSessionsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => ActiveSessionsTableCompanion(
                id: id,
                userId: userId,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String userId,
                required DateTime createdAt,
              }) => ActiveSessionsTableCompanion.insert(
                id: id,
                userId: userId,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ActiveSessionsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ActiveSessionsTableTable,
      ActiveSessionsTableData,
      $$ActiveSessionsTableTableFilterComposer,
      $$ActiveSessionsTableTableOrderingComposer,
      $$ActiveSessionsTableTableAnnotationComposer,
      $$ActiveSessionsTableTableCreateCompanionBuilder,
      $$ActiveSessionsTableTableUpdateCompanionBuilder,
      (
        ActiveSessionsTableData,
        BaseReferences<
          _$AppDatabase,
          $ActiveSessionsTableTable,
          ActiveSessionsTableData
        >,
      ),
      ActiveSessionsTableData,
      PrefetchHooks Function()
    >;
typedef $$AuditLogsTableTableCreateCompanionBuilder =
    AuditLogsTableCompanion Function({
      Value<int> logId,
      required String userId,
      required String actionType,
      required String targetTable,
      required String targetId,
      Value<String?> details,
      required DateTime loggedAt,
    });
typedef $$AuditLogsTableTableUpdateCompanionBuilder =
    AuditLogsTableCompanion Function({
      Value<int> logId,
      Value<String> userId,
      Value<String> actionType,
      Value<String> targetTable,
      Value<String> targetId,
      Value<String?> details,
      Value<DateTime> loggedAt,
    });

class $$AuditLogsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AuditLogsTableTable> {
  $$AuditLogsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get logId => $composableBuilder(
    column: $table.logId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AuditLogsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AuditLogsTableTable> {
  $$AuditLogsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get logId => $composableBuilder(
    column: $table.logId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get targetId => $composableBuilder(
    column: $table.targetId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get details => $composableBuilder(
    column: $table.details,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get loggedAt => $composableBuilder(
    column: $table.loggedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AuditLogsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AuditLogsTableTable> {
  $$AuditLogsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get logId =>
      $composableBuilder(column: $table.logId, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get actionType => $composableBuilder(
    column: $table.actionType,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetTable => $composableBuilder(
    column: $table.targetTable,
    builder: (column) => column,
  );

  GeneratedColumn<String> get targetId =>
      $composableBuilder(column: $table.targetId, builder: (column) => column);

  GeneratedColumn<String> get details =>
      $composableBuilder(column: $table.details, builder: (column) => column);

  GeneratedColumn<DateTime> get loggedAt =>
      $composableBuilder(column: $table.loggedAt, builder: (column) => column);
}

class $$AuditLogsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AuditLogsTableTable,
          AuditLogsTableData,
          $$AuditLogsTableTableFilterComposer,
          $$AuditLogsTableTableOrderingComposer,
          $$AuditLogsTableTableAnnotationComposer,
          $$AuditLogsTableTableCreateCompanionBuilder,
          $$AuditLogsTableTableUpdateCompanionBuilder,
          (
            AuditLogsTableData,
            BaseReferences<
              _$AppDatabase,
              $AuditLogsTableTable,
              AuditLogsTableData
            >,
          ),
          AuditLogsTableData,
          PrefetchHooks Function()
        > {
  $$AuditLogsTableTableTableManager(
    _$AppDatabase db,
    $AuditLogsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AuditLogsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AuditLogsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AuditLogsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> logId = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> actionType = const Value.absent(),
                Value<String> targetTable = const Value.absent(),
                Value<String> targetId = const Value.absent(),
                Value<String?> details = const Value.absent(),
                Value<DateTime> loggedAt = const Value.absent(),
              }) => AuditLogsTableCompanion(
                logId: logId,
                userId: userId,
                actionType: actionType,
                targetTable: targetTable,
                targetId: targetId,
                details: details,
                loggedAt: loggedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> logId = const Value.absent(),
                required String userId,
                required String actionType,
                required String targetTable,
                required String targetId,
                Value<String?> details = const Value.absent(),
                required DateTime loggedAt,
              }) => AuditLogsTableCompanion.insert(
                logId: logId,
                userId: userId,
                actionType: actionType,
                targetTable: targetTable,
                targetId: targetId,
                details: details,
                loggedAt: loggedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AuditLogsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AuditLogsTableTable,
      AuditLogsTableData,
      $$AuditLogsTableTableFilterComposer,
      $$AuditLogsTableTableOrderingComposer,
      $$AuditLogsTableTableAnnotationComposer,
      $$AuditLogsTableTableCreateCompanionBuilder,
      $$AuditLogsTableTableUpdateCompanionBuilder,
      (
        AuditLogsTableData,
        BaseReferences<_$AppDatabase, $AuditLogsTableTable, AuditLogsTableData>,
      ),
      AuditLogsTableData,
      PrefetchHooks Function()
    >;
typedef $$AppConfigsTableTableCreateCompanionBuilder =
    AppConfigsTableCompanion Function({
      required String key,
      required String value,
      required DateTime updatedAt,
      Value<int> rowid,
    });
typedef $$AppConfigsTableTableUpdateCompanionBuilder =
    AppConfigsTableCompanion Function({
      Value<String> key,
      Value<String> value,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$AppConfigsTableTableFilterComposer
    extends Composer<_$AppDatabase, $AppConfigsTableTable> {
  $$AppConfigsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$AppConfigsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $AppConfigsTableTable> {
  $$AppConfigsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$AppConfigsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $AppConfigsTableTable> {
  $$AppConfigsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$AppConfigsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $AppConfigsTableTable,
          AppConfigsTableData,
          $$AppConfigsTableTableFilterComposer,
          $$AppConfigsTableTableOrderingComposer,
          $$AppConfigsTableTableAnnotationComposer,
          $$AppConfigsTableTableCreateCompanionBuilder,
          $$AppConfigsTableTableUpdateCompanionBuilder,
          (
            AppConfigsTableData,
            BaseReferences<
              _$AppDatabase,
              $AppConfigsTableTable,
              AppConfigsTableData
            >,
          ),
          AppConfigsTableData,
          PrefetchHooks Function()
        > {
  $$AppConfigsTableTableTableManager(
    _$AppDatabase db,
    $AppConfigsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$AppConfigsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$AppConfigsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$AppConfigsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> key = const Value.absent(),
                Value<String> value = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AppConfigsTableCompanion(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String key,
                required String value,
                required DateTime updatedAt,
                Value<int> rowid = const Value.absent(),
              }) => AppConfigsTableCompanion.insert(
                key: key,
                value: value,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$AppConfigsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $AppConfigsTableTable,
      AppConfigsTableData,
      $$AppConfigsTableTableFilterComposer,
      $$AppConfigsTableTableOrderingComposer,
      $$AppConfigsTableTableAnnotationComposer,
      $$AppConfigsTableTableCreateCompanionBuilder,
      $$AppConfigsTableTableUpdateCompanionBuilder,
      (
        AppConfigsTableData,
        BaseReferences<
          _$AppDatabase,
          $AppConfigsTableTable,
          AppConfigsTableData
        >,
      ),
      AppConfigsTableData,
      PrefetchHooks Function()
    >;
typedef $$LevelConfigsTableTableCreateCompanionBuilder =
    LevelConfigsTableCompanion Function({
      Value<int> level,
      required String title,
      Value<int> passPercent,
      required DateTime updatedAt,
    });
typedef $$LevelConfigsTableTableUpdateCompanionBuilder =
    LevelConfigsTableCompanion Function({
      Value<int> level,
      Value<String> title,
      Value<int> passPercent,
      Value<DateTime> updatedAt,
    });

class $$LevelConfigsTableTableFilterComposer
    extends Composer<_$AppDatabase, $LevelConfigsTableTable> {
  $$LevelConfigsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get passPercent => $composableBuilder(
    column: $table.passPercent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LevelConfigsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $LevelConfigsTableTable> {
  $$LevelConfigsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get passPercent => $composableBuilder(
    column: $table.passPercent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LevelConfigsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $LevelConfigsTableTable> {
  $$LevelConfigsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get passPercent => $composableBuilder(
    column: $table.passPercent,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$LevelConfigsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LevelConfigsTableTable,
          LevelConfigsTableData,
          $$LevelConfigsTableTableFilterComposer,
          $$LevelConfigsTableTableOrderingComposer,
          $$LevelConfigsTableTableAnnotationComposer,
          $$LevelConfigsTableTableCreateCompanionBuilder,
          $$LevelConfigsTableTableUpdateCompanionBuilder,
          (
            LevelConfigsTableData,
            BaseReferences<
              _$AppDatabase,
              $LevelConfigsTableTable,
              LevelConfigsTableData
            >,
          ),
          LevelConfigsTableData,
          PrefetchHooks Function()
        > {
  $$LevelConfigsTableTableTableManager(
    _$AppDatabase db,
    $LevelConfigsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LevelConfigsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LevelConfigsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LevelConfigsTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> level = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> passPercent = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => LevelConfigsTableCompanion(
                level: level,
                title: title,
                passPercent: passPercent,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> level = const Value.absent(),
                required String title,
                Value<int> passPercent = const Value.absent(),
                required DateTime updatedAt,
              }) => LevelConfigsTableCompanion.insert(
                level: level,
                title: title,
                passPercent: passPercent,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LevelConfigsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LevelConfigsTableTable,
      LevelConfigsTableData,
      $$LevelConfigsTableTableFilterComposer,
      $$LevelConfigsTableTableOrderingComposer,
      $$LevelConfigsTableTableAnnotationComposer,
      $$LevelConfigsTableTableCreateCompanionBuilder,
      $$LevelConfigsTableTableUpdateCompanionBuilder,
      (
        LevelConfigsTableData,
        BaseReferences<
          _$AppDatabase,
          $LevelConfigsTableTable,
          LevelConfigsTableData
        >,
      ),
      LevelConfigsTableData,
      PrefetchHooks Function()
    >;
typedef $$WordsTableTableCreateCompanionBuilder =
    WordsTableCompanion Function({
      required String id,
      required String bangla,
      required String acceptedJson,
      required int level,
      required String difficulty,
      Value<String> example,
      Value<String?> createdBy,
      Value<DateTime?> updatedAt,
      Value<bool> isActive,
      Value<int> rowid,
    });
typedef $$WordsTableTableUpdateCompanionBuilder =
    WordsTableCompanion Function({
      Value<String> id,
      Value<String> bangla,
      Value<String> acceptedJson,
      Value<int> level,
      Value<String> difficulty,
      Value<String> example,
      Value<String?> createdBy,
      Value<DateTime?> updatedAt,
      Value<bool> isActive,
      Value<int> rowid,
    });

class $$WordsTableTableFilterComposer
    extends Composer<_$AppDatabase, $WordsTableTable> {
  $$WordsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get bangla => $composableBuilder(
    column: $table.bangla,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get acceptedJson => $composableBuilder(
    column: $table.acceptedJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get example => $composableBuilder(
    column: $table.example,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WordsTableTableOrderingComposer
    extends Composer<_$AppDatabase, $WordsTableTable> {
  $$WordsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bangla => $composableBuilder(
    column: $table.bangla,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get acceptedJson => $composableBuilder(
    column: $table.acceptedJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get level => $composableBuilder(
    column: $table.level,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get example => $composableBuilder(
    column: $table.example,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdBy => $composableBuilder(
    column: $table.createdBy,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WordsTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $WordsTableTable> {
  $$WordsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get bangla =>
      $composableBuilder(column: $table.bangla, builder: (column) => column);

  GeneratedColumn<String> get acceptedJson => $composableBuilder(
    column: $table.acceptedJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get level =>
      $composableBuilder(column: $table.level, builder: (column) => column);

  GeneratedColumn<String> get difficulty => $composableBuilder(
    column: $table.difficulty,
    builder: (column) => column,
  );

  GeneratedColumn<String> get example =>
      $composableBuilder(column: $table.example, builder: (column) => column);

  GeneratedColumn<String> get createdBy =>
      $composableBuilder(column: $table.createdBy, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);
}

class $$WordsTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WordsTableTable,
          WordsTableData,
          $$WordsTableTableFilterComposer,
          $$WordsTableTableOrderingComposer,
          $$WordsTableTableAnnotationComposer,
          $$WordsTableTableCreateCompanionBuilder,
          $$WordsTableTableUpdateCompanionBuilder,
          (
            WordsTableData,
            BaseReferences<_$AppDatabase, $WordsTableTable, WordsTableData>,
          ),
          WordsTableData,
          PrefetchHooks Function()
        > {
  $$WordsTableTableTableManager(_$AppDatabase db, $WordsTableTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WordsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WordsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> bangla = const Value.absent(),
                Value<String> acceptedJson = const Value.absent(),
                Value<int> level = const Value.absent(),
                Value<String> difficulty = const Value.absent(),
                Value<String> example = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WordsTableCompanion(
                id: id,
                bangla: bangla,
                acceptedJson: acceptedJson,
                level: level,
                difficulty: difficulty,
                example: example,
                createdBy: createdBy,
                updatedAt: updatedAt,
                isActive: isActive,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String bangla,
                required String acceptedJson,
                required int level,
                required String difficulty,
                Value<String> example = const Value.absent(),
                Value<String?> createdBy = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WordsTableCompanion.insert(
                id: id,
                bangla: bangla,
                acceptedJson: acceptedJson,
                level: level,
                difficulty: difficulty,
                example: example,
                createdBy: createdBy,
                updatedAt: updatedAt,
                isActive: isActive,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WordsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WordsTableTable,
      WordsTableData,
      $$WordsTableTableFilterComposer,
      $$WordsTableTableOrderingComposer,
      $$WordsTableTableAnnotationComposer,
      $$WordsTableTableCreateCompanionBuilder,
      $$WordsTableTableUpdateCompanionBuilder,
      (
        WordsTableData,
        BaseReferences<_$AppDatabase, $WordsTableTable, WordsTableData>,
      ),
      WordsTableData,
      PrefetchHooks Function()
    >;
typedef $$WordProgressTableTableCreateCompanionBuilder =
    WordProgressTableCompanion Function({
      Value<String> userId,
      required String wordId,
      Value<String> status,
      Value<int> attempts,
      Value<int> missCount,
      Value<DateTime?> lastAttemptAt,
      Value<DateTime?> nextReviewAt,
      Value<bool> isPaid,
      Value<int> rowid,
    });
typedef $$WordProgressTableTableUpdateCompanionBuilder =
    WordProgressTableCompanion Function({
      Value<String> userId,
      Value<String> wordId,
      Value<String> status,
      Value<int> attempts,
      Value<int> missCount,
      Value<DateTime?> lastAttemptAt,
      Value<DateTime?> nextReviewAt,
      Value<bool> isPaid,
      Value<int> rowid,
    });

class $$WordProgressTableTableFilterComposer
    extends Composer<_$AppDatabase, $WordProgressTableTable> {
  $$WordProgressTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get wordId => $composableBuilder(
    column: $table.wordId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get missCount => $composableBuilder(
    column: $table.missCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isPaid => $composableBuilder(
    column: $table.isPaid,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WordProgressTableTableOrderingComposer
    extends Composer<_$AppDatabase, $WordProgressTableTable> {
  $$WordProgressTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get wordId => $composableBuilder(
    column: $table.wordId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get missCount => $composableBuilder(
    column: $table.missCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isPaid => $composableBuilder(
    column: $table.isPaid,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WordProgressTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $WordProgressTableTable> {
  $$WordProgressTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get wordId =>
      $composableBuilder(column: $table.wordId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<int> get missCount =>
      $composableBuilder(column: $table.missCount, builder: (column) => column);

  GeneratedColumn<DateTime> get lastAttemptAt => $composableBuilder(
    column: $table.lastAttemptAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get nextReviewAt => $composableBuilder(
    column: $table.nextReviewAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isPaid =>
      $composableBuilder(column: $table.isPaid, builder: (column) => column);
}

class $$WordProgressTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WordProgressTableTable,
          WordProgressTableData,
          $$WordProgressTableTableFilterComposer,
          $$WordProgressTableTableOrderingComposer,
          $$WordProgressTableTableAnnotationComposer,
          $$WordProgressTableTableCreateCompanionBuilder,
          $$WordProgressTableTableUpdateCompanionBuilder,
          (
            WordProgressTableData,
            BaseReferences<
              _$AppDatabase,
              $WordProgressTableTable,
              WordProgressTableData
            >,
          ),
          WordProgressTableData,
          PrefetchHooks Function()
        > {
  $$WordProgressTableTableTableManager(
    _$AppDatabase db,
    $WordProgressTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WordProgressTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WordProgressTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WordProgressTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> wordId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<int> missCount = const Value.absent(),
                Value<DateTime?> lastAttemptAt = const Value.absent(),
                Value<DateTime?> nextReviewAt = const Value.absent(),
                Value<bool> isPaid = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WordProgressTableCompanion(
                userId: userId,
                wordId: wordId,
                status: status,
                attempts: attempts,
                missCount: missCount,
                lastAttemptAt: lastAttemptAt,
                nextReviewAt: nextReviewAt,
                isPaid: isPaid,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                required String wordId,
                Value<String> status = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<int> missCount = const Value.absent(),
                Value<DateTime?> lastAttemptAt = const Value.absent(),
                Value<DateTime?> nextReviewAt = const Value.absent(),
                Value<bool> isPaid = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WordProgressTableCompanion.insert(
                userId: userId,
                wordId: wordId,
                status: status,
                attempts: attempts,
                missCount: missCount,
                lastAttemptAt: lastAttemptAt,
                nextReviewAt: nextReviewAt,
                isPaid: isPaid,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WordProgressTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WordProgressTableTable,
      WordProgressTableData,
      $$WordProgressTableTableFilterComposer,
      $$WordProgressTableTableOrderingComposer,
      $$WordProgressTableTableAnnotationComposer,
      $$WordProgressTableTableCreateCompanionBuilder,
      $$WordProgressTableTableUpdateCompanionBuilder,
      (
        WordProgressTableData,
        BaseReferences<
          _$AppDatabase,
          $WordProgressTableTable,
          WordProgressTableData
        >,
      ),
      WordProgressTableData,
      PrefetchHooks Function()
    >;
typedef $$UserProfileTableTableCreateCompanionBuilder =
    UserProfileTableCompanion Function({
      Value<int> id,
      Value<String> displayName,
      Value<bool> isNameLocked,
      Value<bool> hasCompletedOnboarding,
      Value<int> reminderHour,
      Value<int> reminderMinute,
      Value<bool> soundEnabled,
      Value<bool> hapticsEnabled,
      Value<bool> isDarkMode,
      Value<String> locale,
      Value<int> creditBalance,
    });
typedef $$UserProfileTableTableUpdateCompanionBuilder =
    UserProfileTableCompanion Function({
      Value<int> id,
      Value<String> displayName,
      Value<bool> isNameLocked,
      Value<bool> hasCompletedOnboarding,
      Value<int> reminderHour,
      Value<int> reminderMinute,
      Value<bool> soundEnabled,
      Value<bool> hapticsEnabled,
      Value<bool> isDarkMode,
      Value<String> locale,
      Value<int> creditBalance,
    });

class $$UserProfileTableTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isNameLocked => $composableBuilder(
    column: $table.isNameLocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isDarkMode => $composableBuilder(
    column: $table.isDarkMode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get creditBalance => $composableBuilder(
    column: $table.creditBalance,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfileTableTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isNameLocked => $composableBuilder(
    column: $table.isNameLocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isDarkMode => $composableBuilder(
    column: $table.isDarkMode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get locale => $composableBuilder(
    column: $table.locale,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get creditBalance => $composableBuilder(
    column: $table.creditBalance,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfileTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfileTableTable> {
  $$UserProfileTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isNameLocked => $composableBuilder(
    column: $table.isNameLocked,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hasCompletedOnboarding => $composableBuilder(
    column: $table.hasCompletedOnboarding,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderHour => $composableBuilder(
    column: $table.reminderHour,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reminderMinute => $composableBuilder(
    column: $table.reminderMinute,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get soundEnabled => $composableBuilder(
    column: $table.soundEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get hapticsEnabled => $composableBuilder(
    column: $table.hapticsEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isDarkMode => $composableBuilder(
    column: $table.isDarkMode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get locale =>
      $composableBuilder(column: $table.locale, builder: (column) => column);

  GeneratedColumn<int> get creditBalance => $composableBuilder(
    column: $table.creditBalance,
    builder: (column) => column,
  );
}

class $$UserProfileTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfileTableTable,
          UserProfileTableData,
          $$UserProfileTableTableFilterComposer,
          $$UserProfileTableTableOrderingComposer,
          $$UserProfileTableTableAnnotationComposer,
          $$UserProfileTableTableCreateCompanionBuilder,
          $$UserProfileTableTableUpdateCompanionBuilder,
          (
            UserProfileTableData,
            BaseReferences<
              _$AppDatabase,
              $UserProfileTableTable,
              UserProfileTableData
            >,
          ),
          UserProfileTableData,
          PrefetchHooks Function()
        > {
  $$UserProfileTableTableTableManager(
    _$AppDatabase db,
    $UserProfileTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfileTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfileTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfileTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<bool> isNameLocked = const Value.absent(),
                Value<bool> hasCompletedOnboarding = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
                Value<bool> soundEnabled = const Value.absent(),
                Value<bool> hapticsEnabled = const Value.absent(),
                Value<bool> isDarkMode = const Value.absent(),
                Value<String> locale = const Value.absent(),
                Value<int> creditBalance = const Value.absent(),
              }) => UserProfileTableCompanion(
                id: id,
                displayName: displayName,
                isNameLocked: isNameLocked,
                hasCompletedOnboarding: hasCompletedOnboarding,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                soundEnabled: soundEnabled,
                hapticsEnabled: hapticsEnabled,
                isDarkMode: isDarkMode,
                locale: locale,
                creditBalance: creditBalance,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<bool> isNameLocked = const Value.absent(),
                Value<bool> hasCompletedOnboarding = const Value.absent(),
                Value<int> reminderHour = const Value.absent(),
                Value<int> reminderMinute = const Value.absent(),
                Value<bool> soundEnabled = const Value.absent(),
                Value<bool> hapticsEnabled = const Value.absent(),
                Value<bool> isDarkMode = const Value.absent(),
                Value<String> locale = const Value.absent(),
                Value<int> creditBalance = const Value.absent(),
              }) => UserProfileTableCompanion.insert(
                id: id,
                displayName: displayName,
                isNameLocked: isNameLocked,
                hasCompletedOnboarding: hasCompletedOnboarding,
                reminderHour: reminderHour,
                reminderMinute: reminderMinute,
                soundEnabled: soundEnabled,
                hapticsEnabled: hapticsEnabled,
                isDarkMode: isDarkMode,
                locale: locale,
                creditBalance: creditBalance,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfileTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfileTableTable,
      UserProfileTableData,
      $$UserProfileTableTableFilterComposer,
      $$UserProfileTableTableOrderingComposer,
      $$UserProfileTableTableAnnotationComposer,
      $$UserProfileTableTableCreateCompanionBuilder,
      $$UserProfileTableTableUpdateCompanionBuilder,
      (
        UserProfileTableData,
        BaseReferences<
          _$AppDatabase,
          $UserProfileTableTable,
          UserProfileTableData
        >,
      ),
      UserProfileTableData,
      PrefetchHooks Function()
    >;
typedef $$CreditLedgerTableTableCreateCompanionBuilder =
    CreditLedgerTableCompanion Function({
      Value<int> id,
      Value<String> userId,
      required int delta,
      required String type,
      Value<String> refId,
      required int balanceAfter,
      required DateTime createdAt,
    });
typedef $$CreditLedgerTableTableUpdateCompanionBuilder =
    CreditLedgerTableCompanion Function({
      Value<int> id,
      Value<String> userId,
      Value<int> delta,
      Value<String> type,
      Value<String> refId,
      Value<int> balanceAfter,
      Value<DateTime> createdAt,
    });

class $$CreditLedgerTableTableFilterComposer
    extends Composer<_$AppDatabase, $CreditLedgerTableTable> {
  $$CreditLedgerTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get delta => $composableBuilder(
    column: $table.delta,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CreditLedgerTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CreditLedgerTableTable> {
  $$CreditLedgerTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get delta => $composableBuilder(
    column: $table.delta,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get refId => $composableBuilder(
    column: $table.refId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CreditLedgerTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CreditLedgerTableTable> {
  $$CreditLedgerTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get delta =>
      $composableBuilder(column: $table.delta, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get refId =>
      $composableBuilder(column: $table.refId, builder: (column) => column);

  GeneratedColumn<int> get balanceAfter => $composableBuilder(
    column: $table.balanceAfter,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);
}

class $$CreditLedgerTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CreditLedgerTableTable,
          CreditLedgerTableData,
          $$CreditLedgerTableTableFilterComposer,
          $$CreditLedgerTableTableOrderingComposer,
          $$CreditLedgerTableTableAnnotationComposer,
          $$CreditLedgerTableTableCreateCompanionBuilder,
          $$CreditLedgerTableTableUpdateCompanionBuilder,
          (
            CreditLedgerTableData,
            BaseReferences<
              _$AppDatabase,
              $CreditLedgerTableTable,
              CreditLedgerTableData
            >,
          ),
          CreditLedgerTableData,
          PrefetchHooks Function()
        > {
  $$CreditLedgerTableTableTableManager(
    _$AppDatabase db,
    $CreditLedgerTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CreditLedgerTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CreditLedgerTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CreditLedgerTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<int> delta = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> refId = const Value.absent(),
                Value<int> balanceAfter = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
              }) => CreditLedgerTableCompanion(
                id: id,
                userId: userId,
                delta: delta,
                type: type,
                refId: refId,
                balanceAfter: balanceAfter,
                createdAt: createdAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> userId = const Value.absent(),
                required int delta,
                required String type,
                Value<String> refId = const Value.absent(),
                required int balanceAfter,
                required DateTime createdAt,
              }) => CreditLedgerTableCompanion.insert(
                id: id,
                userId: userId,
                delta: delta,
                type: type,
                refId: refId,
                balanceAfter: balanceAfter,
                createdAt: createdAt,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CreditLedgerTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CreditLedgerTableTable,
      CreditLedgerTableData,
      $$CreditLedgerTableTableFilterComposer,
      $$CreditLedgerTableTableOrderingComposer,
      $$CreditLedgerTableTableAnnotationComposer,
      $$CreditLedgerTableTableCreateCompanionBuilder,
      $$CreditLedgerTableTableUpdateCompanionBuilder,
      (
        CreditLedgerTableData,
        BaseReferences<
          _$AppDatabase,
          $CreditLedgerTableTable,
          CreditLedgerTableData
        >,
      ),
      CreditLedgerTableData,
      PrefetchHooks Function()
    >;
typedef $$DailyActivityTableTableCreateCompanionBuilder =
    DailyActivityTableCompanion Function({
      Value<String> userId,
      required String dateStr,
      Value<String> wordsAttemptedJson,
      Value<int> count,
      Value<bool> isActive,
      required DateTime lastAttemptTimestamp,
      Value<int> rowid,
    });
typedef $$DailyActivityTableTableUpdateCompanionBuilder =
    DailyActivityTableCompanion Function({
      Value<String> userId,
      Value<String> dateStr,
      Value<String> wordsAttemptedJson,
      Value<int> count,
      Value<bool> isActive,
      Value<DateTime> lastAttemptTimestamp,
      Value<int> rowid,
    });

class $$DailyActivityTableTableFilterComposer
    extends Composer<_$AppDatabase, $DailyActivityTableTable> {
  $$DailyActivityTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dateStr => $composableBuilder(
    column: $table.dateStr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get wordsAttemptedJson => $composableBuilder(
    column: $table.wordsAttemptedJson,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastAttemptTimestamp => $composableBuilder(
    column: $table.lastAttemptTimestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$DailyActivityTableTableOrderingComposer
    extends Composer<_$AppDatabase, $DailyActivityTableTable> {
  $$DailyActivityTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dateStr => $composableBuilder(
    column: $table.dateStr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get wordsAttemptedJson => $composableBuilder(
    column: $table.wordsAttemptedJson,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get count => $composableBuilder(
    column: $table.count,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isActive => $composableBuilder(
    column: $table.isActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastAttemptTimestamp => $composableBuilder(
    column: $table.lastAttemptTimestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$DailyActivityTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $DailyActivityTableTable> {
  $$DailyActivityTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get dateStr =>
      $composableBuilder(column: $table.dateStr, builder: (column) => column);

  GeneratedColumn<String> get wordsAttemptedJson => $composableBuilder(
    column: $table.wordsAttemptedJson,
    builder: (column) => column,
  );

  GeneratedColumn<int> get count =>
      $composableBuilder(column: $table.count, builder: (column) => column);

  GeneratedColumn<bool> get isActive =>
      $composableBuilder(column: $table.isActive, builder: (column) => column);

  GeneratedColumn<DateTime> get lastAttemptTimestamp => $composableBuilder(
    column: $table.lastAttemptTimestamp,
    builder: (column) => column,
  );
}

class $$DailyActivityTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $DailyActivityTableTable,
          DailyActivityTableData,
          $$DailyActivityTableTableFilterComposer,
          $$DailyActivityTableTableOrderingComposer,
          $$DailyActivityTableTableAnnotationComposer,
          $$DailyActivityTableTableCreateCompanionBuilder,
          $$DailyActivityTableTableUpdateCompanionBuilder,
          (
            DailyActivityTableData,
            BaseReferences<
              _$AppDatabase,
              $DailyActivityTableTable,
              DailyActivityTableData
            >,
          ),
          DailyActivityTableData,
          PrefetchHooks Function()
        > {
  $$DailyActivityTableTableTableManager(
    _$AppDatabase db,
    $DailyActivityTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$DailyActivityTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$DailyActivityTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$DailyActivityTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> dateStr = const Value.absent(),
                Value<String> wordsAttemptedJson = const Value.absent(),
                Value<int> count = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                Value<DateTime> lastAttemptTimestamp = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DailyActivityTableCompanion(
                userId: userId,
                dateStr: dateStr,
                wordsAttemptedJson: wordsAttemptedJson,
                count: count,
                isActive: isActive,
                lastAttemptTimestamp: lastAttemptTimestamp,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                required String dateStr,
                Value<String> wordsAttemptedJson = const Value.absent(),
                Value<int> count = const Value.absent(),
                Value<bool> isActive = const Value.absent(),
                required DateTime lastAttemptTimestamp,
                Value<int> rowid = const Value.absent(),
              }) => DailyActivityTableCompanion.insert(
                userId: userId,
                dateStr: dateStr,
                wordsAttemptedJson: wordsAttemptedJson,
                count: count,
                isActive: isActive,
                lastAttemptTimestamp: lastAttemptTimestamp,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$DailyActivityTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $DailyActivityTableTable,
      DailyActivityTableData,
      $$DailyActivityTableTableFilterComposer,
      $$DailyActivityTableTableOrderingComposer,
      $$DailyActivityTableTableAnnotationComposer,
      $$DailyActivityTableTableCreateCompanionBuilder,
      $$DailyActivityTableTableUpdateCompanionBuilder,
      (
        DailyActivityTableData,
        BaseReferences<
          _$AppDatabase,
          $DailyActivityTableTable,
          DailyActivityTableData
        >,
      ),
      DailyActivityTableData,
      PrefetchHooks Function()
    >;
typedef $$StreakStateTableTableCreateCompanionBuilder =
    StreakStateTableCompanion Function({
      Value<String> userId,
      Value<int> id,
      Value<int> currentStreak,
      Value<String?> lastActiveDateStr,
      Value<DateTime?> lastSeenTimestamp,
      Value<int> rowid,
    });
typedef $$StreakStateTableTableUpdateCompanionBuilder =
    StreakStateTableCompanion Function({
      Value<String> userId,
      Value<int> id,
      Value<int> currentStreak,
      Value<String?> lastActiveDateStr,
      Value<DateTime?> lastSeenTimestamp,
      Value<int> rowid,
    });

class $$StreakStateTableTableFilterComposer
    extends Composer<_$AppDatabase, $StreakStateTableTable> {
  $$StreakStateTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastActiveDateStr => $composableBuilder(
    column: $table.lastActiveDateStr,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSeenTimestamp => $composableBuilder(
    column: $table.lastSeenTimestamp,
    builder: (column) => ColumnFilters(column),
  );
}

class $$StreakStateTableTableOrderingComposer
    extends Composer<_$AppDatabase, $StreakStateTableTable> {
  $$StreakStateTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastActiveDateStr => $composableBuilder(
    column: $table.lastActiveDateStr,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSeenTimestamp => $composableBuilder(
    column: $table.lastSeenTimestamp,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$StreakStateTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $StreakStateTableTable> {
  $$StreakStateTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get currentStreak => $composableBuilder(
    column: $table.currentStreak,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastActiveDateStr => $composableBuilder(
    column: $table.lastActiveDateStr,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSeenTimestamp => $composableBuilder(
    column: $table.lastSeenTimestamp,
    builder: (column) => column,
  );
}

class $$StreakStateTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $StreakStateTableTable,
          StreakStateTableData,
          $$StreakStateTableTableFilterComposer,
          $$StreakStateTableTableOrderingComposer,
          $$StreakStateTableTableAnnotationComposer,
          $$StreakStateTableTableCreateCompanionBuilder,
          $$StreakStateTableTableUpdateCompanionBuilder,
          (
            StreakStateTableData,
            BaseReferences<
              _$AppDatabase,
              $StreakStateTableTable,
              StreakStateTableData
            >,
          ),
          StreakStateTableData,
          PrefetchHooks Function()
        > {
  $$StreakStateTableTableTableManager(
    _$AppDatabase db,
    $StreakStateTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$StreakStateTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$StreakStateTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$StreakStateTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> currentStreak = const Value.absent(),
                Value<String?> lastActiveDateStr = const Value.absent(),
                Value<DateTime?> lastSeenTimestamp = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StreakStateTableCompanion(
                userId: userId,
                id: id,
                currentStreak: currentStreak,
                lastActiveDateStr: lastActiveDateStr,
                lastSeenTimestamp: lastSeenTimestamp,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<int> id = const Value.absent(),
                Value<int> currentStreak = const Value.absent(),
                Value<String?> lastActiveDateStr = const Value.absent(),
                Value<DateTime?> lastSeenTimestamp = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StreakStateTableCompanion.insert(
                userId: userId,
                id: id,
                currentStreak: currentStreak,
                lastActiveDateStr: lastActiveDateStr,
                lastSeenTimestamp: lastSeenTimestamp,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$StreakStateTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $StreakStateTableTable,
      StreakStateTableData,
      $$StreakStateTableTableFilterComposer,
      $$StreakStateTableTableOrderingComposer,
      $$StreakStateTableTableAnnotationComposer,
      $$StreakStateTableTableCreateCompanionBuilder,
      $$StreakStateTableTableUpdateCompanionBuilder,
      (
        StreakStateTableData,
        BaseReferences<
          _$AppDatabase,
          $StreakStateTableTable,
          StreakStateTableData
        >,
      ),
      StreakStateTableData,
      PrefetchHooks Function()
    >;
typedef $$CertificatesTableTableCreateCompanionBuilder =
    CertificatesTableCompanion Function({
      Value<String> userId,
      required String id,
      required int milestone,
      required DateTime issuedAt,
      required String displayName,
      Value<bool> isRevoked,
      Value<String?> revokedReason,
      Value<int> rowid,
    });
typedef $$CertificatesTableTableUpdateCompanionBuilder =
    CertificatesTableCompanion Function({
      Value<String> userId,
      Value<String> id,
      Value<int> milestone,
      Value<DateTime> issuedAt,
      Value<String> displayName,
      Value<bool> isRevoked,
      Value<String?> revokedReason,
      Value<int> rowid,
    });

class $$CertificatesTableTableFilterComposer
    extends Composer<_$AppDatabase, $CertificatesTableTable> {
  $$CertificatesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get milestone => $composableBuilder(
    column: $table.milestone,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get issuedAt => $composableBuilder(
    column: $table.issuedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isRevoked => $composableBuilder(
    column: $table.isRevoked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get revokedReason => $composableBuilder(
    column: $table.revokedReason,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CertificatesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $CertificatesTableTable> {
  $$CertificatesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get milestone => $composableBuilder(
    column: $table.milestone,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get issuedAt => $composableBuilder(
    column: $table.issuedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isRevoked => $composableBuilder(
    column: $table.isRevoked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get revokedReason => $composableBuilder(
    column: $table.revokedReason,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CertificatesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $CertificatesTableTable> {
  $$CertificatesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId =>
      $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get milestone =>
      $composableBuilder(column: $table.milestone, builder: (column) => column);

  GeneratedColumn<DateTime> get issuedAt =>
      $composableBuilder(column: $table.issuedAt, builder: (column) => column);

  GeneratedColumn<String> get displayName => $composableBuilder(
    column: $table.displayName,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isRevoked =>
      $composableBuilder(column: $table.isRevoked, builder: (column) => column);

  GeneratedColumn<String> get revokedReason => $composableBuilder(
    column: $table.revokedReason,
    builder: (column) => column,
  );
}

class $$CertificatesTableTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CertificatesTableTable,
          CertificatesTableData,
          $$CertificatesTableTableFilterComposer,
          $$CertificatesTableTableOrderingComposer,
          $$CertificatesTableTableAnnotationComposer,
          $$CertificatesTableTableCreateCompanionBuilder,
          $$CertificatesTableTableUpdateCompanionBuilder,
          (
            CertificatesTableData,
            BaseReferences<
              _$AppDatabase,
              $CertificatesTableTable,
              CertificatesTableData
            >,
          ),
          CertificatesTableData,
          PrefetchHooks Function()
        > {
  $$CertificatesTableTableTableManager(
    _$AppDatabase db,
    $CertificatesTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CertificatesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CertificatesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CertificatesTableTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> id = const Value.absent(),
                Value<int> milestone = const Value.absent(),
                Value<DateTime> issuedAt = const Value.absent(),
                Value<String> displayName = const Value.absent(),
                Value<bool> isRevoked = const Value.absent(),
                Value<String?> revokedReason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CertificatesTableCompanion(
                userId: userId,
                id: id,
                milestone: milestone,
                issuedAt: issuedAt,
                displayName: displayName,
                isRevoked: isRevoked,
                revokedReason: revokedReason,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                required String id,
                required int milestone,
                required DateTime issuedAt,
                required String displayName,
                Value<bool> isRevoked = const Value.absent(),
                Value<String?> revokedReason = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CertificatesTableCompanion.insert(
                userId: userId,
                id: id,
                milestone: milestone,
                issuedAt: issuedAt,
                displayName: displayName,
                isRevoked: isRevoked,
                revokedReason: revokedReason,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CertificatesTableTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CertificatesTableTable,
      CertificatesTableData,
      $$CertificatesTableTableFilterComposer,
      $$CertificatesTableTableOrderingComposer,
      $$CertificatesTableTableAnnotationComposer,
      $$CertificatesTableTableCreateCompanionBuilder,
      $$CertificatesTableTableUpdateCompanionBuilder,
      (
        CertificatesTableData,
        BaseReferences<
          _$AppDatabase,
          $CertificatesTableTable,
          CertificatesTableData
        >,
      ),
      CertificatesTableData,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UsersTableTableTableManager get usersTable =>
      $$UsersTableTableTableManager(_db, _db.usersTable);
  $$LearnerProfilesTableTableTableManager get learnerProfilesTable =>
      $$LearnerProfilesTableTableTableManager(_db, _db.learnerProfilesTable);
  $$ActiveSessionsTableTableTableManager get activeSessionsTable =>
      $$ActiveSessionsTableTableTableManager(_db, _db.activeSessionsTable);
  $$AuditLogsTableTableTableManager get auditLogsTable =>
      $$AuditLogsTableTableTableManager(_db, _db.auditLogsTable);
  $$AppConfigsTableTableTableManager get appConfigsTable =>
      $$AppConfigsTableTableTableManager(_db, _db.appConfigsTable);
  $$LevelConfigsTableTableTableManager get levelConfigsTable =>
      $$LevelConfigsTableTableTableManager(_db, _db.levelConfigsTable);
  $$WordsTableTableTableManager get wordsTable =>
      $$WordsTableTableTableManager(_db, _db.wordsTable);
  $$WordProgressTableTableTableManager get wordProgressTable =>
      $$WordProgressTableTableTableManager(_db, _db.wordProgressTable);
  $$UserProfileTableTableTableManager get userProfileTable =>
      $$UserProfileTableTableTableManager(_db, _db.userProfileTable);
  $$CreditLedgerTableTableTableManager get creditLedgerTable =>
      $$CreditLedgerTableTableTableManager(_db, _db.creditLedgerTable);
  $$DailyActivityTableTableTableManager get dailyActivityTable =>
      $$DailyActivityTableTableTableManager(_db, _db.dailyActivityTable);
  $$StreakStateTableTableTableManager get streakStateTable =>
      $$StreakStateTableTableTableManager(_db, _db.streakStateTable);
  $$CertificatesTableTableTableManager get certificatesTable =>
      $$CertificatesTableTableTableManager(_db, _db.certificatesTable);
}
