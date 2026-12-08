import '../models/csv_import_result.dart';
import '../models/most_missed_word.dart';
import '../models/word.dart';

abstract class WordAuthorRepository {
  /// Fetches words for Author management with optional search and filters.
  Future<List<Word>> getAuthorWords({
    String? searchQuery,
    int? level,
    String? difficulty,
    bool? isActive,
  });

  /// Fetches a specific word by its ID.
  Future<Word?> getWordById(String id);

  /// Adds a new word to the library and records an audit log.
  Future<void> addWord(Word word, {required String authorId});

  /// Updates an existing word and records an audit log.
  Future<void> updateWord(Word word, {required String authorId});

  /// Disables or enables a word (words with history are never deleted) and records an audit log.
  Future<void> setWordActiveStatus(String wordId, bool isActive, {required String authorId});

  /// Returns words ordered by miss count and miss rate across learner attempts.
  Future<List<MostMissedWord>> getMostMissedWords({int limit = 50});

  /// Parses CSV content and imports valid rows with an audit log.
  Future<CsvImportResult> importWordsFromCsv(String csvContent, {required String authorId});
}
