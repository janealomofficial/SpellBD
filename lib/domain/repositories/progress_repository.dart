import '../models/level_info.dart';
import '../models/word.dart';
import '../models/word_progress.dart';

abstract class ProgressRepository {
  Future<void> initializeDatabaseIfNeeded();
  Future<List<Word>> getWordsForLevel(int level);
  Future<Map<String, WordProgress>> getAllProgressMap();
  Future<int> getTotalMasteredCount();
  Future<void> recordAttempt({
    required String wordId,
    required bool isCorrect,
    required int attemptsInRound,
    bool isPaid = false,
  });
  Future<List<LevelInfo>> getLevelsInfo();
  Future<List<Word>> getMissedWords();
  Future<Map<DateTime, int>> getSevenDayActivity();
}
