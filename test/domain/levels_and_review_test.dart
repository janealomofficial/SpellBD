import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/domain/models/level_info.dart';
import 'package:spell_bd/domain/spaced_repetition_schedule.dart';

void main() {
  group('Levels & Review Unit Tests', () {
    test('Level unlock logic adheres strictly to AppConfig.levelPassPercent (70%)', () {
      const total = 50;

      // 34 mastered = 68% (< 70%) -> Not completed
      const info34 = LevelInfo(
        level: 1,
        totalWords: total,
        masteredWords: 34,
        isUnlocked: true,
      );
      expect(info34.progressPercentage, equals(0.68));
      expect(info34.isCompleted, isFalse);

      // 35 mastered = 70% (>= 70%) -> Completed, unlocks next level
      const info35 = LevelInfo(
        level: 1,
        totalWords: total,
        masteredWords: 35,
        isUnlocked: true,
      );
      expect(info35.progressPercentage, equals(0.70));
      expect(info35.isCompleted, isTrue);

      // 40 mastered = 80% -> Completed
      const info40 = LevelInfo(
        level: 1,
        totalWords: total,
        masteredWords: 40,
        isUnlocked: true,
      );
      expect(info40.progressPercentage, equals(0.80));
      expect(info40.isCompleted, isTrue);
    });

    test('Spaced repetition schedule: 1 day, 3 days, 7 days after misses', () {
      final now = DateTime(2026, 11, 22, 10, 0);

      // 1 miss -> 1 day later
      final review1 = SpacedRepetitionSchedule.calculateNextReview(missCount: 1, now: now);
      expect(review1.difference(now).inDays, equals(1));
      expect(review1, equals(now.add(const Duration(days: 1))));

      // 2 misses -> 3 days later
      final review2 = SpacedRepetitionSchedule.calculateNextReview(missCount: 2, now: now);
      expect(review2.difference(now).inDays, equals(3));
      expect(review2, equals(now.add(const Duration(days: 3))));

      // 3 misses -> 7 days later
      final review3 = SpacedRepetitionSchedule.calculateNextReview(missCount: 3, now: now);
      expect(review3.difference(now).inDays, equals(7));
      expect(review3, equals(now.add(const Duration(days: 7))));

      // 5 misses -> 7 days later (capped at 7-day interval)
      final review5 = SpacedRepetitionSchedule.calculateNextReview(missCount: 5, now: now);
      expect(review5.difference(now).inDays, equals(7));
    });
  });
}
