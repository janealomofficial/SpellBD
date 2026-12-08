import '../models/streak_info.dart';

abstract class StreakRepository {
  /// Gets current streak status.
  Future<StreakInfo> getStreakInfo({DateTime? simulatedNow});

  /// Records an attempted word for today.
  /// If today completes activeDayMinWords and was not yet active, increments streak.
  /// If device clock moved backwards relative to lastSeenTimestamp, ignores until clock catches up.
  /// Returns whether a 7-day streak was completed today (which triggers +10 credit reward).
  Future<bool> recordWordAttempt(String wordId, {DateTime? simulatedNow});

  /// Resets streak if a calendar day was missed.
  Future<void> checkAndResolveStreakMissedDays({DateTime? simulatedNow});
}
