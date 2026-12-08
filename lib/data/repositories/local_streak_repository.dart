import 'dart:convert';
import '../../core/config/app_config.dart';
import '../../domain/credit_engine.dart';
import '../../domain/models/streak_info.dart';
import '../../domain/repositories/streak_repository.dart';
import '../../domain/streak_engine.dart';
import '../database/app_database.dart';

class LocalStreakRepository implements StreakRepository {
  final AppDatabase db;
  final CreditEngine creditEngine;

  LocalStreakRepository({
    required this.db,
    required this.creditEngine,
  });

  @override
  Future<StreakInfo> getStreakInfo({DateTime? simulatedNow}) async {
    final now = simulatedNow ?? DateTime.now();
    final todayStr = StreakEngine.formatDate(now);

    final streakState = await db.getStreakState();

    // Check clock guard
    int resolvedStreak = streakState.currentStreak;
    if (StreakEngine.isClockValid(now: now, lastSeenTimestamp: streakState.lastSeenTimestamp)) {
      resolvedStreak = StreakEngine.resolveStreakOnDate(
        currentStreak: streakState.currentStreak,
        lastActiveDateStr: streakState.lastActiveDateStr,
        today: now,
      );

      // If a missed day reset occurred, persist it
      if (resolvedStreak != streakState.currentStreak) {
        await db.updateStreakState(
          currentStreak: resolvedStreak,
          lastActiveDateStr: streakState.lastActiveDateStr,
          lastSeenTimestamp: now,
        );
      }
    }

    // Get today's activity
    final todayActivity = await db.getDailyActivity(todayStr);
    final wordsCount = todayActivity?.count ?? 0;
    final isActive = todayActivity?.isActive ?? false;

    DateTime? lastActiveDate;
    if (streakState.lastActiveDateStr != null) {
      try {
        lastActiveDate = DateTime.parse(streakState.lastActiveDateStr!);
      } catch (_) {}
    }

    return StreakInfo(
      currentStreak: resolvedStreak,
      wordsTodayCount: wordsCount,
      isTodayActive: isActive,
      lastActiveDate: lastActiveDate,
      lastSeenTimestamp: streakState.lastSeenTimestamp,
    );
  }

  @override
  Future<bool> recordWordAttempt(String wordId, {DateTime? simulatedNow}) async {
    final now = simulatedNow ?? DateTime.now();
    final streakState = await db.getStreakState();

    // Clock cheating guard: ignore backwards time
    if (!StreakEngine.isClockValid(now: now, lastSeenTimestamp: streakState.lastSeenTimestamp)) {
      return false;
    }

    final todayStr = StreakEngine.formatDate(now);

    // Resolve any missed days first
    int resolvedStreak = StreakEngine.resolveStreakOnDate(
      currentStreak: streakState.currentStreak,
      lastActiveDateStr: streakState.lastActiveDateStr,
      today: now,
    );

    // Get or initialize today's daily activity
    final todayActivity = await db.getDailyActivity(todayStr);
    List<String> wordsAttempted = [];
    if (todayActivity != null) {
      try {
        final decoded = jsonDecode(todayActivity.wordsAttemptedJson) as List<dynamic>;
        wordsAttempted = decoded.map((e) => e.toString()).toList();
      } catch (_) {}
    }

    final wasActive = todayActivity?.isActive ?? false;

    if (!wordsAttempted.contains(wordId)) {
      wordsAttempted.add(wordId);
    }

    final count = wordsAttempted.length;
    final minWordsStr = await db.getAppConfigValue('activeDayMinWords');
    final minWords = int.tryParse(minWordsStr ?? '') ?? AppConfig.activeDayMinWords;
    final isNowActive = count >= minWords;

    final activeUserId = await db.getActiveUserId() ?? 'local-learner-001';

    // Persist activity
    await db.saveDailyActivity(
      DailyActivityTableData(
        userId: activeUserId,
        dateStr: todayStr,
        wordsAttemptedJson: jsonEncode(wordsAttempted),
        count: count,
        isActive: isNowActive,
        lastAttemptTimestamp: now,
      ),
      userId: activeUserId,
    );

    bool completedCycle = false;

    // If today just completed the required words and was not previously active
    if (!wasActive && isNowActive) {
      final streakLengthStr = await db.getAppConfigValue('streakLength');
      final streakLength = int.tryParse(streakLengthStr ?? '') ?? AppConfig.streakLength;
      final streakRewardStr = await db.getAppConfigValue('streakReward');
      final streakReward = int.tryParse(streakRewardStr ?? '') ?? AppConfig.streakReward;

      final eval = StreakEngine.evaluateActiveDayCompleted(
        currentStreak: resolvedStreak,
        lastActiveDateStr: streakState.lastActiveDateStr,
        today: now,
        lastSeenTimestamp: streakState.lastSeenTimestamp,
        streakLength: streakLength,
        streakReward: streakReward,
      );

      if (eval.isCycleCompleted) {
        completedCycle = true;
        await creditEngine.awardStreakReward(
          streakCycleId: todayStr,
          streakReward: streakReward,
        );
      }

      await db.updateStreakState(
        currentStreak: eval.newStreak,
        lastActiveDateStr: todayStr,
        lastSeenTimestamp: now,
      );
    } else {
      // Just update last seen timestamp
      await db.updateStreakState(
        currentStreak: resolvedStreak,
        lastActiveDateStr: streakState.lastActiveDateStr,
        lastSeenTimestamp: now,
      );
    }

    return completedCycle;
  }

  @override
  Future<void> checkAndResolveStreakMissedDays({DateTime? simulatedNow}) async {
    final now = simulatedNow ?? DateTime.now();
    final streakState = await db.getStreakState();

    if (!StreakEngine.isClockValid(now: now, lastSeenTimestamp: streakState.lastSeenTimestamp)) {
      return;
    }

    final resolvedStreak = StreakEngine.resolveStreakOnDate(
      currentStreak: streakState.currentStreak,
      lastActiveDateStr: streakState.lastActiveDateStr,
      today: now,
    );

    if (resolvedStreak != streakState.currentStreak) {
      await db.updateStreakState(
        currentStreak: resolvedStreak,
        lastActiveDateStr: streakState.lastActiveDateStr,
        lastSeenTimestamp: now,
      );
    }
  }
}
