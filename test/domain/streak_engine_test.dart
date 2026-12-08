import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/core/config/app_config.dart';
import 'package:spell_bd/domain/streak_engine.dart';

void main() {
  group('StreakEngine Unit Tests', () {
    test('Clock-backwards guard: rejects earlier timestamps', () {
      final now = DateTime(2026, 11, 22, 12, 0);
      final earlier = DateTime(2026, 11, 22, 10, 0);

      // Normal order: now is valid against null last seen
      expect(StreakEngine.isClockValid(now: now, lastSeenTimestamp: null), isTrue);

      // Device time altered backwards
      expect(StreakEngine.isClockValid(now: earlier, lastSeenTimestamp: now), isFalse);

      // Device time forward/equal: valid
      final future = DateTime(2026, 11, 22, 13, 0);
      expect(StreakEngine.isClockValid(now: future, lastSeenTimestamp: now), isTrue);
    });

    test('resolveStreakOnDate: preserves streak for consecutive day and resets on missed day', () {
      final day1 = DateTime(2026, 11, 20);
      final day2 = DateTime(2026, 11, 21);
      final day3 = DateTime(2026, 11, 22);

      // Yesterday was active: streak preserved
      final preserved = StreakEngine.resolveStreakOnDate(
        currentStreak: 3,
        lastActiveDateStr: StreakEngine.formatDate(day1),
        today: day2,
      );
      expect(preserved, equals(3));

      // Today already active: streak preserved
      final sameDay = StreakEngine.resolveStreakOnDate(
        currentStreak: 3,
        lastActiveDateStr: StreakEngine.formatDate(day2),
        today: day2,
      );
      expect(sameDay, equals(3));

      // Missing a full day (last active day 1, today day 3): resets to 0
      final reset = StreakEngine.resolveStreakOnDate(
        currentStreak: 3,
        lastActiveDateStr: StreakEngine.formatDate(day1),
        today: day3,
      );
      expect(reset, equals(0));
    });

    test('evaluateActiveDayCompleted: awards +10 credits on 7th consecutive day and restarts cycle at 0', () {
      final day1 = DateTime(2026, 11, 15);
      final day2 = DateTime(2026, 11, 16);
      final day7 = DateTime(2026, 11, 21);
      final day6Str = StreakEngine.formatDate(DateTime(2026, 11, 20));

      // First active day ever (or after reset)
      final res1 = StreakEngine.evaluateActiveDayCompleted(
        currentStreak: 0,
        lastActiveDateStr: null,
        today: day1,
      );
      expect(res1.newStreak, equals(1));
      expect(res1.isCycleCompleted, isFalse);
      expect(res1.creditsAwarded, equals(0));

      // Day 2 (yesterday was active)
      final res2 = StreakEngine.evaluateActiveDayCompleted(
        currentStreak: 1,
        lastActiveDateStr: StreakEngine.formatDate(day1),
        today: day2,
      );
      expect(res2.newStreak, equals(2));
      expect(res2.isCycleCompleted, isFalse);

      // Day 7: 6 consecutive days completed -> 7th active day completes 7-day cycle
      final res7 = StreakEngine.evaluateActiveDayCompleted(
        currentStreak: 6,
        lastActiveDateStr: day6Str,
        today: day7,
      );
      expect(res7.isCycleCompleted, isTrue);
      expect(res7.creditsAwarded, equals(AppConfig.streakReward)); // 10 credits
      expect(res7.newStreak, equals(0)); // Restarts cycle at 0
    });

    test('evaluateActiveDayCompleted: clock backwards rejects streak award', () {
      final today = DateTime(2026, 11, 20);
      final futureSeen = DateTime(2026, 11, 21); // Clock was moved backward

      final result = StreakEngine.evaluateActiveDayCompleted(
        currentStreak: 3,
        lastActiveDateStr: StreakEngine.formatDate(DateTime(2026, 11, 19)),
        today: today,
        lastSeenTimestamp: futureSeen,
      );

      expect(result.clockRejected, isTrue);
      expect(result.newStreak, equals(3));
      expect(result.isCycleCompleted, isFalse);
    });
  });
}
