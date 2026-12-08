import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/data/database/app_database.dart';
import 'package:spell_bd/data/providers.dart';
import 'package:spell_bd/data/repositories/word_repository.dart';
import 'package:spell_bd/domain/models/certificate_model.dart';
import 'package:spell_bd/domain/models/credit_ledger_entry.dart';
import 'package:spell_bd/domain/models/level_info.dart';
import 'package:spell_bd/domain/models/streak_info.dart';
import 'package:spell_bd/domain/models/word.dart';
import 'package:spell_bd/domain/models/word_progress.dart';
import 'package:spell_bd/domain/repositories/certificate_repository.dart';
import 'package:spell_bd/domain/repositories/credit_repository.dart';
import 'package:spell_bd/domain/repositories/streak_repository.dart';
import 'package:spell_bd/features/play/play_screen.dart';

class FakeCreditRepository implements CreditRepository {
  @override
  Future<int> getBalance() async => 3;
  @override
  Future<List<CreditLedgerEntry>> getLedgerHistory() async => [];
  @override
  Future<int> addTransaction({required int delta, required String type, required String refId}) async => 3;
  @override
  Future<bool> hasRewardBeenGranted(String refId) async => false;
}

class FakeStreakRepository implements StreakRepository {
  @override
  Future<StreakInfo> getStreakInfo({DateTime? simulatedNow}) async => const StreakInfo(
        currentStreak: 1,
        wordsTodayCount: 1,
        isTodayActive: false,
      );
  @override
  Future<bool> recordWordAttempt(String wordId, {DateTime? simulatedNow}) async => false;
  @override
  Future<void> checkAndResolveStreakMissedDays({DateTime? simulatedNow}) async {}
}

class FakeCertificateRepository implements CertificateRepository {
  @override
  Future<List<CertificateModel>> getCertificates() async => [];
  @override
  Future<bool> isMilestoneIssued(int milestone) async => false;
  @override
  Future<CertificateModel> issueCertificate({required int milestone, required String displayName}) async {
    return CertificateModel(
      id: 'SPL-$milestone-TEST01',
      milestone: milestone,
      issuedAt: DateTime.now(),
      displayName: displayName,
    );
  }
}

class FakeWordRepository implements WordRepository {
  final Word testWord;
  final List<WordProgress> recordedProgress = [];

  FakeWordRepository({required this.testWord});

  @override
  AppDatabase get db => throw UnimplementedError();

  @override
  Future<void> initializeDatabaseIfNeeded() async {}

  @override
  Future<List<Word>> getWordsForLevel(int level) async {
    return [testWord];
  }

  @override
  Future<Map<String, WordProgress>> getAllProgressMap() async {
    return {};
  }

  @override
  Future<int> getTotalMasteredCount({bool countPaidRetry = true}) async {
    return 0;
  }

  @override
  Future<List<Word>> getMissedWords() async => [];

  @override
  Future<List<DailyActivityTableData>> getRecentDailyActivities(int days) async => [];

  @override
  Future<void> recordAttempt({
    required String wordId,
    required bool isCorrect,
    required int attemptsInRound,
    bool isPaid = false,
  }) async {
    recordedProgress.add(
      WordProgress(
        wordId: wordId,
        status: isCorrect ? WordStatus.mastered : WordStatus.learning,
        attempts: attemptsInRound,
        missCount: isCorrect ? 0 : 1,
      ),
    );
  }

  @override
  Future<List<LevelInfo>> getLevelsInfo() async {
    return [];
  }
}

void main() {
  const sampleWord = Word(
    id: 'w_001',
    bangla: 'পানি',
    accepted: ['water'],
    level: 1,
    difficulty: 'easy',
    example: 'Drink pure water.',
  );

  testWidgets('PlayScreen covers all 3 attempts, hints, feedback, and exhausted dialog',
      (WidgetTester tester) async {
    final fakeRepo = FakeWordRepository(testWord: sampleWord);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          wordRepositoryProvider.overrideWithValue(fakeRepo),
          creditRepositoryProvider.overrideWithValue(FakeCreditRepository()),
          streakRepositoryProvider.overrideWithValue(FakeStreakRepository()),
          certificateRepositoryProvider.overrideWithValue(FakeCertificateRepository()),
        ],
        child: const MaterialApp(
          home: PlayScreen(),
        ),
      ),
    );

    // Initial pump and wait for frame callbacks
    await tester.pumpAndSettle();

    // Verify Bangla word is displayed
    expect(find.text('পানি'), findsOneWidget);
    expect(find.byType(TextField), findsOneWidget);

    // Initial state: 0 attempts used, hint button indicates (1 fail)
    expect(find.text('Hint (1 fail)'), findsOneWidget);

    // --- ATTEMPT 1: Submit wrong answer ---
    await tester.enterText(find.byType(TextField), 'wrong1');
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    // Feedback shows 2 attempts left
    expect(find.textContaining('2 attempts left'), findsOneWidget);
    // Hint button is now unlocked
    expect(find.text('Hint'), findsOneWidget);

    // Tap hint button
    await tester.tap(find.text('Hint'));
    await tester.pumpAndSettle();
    expect(find.textContaining('5 letters'), findsOneWidget);

    // --- ATTEMPT 2: Submit second wrong answer ---
    await tester.enterText(find.byType(TextField), 'wrong2');
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    // Feedback shows 1 attempt left
    expect(find.textContaining('1 attempt left'), findsOneWidget);
    // Hint should now reveal first letter
    expect(find.textContaining('W _ _ _ _'), findsOneWidget);

    // --- ATTEMPT 3: Submit third wrong answer ---
    await tester.enterText(find.byType(TextField), 'wrong3');
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    // Exhausted dialog should appear
    expect(find.text('Attempts Finished'), findsOneWidget);
    expect(find.text('water'), findsOneWidget);
    expect(find.text('Next (Free)'), findsOneWidget);
    expect(find.text('Retry (1 Credit)'), findsOneWidget);

    // Tap Retry (1 Credit) to open paid retry confirmation dialog
    await tester.tap(find.text('Retry (1 Credit)'));
    await tester.pumpAndSettle();

    // Verify Paid Retry confirmation dialog appears
    expect(find.text('Paid Retry'), findsOneWidget);
    expect(find.textContaining('Use 1 credit to try again?'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Use 1 Credit'), findsOneWidget);

    // Cancel the retry
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    // Tap Next (Free) to dismiss exhausted dialog
    await tester.tap(find.text('Next (Free)'));
    await tester.pumpAndSettle();
  });
}
