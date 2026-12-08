import 'dart:math';
import 'answer_checker.dart';
import 'models/round_state.dart';
import 'models/word.dart';
import 'models/word_progress.dart';

class GameEngine {
  RoundState _currentRound;
  final Set<String> _masteredWordIds;
  final List<String> _recentWordIds;
  final Random _random;

  GameEngine({
    required Word initialWord,
    Set<String>? initialMasteredWordIds,
    List<String>? initialRecentWordIds,
    Random? random,
  })  : _currentRound = RoundState(word: initialWord),
        _masteredWordIds = Set<String>.from(initialMasteredWordIds ?? {}),
        _recentWordIds = List<String>.from(initialRecentWordIds ?? []),
        _random = random ?? Random();

  RoundState get currentRound => _currentRound;
  int get uniquePoints => _masteredWordIds.length;
  Set<String> get masteredWordIds => Set.unmodifiable(_masteredWordIds);
  List<String> get recentWordIds => List.unmodifiable(_recentWordIds);

  /// Submits an answer attempt for the current word round.
  /// Handles 3 free attempts, hint triggers, uniqueness of points, and round termination.
  RoundState submitAttempt(String rawInput) {
    if (!_currentRound.isPlaying) {
      return _currentRound;
    }

    final trimmed = rawInput.trim();
    if (trimmed.isEmpty) {
      _currentRound = _currentRound.copyWith(
        feedbackType: FeedbackType.empty,
        feedbackMessage: 'Please enter a spelling before submitting.',
      );
      return _currentRound;
    }

    final isCorrect = AnswerChecker.check(trimmed, _currentRound.word.accepted);

    if (isCorrect) {
      // Award point only if this word was never previously mastered
      _masteredWordIds.add(_currentRound.word.id);

      _currentRound = _currentRound.copyWith(
        status: RoundStatus.won,
        feedbackType: FeedbackType.correct,
        feedbackMessage: 'Correct! Well done.',
      );
      return _currentRound;
    }

    // Handle wrong answer
    final updatedWrong = List<String>.from(_currentRound.wrongAttempts)..add(trimmed);
    final remaining = _currentRound.attemptsRemaining - 1;

    if (remaining <= 0) {
      // Round exhausted after 3 failed attempts
      _currentRound = _currentRound.copyWith(
        attemptsRemaining: 0,
        status: RoundStatus.exhausted,
        wrongAttempts: updatedWrong,
        feedbackType: FeedbackType.wrong,
        feedbackMessage:
            'Incorrect. All 3 attempts used. Correct: ${_currentRound.primaryAcceptedSpelling}',
      );
    } else {
      _currentRound = _currentRound.copyWith(
        attemptsRemaining: remaining,
        wrongAttempts: updatedWrong,
        feedbackType: FeedbackType.wrong,
        feedbackMessage:
            'Incorrect. $remaining ${remaining == 1 ? 'attempt' : 'attempts'} left.',
      );
    }

    return _currentRound;
  }

  /// Requests to reveal the hint available at the current round stage.
  RoundState toggleHint() {
    if (!_currentRound.isPlaying) return _currentRound;
    _currentRound = _currentRound.copyWith(
      hintRequested: true,
    );
    return _currentRound;
  }

  /// Skips current word.
  RoundState skipWord() {
    if (!_currentRound.isPlaying) return _currentRound;
    _currentRound = _currentRound.copyWith(
      status: RoundStatus.skipped,
      feedbackType: FeedbackType.none,
      feedbackMessage: 'Word skipped.',
    );
    return _currentRound;
  }

  /// Grants one paid retry attempt for an exhausted word.
  RoundState grantPaidAttempt() {
    if (_currentRound.isExhausted) {
      _currentRound = _currentRound.copyWith(
        attemptsRemaining: 1,
        status: RoundStatus.playing,
        isPaidAttempt: true,
        feedbackType: FeedbackType.none,
        feedbackMessage: 'Extra attempt granted.',
      );
    }
    return _currentRound;
  }

  /// Advances to the next round with [nextWord], recording the current word into recent history.
  RoundState startNextRound(Word nextWord) {
    // Record current word into recent history
    _recordRecentWord(_currentRound.word.id);

    _currentRound = RoundState(word: nextWord);
    return _currentRound;
  }

  /// Set of the last 10 presented words (including current active word).
  Set<String> get last10Presented =>
      {..._recentWordIds, _currentRound.word.id};

  void _recordRecentWord(String wordId) {
    _recentWordIds.add(wordId);
    // Keep 9 recorded so that recorded (9) + active (1) = 10 words total in sliding window
    while (_recentWordIds.length > 9) {
      _recentWordIds.removeAt(0);
    }
  }

  /// Selects the next word to present according to the spec:
  /// - ~70% new words from current level
  /// - ~30% review words (previously missed or in learning status)
  /// - Never repeat a word within the last 10 (unless total pool <= 10).
  Word? selectNextWordFromPool({
    required List<Word> currentLevelWords,
    required Map<String, WordProgress> progressMap,
  }) {
    if (currentLevelWords.isEmpty) return null;

    final recentSet = last10Presented;

    // Partition available words into new and review
    final newCandidates = <Word>[];
    final reviewCandidates = <Word>[];

    for (final word in currentLevelWords) {
      final prog = progressMap[word.id];
      final isReview = prog != null &&
          (prog.missCount > 0 || prog.status == WordStatus.learning);

      if (isReview) {
        reviewCandidates.add(word);
      } else {
        newCandidates.add(word);
      }
    }

    // Filter out words from the last 10
    final filteredNew =
        newCandidates.where((w) => !recentSet.contains(w.id)).toList();
    final filteredReview =
        reviewCandidates.where((w) => !recentSet.contains(w.id)).toList();

    // 70% probability for new word, 30% for review word
    final preferReview = _random.nextDouble() < 0.30;

    if (preferReview && filteredReview.isNotEmpty) {
      return filteredReview[_random.nextInt(filteredReview.length)];
    }

    if (filteredNew.isNotEmpty) {
      return filteredNew[_random.nextInt(filteredNew.length)];
    }

    if (filteredReview.isNotEmpty) {
      return filteredReview[_random.nextInt(filteredReview.length)];
    }

    // Fallback if all candidates are within the recent 10 (e.g. small pool):
    // Pick the word whose appearance in recent history is oldest
    final nonRecentFallback = currentLevelWords.where((w) => w.id != _currentRound.word.id).toList();
    if (nonRecentFallback.isNotEmpty) {
      return nonRecentFallback[_random.nextInt(nonRecentFallback.length)];
    }

    return currentLevelWords[_random.nextInt(currentLevelWords.length)];
  }
}
