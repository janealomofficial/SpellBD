class LevelConfig {
  final int level;
  final String title;
  final int passPercent;
  final DateTime updatedAt;

  const LevelConfig({
    required this.level,
    required this.title,
    required this.passPercent,
    required this.updatedAt,
  });

  LevelConfig copyWith({
    int? level,
    String? title,
    int? passPercent,
    DateTime? updatedAt,
  }) {
    return LevelConfig(
      level: level ?? this.level,
      title: title ?? this.title,
      passPercent: passPercent ?? this.passPercent,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
