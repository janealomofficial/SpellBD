import 'dart:convert';
import 'package:flutter/services.dart';
import '../../core/config/app_config.dart';
import '../../domain/models/level_info.dart';
import '../../domain/models/word.dart';
import '../../domain/models/word_progress.dart';
import '../../domain/spaced_repetition_schedule.dart';
import '../database/app_database.dart';

class WordRepository {
  final AppDatabase db;

  WordRepository({required this.db});

  /// Seeds words from assets into the local SQLite database if empty.
  Future<void> initializeDatabaseIfNeeded() async {
    final existing = await db.getAllWords();
    if (existing.isNotEmpty) {
      return;
    }

    final allWords = <Word>[];
    for (int level = 1; level <= 10; level++) {
      final padded = level < 10 ? '0$level' : '$level';
      final assetPath = 'assets/words/level_$padded.json';
      try {
        final jsonString = await rootBundle.loadString(assetPath);
        final List<dynamic> list = jsonDecode(jsonString) as List<dynamic>;
        for (final item in list) {
          allWords.add(Word.fromJson(item as Map<String, dynamic>));
        }
      } catch (e) {
        // Fallback or error logging
      }
    }

    if (allWords.isNotEmpty) {
      await db.insertOrUpdateWords(allWords);
    }
  }

  /// Gets all words for a given [level].
  Future<List<Word>> getWordsForLevel(int level) async {
    return db.getWordsForLevel(level);
  }

  /// Gets all progress entries mapped by wordId.
  Future<Map<String, WordProgress>> getAllProgressMap() async {
    return db.getAllProgressMap();
  }

  /// Total count of unique mastered words.
  Future<int> getTotalMasteredCount({bool countPaidRetry = true}) async {
    return db.getTotalMasteredCount(countPaidRetry: countPaidRetry);
  }

  /// Records the outcome of a word attempt:
  /// - [isCorrect]: whether answer was right
  /// - Updates attempts count and miss count
  /// - Status transitions:
  ///   - Correct: mastered
  ///   - Incorrect: learning
  Future<void> recordAttempt({
    required String wordId,
    required bool isCorrect,
    required int attemptsInRound,
    bool isPaid = false,
  }) async {
    final current = await db.getProgressForWord(wordId);
    final previousAttempts = current?.attempts ?? 0;
    final previousMisses = current?.missCount ?? 0;

    final newMisses = isCorrect ? previousMisses : previousMisses + 1;
    final now = DateTime.now();
    final DateTime? nextReviewAt =
        !isCorrect ? SpacedRepetitionSchedule.calculateNextReview(missCount: newMisses, now: now) : null;

    final updated = WordProgress(
      wordId: wordId,
      status: isCorrect ? WordStatus.mastered : WordStatus.learning,
      attempts: previousAttempts + attemptsInRound,
      missCount: newMisses,
      lastAttemptAt: now,
    );

    await db.saveWordProgress(updated, nextReviewAt: nextReviewAt, isPaid: isPaid);
  }

  /// Computes status for levels 1 through 10.
  /// Level 1 is always unlocked.
  /// Level N unlocks when >= requiredPassPercent of level N-1 is mastered.
  Future<List<LevelInfo>> getLevelsInfo() async {
    final levels = <LevelInfo>[];
    bool previousLevelPassed = true;
    final configs = await db.getAllLevelConfigs();
    final configMap = {for (final c in configs) c.level: c};

    for (int lvl = 1; lvl <= 10; lvl++) {
      final wordsInLevel = await db.getWordsForLevel(lvl);
      final total = wordsInLevel.length;
      final mastered = await db.getMasteredCountForLevel(lvl);

      final isUnlocked = (lvl == 1) || previousLevelPassed;
      final cfg = configMap[lvl];
      final title = cfg?.title ?? 'Level $lvl';
      final passPercent = (cfg?.passPercent != null)
          ? cfg!.passPercent.toDouble()
          : AppConfig.levelPassPercent;

      final info = LevelInfo(
        level: lvl,
        title: title,
        totalWords: total,
        masteredWords: mastered,
        isUnlocked: isUnlocked,
        requiredPassPercent: passPercent,
      );

      levels.add(info);
      previousLevelPassed = info.isCompleted;
    }

    return levels;
  }

  /// Gets all words that were missed or are currently learning.
  Future<List<Word>> getMissedWords() async {
    final missedIds = await db.getMissedWordIds();
    return db.getWordsByIds(missedIds);
  }

  /// Gets recent daily activity history for the activity chart.
  Future<List<DailyActivityTableData>> getRecentDailyActivities(int days) async {
    return db.getRecentDailyActivities(days);
  }
}
