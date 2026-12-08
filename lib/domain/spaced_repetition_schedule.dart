class SpacedRepetitionSchedule {
  /// Calculates the next review date based on the spaced repetition schedule:
  /// - 1 miss: 1 day later
  /// - 2 misses: 3 days later
  /// - 3 or more misses: 7 days later
  static DateTime calculateNextReview({
    required int missCount,
    required DateTime now,
  }) {
    final int daysToAdd;
    if (missCount <= 1) {
      daysToAdd = 1;
    } else if (missCount == 2) {
      daysToAdd = 3;
    } else {
      daysToAdd = 7;
    }
    return now.add(Duration(days: daysToAdd));
  }
}
