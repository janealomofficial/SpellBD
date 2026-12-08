enum WordStatus {
  newWord,
  learning,
  mastered;

  static WordStatus fromString(String val) {
    switch (val.toLowerCase()) {
      case 'mastered':
        return WordStatus.mastered;
      case 'learning':
        return WordStatus.learning;
      case 'new':
      case 'newword':
      default:
        return WordStatus.newWord;
    }
  }

  String toDbString() {
    switch (this) {
      case WordStatus.mastered:
        return 'mastered';
      case WordStatus.learning:
        return 'learning';
      case WordStatus.newWord:
        return 'new';
    }
  }
}

class WordProgress {
  final String wordId;
  final WordStatus status;
  final int attempts;
  final int missCount;
  final DateTime? lastAttemptAt;

  const WordProgress({
    required this.wordId,
    this.status = WordStatus.newWord,
    this.attempts = 0,
    this.missCount = 0,
    this.lastAttemptAt,
  });

  WordProgress copyWith({
    String? wordId,
    WordStatus? status,
    int? attempts,
    int? missCount,
    DateTime? lastAttemptAt,
  }) {
    return WordProgress(
      wordId: wordId ?? this.wordId,
      status: status ?? this.status,
      attempts: attempts ?? this.attempts,
      missCount: missCount ?? this.missCount,
      lastAttemptAt: lastAttemptAt ?? this.lastAttemptAt,
    );
  }
}
