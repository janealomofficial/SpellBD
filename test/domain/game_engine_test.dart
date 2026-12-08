import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/domain/game_engine.dart';
import 'package:spell_bd/domain/models/round_state.dart';
import 'package:spell_bd/domain/models/word.dart';
import 'package:spell_bd/domain/models/word_progress.dart';

void main() {
  group('GameEngine Unit Tests', () {
    const testWord = Word(
      id: 'w_001',
      bangla: 'পানি',
      accepted: ['water'],
      level: 1,
      difficulty: 'easy',
      example: 'Drink pure water.',
    );

    test('Initial round starts with 3 attempts and playing status', () {
      final engine = GameEngine(initialWord: testWord);
      expect(engine.currentRound.attemptsRemaining, equals(3));
      expect(engine.currentRound.isPlaying, isTrue);
      expect(engine.currentRound.attemptsUsed, equals(0));
      expect(engine.currentRound.currentHint, isNull);
    });

    test('3 failed attempts transition round to exhausted state with revealed answer', () {
      final engine = GameEngine(initialWord: testWord);

      // Attempt 1 fails
      engine.submitAttempt('wrong1');
      expect(engine.currentRound.attemptsRemaining, equals(2));
      expect(engine.currentRound.attemptsUsed, equals(1));
      expect(engine.currentRound.isPlaying, isTrue);
      expect(engine.currentRound.currentHint, equals('5 letters'));

      // Attempt 2 fails
      engine.submitAttempt('wrong2');
      expect(engine.currentRound.attemptsRemaining, equals(1));
      expect(engine.currentRound.attemptsUsed, equals(2));
      expect(engine.currentRound.isPlaying, isTrue);
      expect(engine.currentRound.currentHint, equals('W _ _ _ _'));

      // Attempt 3 fails -> Exhausted
      engine.submitAttempt('wrong3');
      expect(engine.currentRound.attemptsRemaining, equals(0));
      expect(engine.currentRound.attemptsUsed, equals(3));
      expect(engine.currentRound.isExhausted, isTrue);
      expect(engine.currentRound.isPlaying, isFalse);
      expect(engine.currentRound.primaryAcceptedSpelling, equals('water'));
      expect(engine.currentRound.feedbackMessage, contains('Correct: water'));
    });

    test('Correct answer wins round immediately', () {
      final engine = GameEngine(initialWord: testWord);
      engine.submitAttempt('water');

      expect(engine.currentRound.isWon, isTrue);
      expect(engine.currentRound.isPlaying, isFalse);
      expect(engine.currentRound.feedbackType, equals(FeedbackType.correct));
    });

    test('Uniqueness of points: points increment only for unique words', () {
      final engine = GameEngine(initialWord: testWord);
      expect(engine.uniquePoints, equals(0));

      // Correctly answer testWord
      engine.submitAttempt('water');
      expect(engine.uniquePoints, equals(1));

      // Start next round with a different word
      const secondWord = Word(
        id: 'w_002',
        bangla: 'বই',
        accepted: ['book'],
        level: 1,
        difficulty: 'easy',
        example: 'Read a book.',
      );
      engine.startNextRound(secondWord);
      engine.submitAttempt('book');
      expect(engine.uniquePoints, equals(2));

      // Round with testWord again (repeat)
      engine.startNextRound(testWord);
      engine.submitAttempt('water');
      // Points should remain 2 because testWord was already counted
      expect(engine.uniquePoints, equals(2));
    });

    test('Word queue never repeats a word within the last 10 presented words', () {
      // Create a pool of 20 words
      final pool = List.generate(
        20,
        (i) => Word(
          id: 'w_test_$i',
          bangla: 'শব্দ $i',
          accepted: ['word$i'],
          level: 1,
          difficulty: 'easy',
          example: 'Example $i',
        ),
      );

      final engine = GameEngine(
        initialWord: pool[0],
        random: Random(42), // Fixed seed for deterministic test
      );

      final progressMap = <String, WordProgress>{};
      final presentedOrder = <String>[pool[0].id];

      // Simulate 30 consecutive rounds
      for (int step = 0; step < 30; step++) {
        final nextWord = engine.selectNextWordFromPool(
          currentLevelWords: pool,
          progressMap: progressMap,
        );
        expect(nextWord, isNotNull);

        // Check if nextWord was in the last 10 presented words
        final windowStart = max(0, presentedOrder.length - 10);
        final last10 = presentedOrder.sublist(windowStart);
        expect(
          last10.contains(nextWord!.id),
          isFalse,
          reason: 'Word ${nextWord.id} was repeated within last 10: $last10',
        );

        engine.startNextRound(nextWord);
        presentedOrder.add(nextWord.id);
      }
    });
  });
}
