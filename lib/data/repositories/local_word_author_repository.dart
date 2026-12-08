import '../../domain/csv_word_importer.dart';
import '../../domain/models/csv_import_result.dart';
import '../../domain/models/most_missed_word.dart';
import '../../domain/models/word.dart';
import '../../domain/repositories/word_author_repository.dart';
import '../database/app_database.dart';

class LocalWordAuthorRepository implements WordAuthorRepository {
  final AppDatabase db;

  LocalWordAuthorRepository({required this.db});

  @override
  Future<List<Word>> getAuthorWords({
    String? searchQuery,
    int? level,
    String? difficulty,
    bool? isActive,
  }) {
    return db.getAuthorWords(
      searchQuery: searchQuery,
      level: level,
      difficulty: difficulty,
      isActive: isActive,
    );
  }

  @override
  Future<Word?> getWordById(String id) {
    return db.getWordById(id);
  }

  @override
  Future<void> addWord(Word word, {required String authorId}) {
    return db.addWord(word, authorId: authorId);
  }

  @override
  Future<void> updateWord(Word word, {required String authorId}) {
    return db.updateWord(word, authorId: authorId);
  }

  @override
  Future<void> setWordActiveStatus(String wordId, bool isActive, {required String authorId}) {
    return db.setWordActiveStatus(wordId, isActive, authorId: authorId);
  }

  @override
  Future<List<MostMissedWord>> getMostMissedWords({int limit = 50}) {
    return db.getMostMissedWords(limit: limit);
  }

  @override
  Future<CsvImportResult> importWordsFromCsv(String csvContent, {required String authorId}) async {
    final result = CsvWordImporter.parseCsv(csvContent, authorId: authorId);
    if (result.validWords.isNotEmpty) {
      await db.importWordsBatch(result.validWords, authorId: authorId);
    }
    return result;
  }
}
