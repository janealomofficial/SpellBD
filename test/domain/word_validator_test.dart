import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/domain/word_validator.dart';

void main() {
  group('WordValidator', () {
    test('validates bangla word', () {
      expect(WordValidator.validateBangla(null), isNotNull);
      expect(WordValidator.validateBangla(''), isNotNull);
      expect(WordValidator.validateBangla('   '), isNotNull);
      expect(WordValidator.validateBangla('সূর্য'), isNull);
    });

    test('validates accepted English spellings', () {
      // Empty list
      expect(WordValidator.validateAcceptedSpellings([]), isNotNull);

      // Empty string inside list
      expect(WordValidator.validateAcceptedSpellings(['school', '']), isNotNull);

      // Duplicate spellings (case-insensitive)
      expect(WordValidator.validateAcceptedSpellings(['School', 'school']), isNotNull);

      // Valid single spelling
      expect(WordValidator.validateAcceptedSpellings(['school']), isNull);

      // Valid multiple spellings
      expect(WordValidator.validateAcceptedSpellings(['color', 'colour']), isNull);
    });

    test('validates level range (1-10)', () {
      expect(WordValidator.validateLevel(null), isNotNull);
      expect(WordValidator.validateLevel(0), isNotNull);
      expect(WordValidator.validateLevel(11), isNotNull);
      expect(WordValidator.validateLevel(1), isNull);
      expect(WordValidator.validateLevel(10), isNull);
      expect(WordValidator.validateLevel(5), isNull);
    });

    test('validates difficulty', () {
      expect(WordValidator.validateDifficulty(null), isNotNull);
      expect(WordValidator.validateDifficulty('invalid'), isNotNull);
      expect(WordValidator.validateDifficulty('easy'), isNull);
      expect(WordValidator.validateDifficulty('medium'), isNull);
      expect(WordValidator.validateDifficulty('hard'), isNull);
      expect(WordValidator.validateDifficulty('EASY'), isNull);
    });

    test('validates audio path', () {
      expect(WordValidator.validateAudioPath(null), isNull);
      expect(WordValidator.validateAudioPath(''), isNull);
      expect(WordValidator.validateAudioPath('audio/word.wav'), isNotNull);
      expect(WordValidator.validateAudioPath('audio/word.mp3'), isNull);
    });
  });
}
