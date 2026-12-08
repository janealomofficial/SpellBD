import '../core/config/app_config.dart';

class StreakEvaluationResult {
  final int newStreak;
  final bool isCycleCompleted;
  final int creditsAwarded;
  final bool clockRejected;

  const StreakEvaluationResult({
    required this.newStreak,
    required this.isCycleCompleted,
    required this.creditsAwarded,
    this.clockRejected = false,
  });
}

class StreakEngine {
  /// Checks whether the device clock is valid or went backwards.
  /// Returns false if device clock moved backwards relative to lastSeenTimestamp.
  static bool isClockValid({
    required DateTime now,
    DateTime? lastSeenTimestamp,
  }) {
    if (lastSeenTimestamp == null) return true;
    return !now.isBefore(lastSeenTimestamp);
  }

  /// Formats a DateTime as YYYY-MM-DD for calendar day comparisons.
  static String formatDate(DateTime dt) {
    final y = dt.year.toString().padLeft(4, '0');
    final m = dt.month.toString().padLeft(2, '0');
    final d = dt.day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  /// Calculates yesterday's date string relative to [today].
  static String getYesterdayDateStr(DateTime today) {
    final yesterday = DateTime(today.year, today.month, today.day).subtract(const Duration(days: 1));
    return formatDate(yesterday);
  }

  /// Checks if streak should be reset due to missed days.
  /// - Missing a full day resets the streak to 0.
  /// - If today or yesterday was active, streak is preserved.
  static int resolveStreakOnDate({
    required int currentStreak,
    required String? lastActiveDateStr,
    required DateTime today,
  }) {
    if (lastActiveDateStr == null || currentStreak == 0) {
      return 0;
    }

    final todayStr = formatDate(today);
    final yesterdayStr = getYesterdayDateStr(today);

    if (lastActiveDateStr == todayStr || lastActiveDateStr == yesterdayStr) {
      return currentStreak;
    }

    // A full calendar day was missed -> reset to 0
    return 0;
  }

  /// Evaluates streak progression when an active day is achieved (>= 10 distinct words).
  /// - If 7 consecutive active days complete: award AppConfig.streakReward (10) credits once,
  ///   then restart cycle at 0.
  static StreakEvaluationResult evaluateActiveDayCompleted({
    required int currentStreak,
    required String? lastActiveDateStr,
    required DateTime today,
    DateTime? lastSeenTimestamp,
    int streakLength = AppConfig.streakLength,
    int streakReward = AppConfig.streakReward,
  }) {
    if (!isClockValid(now: today, lastSeenTimestamp: lastSeenTimestamp)) {
      return StreakEvaluationResult(
        newStreak: currentStreak,
        isCycleCompleted: false,
        creditsAwarded: 0,
        clockRejected: true,
      );
    }

    final todayStr = formatDate(today);
    final yesterdayStr = getYesterdayDateStr(today);

    // If today was already marked active, no streak progression needed
    if (lastActiveDateStr == todayStr) {
      return StreakEvaluationResult(
        newStreak: currentStreak,
        isCycleCompleted: false,
        creditsAwarded: 0,
      );
    }

    // Determine candidate streak
    final int candidateStreak;
    if (lastActiveDateStr == yesterdayStr) {
      candidateStreak = currentStreak + 1;
    } else {
      // First active day or after a break
      candidateStreak = 1;
    }

    // Check if streak milestone is reached
    if (candidateStreak >= streakLength) {
      return StreakEvaluationResult(
        newStreak: 0, // Cycle restarts at 0
        isCycleCompleted: true,
        creditsAwarded: streakReward,
      );
    }

    return StreakEvaluationResult(
      newStreak: candidateStreak,
      isCycleCompleted: false,
      creditsAwarded: 0,
    );
  }
}
