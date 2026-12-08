import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/domain/answer_checker.dart';

void main() {
  group('AnswerChecker Unit Tests', () {
    test('Case insensitivity matches regardless of uppercase/lowercase', () {
      expect(AnswerChecker.check('Water', ['water']), isTrue);
      expect(AnswerChecker.check('WATER', ['water']), isTrue);
      expect(AnswerChecker.check('water', ['Water']), isTrue);
      expect(AnswerChecker.check('EnViRonMent', ['environment']), isTrue);
    });

    test('Trims leading and trailing spaces', () {
      expect(AnswerChecker.check('   water   ', ['water']), isTrue);
      expect(AnswerChecker.check('\t\nbook\n  ', ['book']), isTrue);
    });

    test('Collapses repeated interior spaces into a single space', () {
      expect(AnswerChecker.check('hard    work', ['hard work']), isTrue);
      expect(AnswerChecker.check('ice    cream', ['ice cream']), isTrue);
    });

    test('Matches against multiple accepted answers', () {
      final accepted = ['big', 'large'];
      expect(AnswerChecker.check('big', accepted), isTrue);
      expect(AnswerChecker.check('large', accepted), isTrue);
      expect(AnswerChecker.check('BIG', accepted), isTrue);
      expect(AnswerChecker.check('  LARGE  ', accepted), isTrue);
    });

    test('Rejects wrong answers, typos, and partial credit', () {
      final accepted = ['house', 'home'];
      expect(AnswerChecker.check('hou', accepted), isFalse);
      expect(AnswerChecker.check('houses', accepted), isFalse);
      expect(AnswerChecker.check('horse', accepted), isFalse);
      expect(AnswerChecker.check('hom', accepted), isFalse);
      expect(AnswerChecker.check('', accepted), isFalse);
      expect(AnswerChecker.check('   ', accepted), isFalse);
    });

    test('Unicode NFC normalization composes combining sequences', () {
      // Decomposed e + combining acute (\u0065\u0301) vs composed é (\u00E9)
      const decomposed = 'e\u0301';
      const composed = '\u00E9';
      expect(AnswerChecker.check(decomposed, [composed]), isTrue);

      // Decomposed Bengali sequences
      const decomposedBengali = '\u09A1\u09BC'; // ড + ়
      const composedBengali = '\u09DD'; // ড়
      expect(AnswerChecker.check(decomposedBengali, [composedBengali]), isTrue);
    });
  });
}
