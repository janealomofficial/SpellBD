import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/data/database/app_database.dart';
import 'package:spell_bd/data/repositories/local_word_author_repository.dart';
import 'package:spell_bd/domain/models/word.dart';
import 'package:spell_bd/domain/models/word_progress.dart';

void main() {
  late AppDatabase db;
  late LocalWordAuthorRepository authorRepo;

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    authorRepo = LocalWordAuthorRepository(db: db);
  });

  tearDown(() async {
    await db.close();
  });

  group('LocalWordAuthorRepository', () {
    test('addWord inserts word and records CREATE_WORD audit log', () async {
      const word = Word(
        id: 'test_word_1',
        bangla: 'সূর্য',
        accepted: ['sun'],
        level: 1,
        difficulty: 'easy',
        example: 'The sun rises in the east.',
      );

      await authorRepo.addWord(word, authorId: 'author-001');

      final fetched = await authorRepo.getWordById('test_word_1');
      expect(fetched, isNotNull);
      expect(fetched!.bangla, equals('সূর্য'));
      expect(fetched.accepted, equals(['sun']));
      expect(fetched.isActive, isTrue);

      final auditLogs = await db.getAuditLogs();
      expect(auditLogs.any((l) => l.actionType == 'CREATE_WORD' && l.targetId == 'test_word_1'), isTrue);
    });

    test('updateWord updates word fields and records UPDATE_WORD audit log', () async {
      const word = Word(
        id: 'test_word_2',
        bangla: 'বিদ্যালয়',
        accepted: ['school'],
        level: 1,
        difficulty: 'easy',
        example: '',
      );
      await authorRepo.addWord(word, authorId: 'author-001');

      final updated = word.copyWith(
        accepted: ['school', 'academy'],
        difficulty: 'medium',
        example: 'Our school is nearby.',
      );
      await authorRepo.updateWord(updated, authorId: 'author-001');

      final fetched = await authorRepo.getWordById('test_word_2');
      expect(fetched, isNotNull);
      expect(fetched!.accepted, equals(['school', 'academy']));
      expect(fetched.difficulty, equals('medium'));

      final auditLogs = await db.getAuditLogs();
      expect(auditLogs.any((l) => l.actionType == 'UPDATE_WORD' && l.targetId == 'test_word_2'), isTrue);
    });

    test('disabling a word sets isActive to false and hides from learner queries', () async {
      const word = Word(
        id: 'test_word_3',
        bangla: 'গাছ',
        accepted: ['tree'],
        level: 1,
        difficulty: 'easy',
        example: '',
      );
      await authorRepo.addWord(word, authorId: 'author-001');

      // Verify active initially
      var learnerWords = await db.getWordsForLevel(1, onlyActive: true);
      expect(learnerWords.any((w) => w.id == 'test_word_3'), isTrue);

      // Disable word
      await authorRepo.setWordActiveStatus('test_word_3', false, authorId: 'author-001');

      // Verify disabled in database
      final fetched = await authorRepo.getWordById('test_word_3');
      expect(fetched!.isActive, isFalse);

      // Learner query strictly excludes disabled word
      learnerWords = await db.getWordsForLevel(1, onlyActive: true);
      expect(learnerWords.any((w) => w.id == 'test_word_3'), isFalse);

      // But Author can still see disabled word with isActive: false filter
      final authorWords = await authorRepo.getAuthorWords(isActive: false);
      expect(authorWords.any((w) => w.id == 'test_word_3'), isTrue);

      // Verify audit log for disable
      final auditLogs = await db.getAuditLogs();
      expect(auditLogs.any((l) => l.actionType == 'DISABLE_WORD' && l.targetId == 'test_word_3'), isTrue);
    });

    test('importWordsFromCsv imports valid rows and records audit log', () async {
      const csv = '''bangla,accepted,level,difficulty
মাটি,soil|earth,1,easy
জল,water,1,easy''';

      final result = await authorRepo.importWordsFromCsv(csv, authorId: 'author-001');

      expect(result.validWords.length, equals(2));
      expect(result.errors.isEmpty, isTrue);

      final words = await authorRepo.getAuthorWords();
      expect(words.any((w) => w.bangla == 'মাটি'), isTrue);
      expect(words.any((w) => w.bangla == 'জল'), isTrue);

      final auditLogs = await db.getAuditLogs();
      expect(auditLogs.any((l) => l.actionType == 'IMPORT_CSV'), isTrue);
    });

    test('getMostMissedWords ranks words with highest miss counts', () async {
      const word1 = Word(id: 'w1', bangla: 'কঠিন', accepted: ['hard'], level: 1, difficulty: 'hard', example: '');
      const word2 = Word(id: 'w2', bangla: 'সহজ', accepted: ['easy'], level: 1, difficulty: 'easy', example: '');
      await authorRepo.addWord(word1, authorId: 'author-001');
      await authorRepo.addWord(word2, authorId: 'author-001');

      // Record progress: w1 has 3 misses out of 4 attempts; w2 has 1 miss out of 2 attempts
      await db.saveWordProgress(
        const WordProgress(wordId: 'w1', status: WordStatus.learning, attempts: 4, missCount: 3),
      );
      await db.saveWordProgress(
        const WordProgress(wordId: 'w2', status: WordStatus.learning, attempts: 2, missCount: 1),
      );

      final mostMissed = await authorRepo.getMostMissedWords();

      expect(mostMissed.length, equals(2));
      expect(mostMissed.first.word.id, equals('w1'));
      expect(mostMissed.first.missCount, equals(3));
      expect(mostMissed.first.attempts, equals(4));
      expect(mostMissed.first.missRate, equals(75.0));

      expect(mostMissed[1].word.id, equals('w2'));
      expect(mostMissed[1].missCount, equals(1));
    });
  });
}
