enum UserRole {
  learner,
  author,
  admin;

  static UserRole fromString(String role) {
    switch (role.toLowerCase()) {
      case 'author':
        return UserRole.author;
      case 'admin':
        return UserRole.admin;
      case 'learner':
      default:
        return UserRole.learner;
    }
  }

  String toDbString() => name;
}

enum UserStatus {
  active,
  disabled;

  static UserStatus fromString(String status) {
    switch (status.toLowerCase()) {
      case 'disabled':
        return UserStatus.disabled;
      case 'active':
      default:
        return UserStatus.active;
    }
  }

  String toDbString() => name;
}

class User {
  final String userId;
  final String displayName;
  final String email;
  final UserRole role;
  final String timezone;
  final UserStatus status;
  final DateTime createdAt;
  final DateTime? lastLoginAt;
  final String? createdBy;

  const User({
    required this.userId,
    required this.displayName,
    required this.email,
    required this.role,
    this.timezone = 'Asia/Dhaka',
    this.status = UserStatus.active,
    required this.createdAt,
    this.lastLoginAt,
    this.createdBy,
  });

  bool get isActive => status == UserStatus.active;
  bool get isLearner => role == UserRole.learner;
  bool get isAuthor => role == UserRole.author;
  bool get isAdmin => role == UserRole.admin;

  User copyWith({
    String? userId,
    String? displayName,
    String? email,
    UserRole? role,
    String? timezone,
    UserStatus? status,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    String? createdBy,
  }) {
    return User(
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      role: role ?? this.role,
      timezone: timezone ?? this.timezone,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      createdBy: createdBy ?? this.createdBy,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is User &&
          runtimeType == other.runtimeType &&
          userId == other.userId &&
          email == other.email;

  @override
  int get hashCode => userId.hashCode ^ email.hashCode;
}
