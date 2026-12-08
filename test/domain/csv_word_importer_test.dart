import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/domain/csv_word_importer.dart';

void main() {
  group('CsvWordImporter', () {
    test('parses valid CSV rows with header and multiple spellings', () {
      const csv = '''bangla,accepted,level,difficulty
সূর্য,sun,1,easy
বিদ্যালয়,school|academy,2,medium
স্বাধীনতা,freedom|liberty|independence,5,hard''';

      final result = CsvWordImporter.parseCsv(csv, authorId: 'author-001');

      expect(result.errors.isEmpty, isTrue);
      expect(result.validWords.length, equals(3));
      expect(result.totalRows, equals(3));

      final first = result.validWords[0];
      expect(first.bangla, equals('সূর্য'));
      expect(first.accepted, equals(['sun']));
      expect(first.level, equals(1));
      expect(first.difficulty, equals('easy'));
      expect(first.isActive, isTrue);

      final second = result.validWords[1];
      expect(second.bangla, equals('বিদ্যালয়'));
      expect(second.accepted, equals(['school', 'academy']));
      expect(second.level, equals(2));
      expect(second.difficulty, equals('medium'));
    });

    test('captures errors for invalid rows and keeps valid ones', () {
      const csv = '''bangla,accepted,level,difficulty
সূর্য,sun,1,easy
,missing_bangla,1,easy
বিদ্যালয়,school,99,invalid_level
ফুল,flower,1,invalid_diff
নদী,river,1,easy''';

      final result = CsvWordImporter.parseCsv(csv, authorId: 'author-001');

      expect(result.validWords.length, equals(2)); // সূর্য, নদী
      expect(result.errors.length, equals(3));
      expect(result.totalRows, equals(5));

      // Row 3 error (missing bangla)
      expect(result.errors[0].rowNumber, equals(3));
      expect(result.errors[0].errorMessage.contains('Bangla word is required'), isTrue);

      // Row 4 error (level 99)
      expect(result.errors[1].rowNumber, equals(4));
      expect(result.errors[1].errorMessage.contains('Level must be between 1 and 10'), isTrue);

      // Row 5 error (difficulty)
      expect(result.errors[2].rowNumber, equals(5));
      expect(result.errors[2].errorMessage.contains('Difficulty must be Easy, Medium, or Hard'), isTrue);
    });

    test('rejects rows with insufficient columns', () {
      const csv = 'অসম্পূর্ণ,incomplete';

      final result = CsvWordImporter.parseCsv(csv, authorId: 'author-001');

      expect(result.validWords.isEmpty, isTrue);
      expect(result.errors.length, equals(1));
      expect(result.errors.first.errorMessage.contains('Expected 4 columns'), isTrue);
    });
  });
}
