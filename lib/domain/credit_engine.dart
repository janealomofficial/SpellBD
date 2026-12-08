import '../core/config/app_config.dart';
import 'models/credit_ledger_entry.dart';
import 'repositories/credit_repository.dart';

class CreditEngine {
  final CreditRepository repository;

  CreditEngine({required this.repository});

  /// Evaluates whether to award credits for mastering a word:
  /// - Earn +2 credits (or configured amount) for HARD words.
  /// - Earn +1 credit for normal words if normalWordReward > 0.
  /// - Never reward the same word twice.
  Future<int?> evaluateWordMasteredReward({
    required String wordId,
    required String difficulty,
    int rewardAmount = AppConfig.hardWordReward,
    int normalWordReward = 0,
  }) async {
    final isHard = difficulty.toLowerCase() == 'hard';
    final reward = isHard ? rewardAmount : normalWordReward;
    if (reward <= 0) {
      return null;
    }

    final rewardKey = isHard ? 'hard_word_$wordId' : 'word_reward_$wordId';
    final alreadyGranted = await repository.hasRewardBeenGranted(rewardKey);
    if (alreadyGranted) {
      return null;
    }

    final newBalance = await repository.addTransaction(
      delta: reward,
      type: isHard ? 'hard_word_reward' : 'word_mastered_reward',
      refId: rewardKey,
    );
    return newBalance;
  }

  /// Attempts to spend credits for a paid retry.
  /// Throws StateError if balance is 0 or insufficient.
  Future<int> spendRetryCredit({
    required String wordId,
    int retryCost = AppConfig.retryCost,
  }) async {
    return repository.addTransaction(
      delta: -retryCost,
      type: 'retry_spend',
      refId: 'retry_$wordId',
    );
  }

  /// Awards credits upon completing a 7-day (or configured length) streak.
  Future<int> awardStreakReward({
    required String streakCycleId,
    int streakReward = AppConfig.streakReward,
  }) async {
    return repository.addTransaction(
      delta: streakReward,
      type: 'streak_reward',
      refId: 'streak_$streakCycleId',
    );
  }

  /// Verifies the mathematical invariant:
  /// Current Balance must strictly equal:
  /// startingCredits (3) + sum of ledger deltas (capped at maxBalance 100).
  static bool verifyLedgerInvariant({
    required int startingCredits,
    required int maxBalance,
    required List<CreditLedgerEntry> ledgerHistory,
    required int currentBalance,
  }) {
    // Sort oldest first for replay
    final sorted = List<CreditLedgerEntry>.from(ledgerHistory)
      ..sort((a, b) => a.id != null && b.id != null ? a.id!.compareTo(b.id!) : a.at.compareTo(b.at));

    int computed = startingCredits;
    for (final entry in sorted) {
      computed += entry.delta;
      if (computed > maxBalance) {
        computed = maxBalance;
      }
      if (computed < 0) {
        computed = 0;
      }
      if (computed != entry.balanceAfter) {
        return false;
      }
    }
    return computed == currentBalance;
  }
}
