import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/core/config/app_config.dart';
import 'package:spell_bd/domain/credit_engine.dart';
import 'package:spell_bd/domain/game_engine.dart';
import 'package:spell_bd/domain/models/credit_ledger_entry.dart';
import 'package:spell_bd/domain/models/word.dart';
import 'package:spell_bd/domain/repositories/credit_repository.dart';

class MockCreditRepository implements CreditRepository {
  int balance;
  final List<CreditLedgerEntry> history = [];
  final Set<String> grantedRewards = {};

  MockCreditRepository({this.balance = AppConfig.startingCredits});

  @override
  Future<int> getBalance() async => balance;

  @override
  Future<List<CreditLedgerEntry>> getLedgerHistory() async => List.unmodifiable(history);

  @override
  Future<int> addTransaction({
    required int delta,
    required String type,
    required String refId,
  }) async {
    if (delta < 0 && (balance + delta) < 0) {
      throw StateError('Insufficient credits');
    }

    balance += delta;
    if (balance > AppConfig.maxBalance) {
      balance = AppConfig.maxBalance;
    }
    if (balance < 0) {
      balance = 0;
    }

    grantedRewards.add(refId);

    final entry = CreditLedgerEntry(
      id: history.length + 1,
      delta: delta,
      type: type,
      refId: refId,
      balanceAfter: balance,
      at: DateTime.now(),
    );
    history.add(entry);

    return balance;
  }

  @override
  Future<bool> hasRewardBeenGranted(String refId) async {
    return grantedRewards.contains(refId);
  }
}

void main() {
  group('CreditEngine & Economy Tests', () {
    late MockCreditRepository mockRepo;
    late CreditEngine engine;

    setUp(() {
      mockRepo = MockCreditRepository(balance: AppConfig.startingCredits);
      engine = CreditEngine(repository: mockRepo);
    });

    test('Initial starting credits equals AppConfig.startingCredits (3)', () async {
      expect(await mockRepo.getBalance(), equals(3));
    });

    test('Hard word reward: awards +2 credits FIRST time only', () async {
      // Easy word: no reward
      final easyReward = await engine.evaluateWordMasteredReward(
        wordId: 'easy_01',
        difficulty: 'easy',
      );
      expect(easyReward, isNull);
      expect(await mockRepo.getBalance(), equals(3));

      // Medium word: no reward
      final medReward = await engine.evaluateWordMasteredReward(
        wordId: 'med_01',
        difficulty: 'medium',
      );
      expect(medReward, isNull);
      expect(await mockRepo.getBalance(), equals(3));

      // Hard word: awards +2 credits
      final hardReward = await engine.evaluateWordMasteredReward(
        wordId: 'hard_01',
        difficulty: 'hard',
      );
      expect(hardReward, equals(5)); // 3 + 2 = 5
      expect(await mockRepo.getBalance(), equals(5));

      // Same hard word mastered second time: never rewarded twice
      final hardReward2 = await engine.evaluateWordMasteredReward(
        wordId: 'hard_01',
        difficulty: 'hard',
      );
      expect(hardReward2, isNull);
      expect(await mockRepo.getBalance(), equals(5));
    });

    test('Paid retry: costs 1 credit and throws when balance is 0', () async {
      final repo = MockCreditRepository(balance: 1);
      final creditEngine = CreditEngine(repository: repo);

      // Spend 1 credit
      final balAfter = await creditEngine.spendRetryCredit(wordId: 'w_01');
      expect(balAfter, equals(0));

      // Next retry attempt fails due to insufficient credits
      expect(
        () => creditEngine.spendRetryCredit(wordId: 'w_02'),
        throwsA(isA<StateError>()),
      );
    });

    test('GameEngine paid retry gives exactly ONE attempt and sets isPaidAttempt flag', () {
      const testWord = Word(
        id: 'w_test',
        bangla: 'জল',
        accepted: ['water'],
        level: 1,
        difficulty: 'easy',
        example: 'Drink fresh water.',
      );

      final game = GameEngine(initialWord: testWord);

      // Exhaust 3 free attempts
      game.submitAttempt('wrong1');
      game.submitAttempt('wrong2');
      game.submitAttempt('wrong3');
      expect(game.currentRound.isExhausted, isTrue);
      expect(game.currentRound.attemptsRemaining, equals(0));
      expect(game.currentRound.isPaidAttempt, isFalse);

      // Grant paid attempt
      game.grantPaidAttempt();
      expect(game.currentRound.isPlaying, isTrue);
      expect(game.currentRound.attemptsRemaining, equals(1));
      expect(game.currentRound.isPaidAttempt, isTrue);

      // Correct answer on paid retry masters word
      game.submitAttempt('water');
      expect(game.currentRound.isWon, isTrue);
      expect(game.currentRound.isPaidAttempt, isTrue);
    });

    test('Balance cap: credits never exceed AppConfig.maxBalance (100)', () async {
      final repo = MockCreditRepository(balance: 95);
      final creditEngine = CreditEngine(repository: repo);

      // Streak reward awards 10 credits, but balance caps at 100
      final bal = await creditEngine.awardStreakReward(streakCycleId: 'cycle_1');
      expect(bal, equals(100));
      expect(await repo.getBalance(), equals(100));

      // Extra hard word reward discarded beyond cap
      final bal2 = await creditEngine.evaluateWordMasteredReward(
        wordId: 'extra_hard',
        difficulty: 'hard',
      );
      expect(bal2, equals(100));
      expect(await repo.getBalance(), equals(100));
    });

    test('Credit ledger invariant holds across mixed rewards, retries, and cap', () {
      final now = DateTime.now();
      final history = <CreditLedgerEntry>[
        CreditLedgerEntry(id: 1, delta: 2, type: 'hard_word', refId: 'w1', balanceAfter: 5, at: now),
        CreditLedgerEntry(id: 2, delta: -1, type: 'retry', refId: 'r1', balanceAfter: 4, at: now),
        CreditLedgerEntry(id: 3, delta: 10, type: 'streak', refId: 's1', balanceAfter: 14, at: now),
        CreditLedgerEntry(id: 4, delta: 90, type: 'dev', refId: 'd1', balanceAfter: 100, at: now), // Capped at 100
      ];

      final isValid = CreditEngine.verifyLedgerInvariant(
        startingCredits: 3,
        maxBalance: 100,
        ledgerHistory: history,
        currentBalance: 100,
      );
      expect(isValid, isTrue);

      // Corrupted balance must fail invariant check
      final isInvalid = CreditEngine.verifyLedgerInvariant(
        startingCredits: 3,
        maxBalance: 100,
        ledgerHistory: history,
        currentBalance: 99, // Mismatched
      );
      expect(isInvalid, isFalse);
    });
  });
}
