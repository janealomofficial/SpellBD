class StreakInfo {
  final int currentStreak;
  final int wordsTodayCount;
  final bool isTodayActive;
  final DateTime? lastActiveDate;
  final DateTime? lastSeenTimestamp;

  const StreakInfo({
    required this.currentStreak,
    required this.wordsTodayCount,
    required this.isTodayActive,
    this.lastActiveDate,
    this.lastSeenTimestamp,
  });
}
