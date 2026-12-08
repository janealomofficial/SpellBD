import 'word.dart';

enum RoundStatus {
  playing,
  won,
  exhausted,
  skipped,
}

enum FeedbackType {
  none,
  correct,
  wrong,
  empty,
}

class RoundState {
  final Word word;
  final int attemptsRemaining;
  final RoundStatus status;
  final List<String> wrongAttempts;
  final FeedbackType feedbackType;
  final String feedbackMessage;
  final bool hintRequested;
  final bool isPaidAttempt;

  const RoundState({
    required this.word,
    this.attemptsRemaining = 3,
    this.status = RoundStatus.playing,
    this.wrongAttempts = const [],
    this.feedbackType = FeedbackType.none,
    this.feedbackMessage = '',
    this.hintRequested = false,
    this.isPaidAttempt = false,
  });

  bool get isPlaying => status == RoundStatus.playing;
  bool get isWon => status == RoundStatus.won;
  bool get isExhausted => status == RoundStatus.exhausted;
  bool get isSkipped => status == RoundStatus.skipped;

  int get attemptsUsed => 3 - attemptsRemaining;

  /// Primary accepted spelling for display upon completion/failure.
  String get primaryAcceptedSpelling =>
      word.accepted.isNotEmpty ? word.accepted.first : '';

  /// Generates the masked hint text based on current attempts used:
  /// - After attempt 1 failed (attemptsUsed >= 1): letter count (e.g., "5 letters")
  /// - After attempt 2 failed (attemptsUsed >= 2): first letter revealed (e.g., "W _ _ _ _")
  String? get currentHint {
    if (word.accepted.isEmpty) return null;
    final primary = word.accepted.first;

    if (attemptsUsed >= 2) {
      // Reveal first letter followed by underscores for remaining letters
      final buffer = StringBuffer();
      for (int i = 0; i < primary.length; i++) {
        if (i == 0) {
          buffer.write(primary[0].toUpperCase());
        } else if (primary[i] == ' ') {
          buffer.write('   ');
        } else {
          buffer.write(' _');
        }
      }
      return buffer.toString();
    } else if (attemptsUsed >= 1) {
      // Show letter count
      final letterCount = primary.replaceAll(' ', '').length;
      return '$letterCount letters';
    }
    return null;
  }

  RoundState copyWith({
    Word? word,
    int? attemptsRemaining,
    RoundStatus? status,
    List<String>? wrongAttempts,
    FeedbackType? feedbackType,
    String? feedbackMessage,
    bool? hintRequested,
    bool? isPaidAttempt,
  }) {
    return RoundState(
      word: word ?? this.word,
      attemptsRemaining: attemptsRemaining ?? this.attemptsRemaining,
      status: status ?? this.status,
      wrongAttempts: wrongAttempts ?? this.wrongAttempts,
      feedbackType: feedbackType ?? this.feedbackType,
      feedbackMessage: feedbackMessage ?? this.feedbackMessage,
      hintRequested: hintRequested ?? this.hintRequested,
      isPaidAttempt: isPaidAttempt ?? this.isPaidAttempt,
    );
  }
}
