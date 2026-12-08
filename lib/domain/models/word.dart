class Word {
  final String id;
  final String bangla;
  final List<String> accepted;
  final int level;
  final String difficulty;
  final String example;
  final String? createdBy;
  final DateTime? updatedAt;
  final bool isActive;

  const Word({
    required this.id,
    required this.bangla,
    required this.accepted,
    required this.level,
    required this.difficulty,
    required this.example,
    this.createdBy,
    this.updatedAt,
    this.isActive = true,
  });

  factory Word.fromJson(Map<String, dynamic> json) {
    return Word(
      id: json['id'] as String,
      bangla: json['bangla'] as String,
      accepted: (json['accepted'] as List<dynamic>).map((e) => e.toString()).toList(),
      level: json['level'] as int,
      difficulty: json['difficulty'] as String,
      example: (json['example'] as String?) ?? '',
      createdBy: json['createdBy'] as String?,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt'] as String) : null,
      isActive: (json['isActive'] as bool?) ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'bangla': bangla,
      'accepted': accepted,
      'level': level,
      'difficulty': difficulty,
      'example': example,
      'createdBy': createdBy,
      'updatedAt': updatedAt?.toIso8601String(),
      'isActive': isActive,
    };
  }

  Word copyWith({
    String? id,
    String? bangla,
    List<String>? accepted,
    int? level,
    String? difficulty,
    String? example,
    String? createdBy,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return Word(
      id: id ?? this.id,
      bangla: bangla ?? this.bangla,
      accepted: accepted ?? this.accepted,
      level: level ?? this.level,
      difficulty: difficulty ?? this.difficulty,
      example: example ?? this.example,
      createdBy: createdBy ?? this.createdBy,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Word && runtimeType == other.runtimeType && id == other.id;

  @override
  int get hashCode => id.hashCode;
}
