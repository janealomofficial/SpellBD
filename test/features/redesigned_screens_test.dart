import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:spell_bd/data/database/app_database.dart';
import 'package:spell_bd/data/providers.dart';
import 'package:spell_bd/domain/models/credit_ledger_entry.dart';
import 'package:spell_bd/domain/models/learner_profile.dart';
import 'package:spell_bd/domain/models/level_info.dart';
import 'package:spell_bd/domain/models/reward_rules.dart';
import 'package:spell_bd/domain/models/streak_info.dart';
import 'package:spell_bd/domain/models/user.dart';
import 'package:spell_bd/domain/models/user_profile.dart';
import 'package:spell_bd/domain/models/word.dart';
import 'package:spell_bd/domain/repositories/auth_repository.dart';
import 'package:spell_bd/domain/repositories/profile_repository.dart';
import 'package:spell_bd/features/credits/credits_screen.dart';
import 'package:spell_bd/features/home/home_screen.dart';
import 'package:spell_bd/features/levels/levels_screen.dart';
import 'package:spell_bd/features/progress/progress_screen.dart';
import 'package:spell_bd/features/settings/settings_screen.dart';

class _FakeAuthRepository implements AuthRepository {
  final User _user = User(
    userId: 'u-1',
    displayName: 'Jane',
    email: 'jane@example.com',
    role: UserRole.learner,
    createdAt: DateTime(2026, 1, 1),
  );

  @override
  Future<User?> getCurrentUser() async => _user;

  @override
  Future<LearnerProfile?> getLearnerProfile(String userId) async => null;

  @override
  Future<void> lockLearnerName(String userId) async {}

  @override
  Future<User> login({required String email, required String password}) async => _user;

  @override
  Future<void> logout() async {}

  @override
  Future<User> registerLearner({
    required String displayName,
    required String email,
    required String password,
  }) async => _user;

  @override
  Future<void> updateDisplayName(String newName) async {}

  @override
  Future<void> updateLearnerProfile(LearnerProfile profile) async {}

  @override
  Stream<User?> watchCurrentUser() => Stream.value(_user);
}

class _FakeProfileRepository implements ProfileRepository {
  UserProfile profile = const UserProfile(
    displayName: 'Jane',
    hasCompletedOnboarding: true,
  );

  @override
  Future<UserProfile> getProfile() async => profile;

  @override
  Future<void> lockName() async {
    profile = profile.copyWith(isNameLocked: true);
  }

  @override
  Future<void> updateProfile(UserProfile updated) async {
    profile = updated;
  }
}

void main() {
  final sampleLevels = [
    const LevelInfo(
      level: 1,
      title: 'Foundation / ভিত্তি',
      totalWords: 70,
      masteredWords: 15,
      isUnlocked: true,
    ),
    const LevelInfo(
      level: 2,
      title: 'Everyday Words / দৈনন্দিন শব্দ',
      totalWords: 72,
      masteredWords: 0,
      isUnlocked: false,
    ),
  ];

  final sampleStats = ProgressStats(
    masteredCount: 15,
    totalAttempts: 20,
    accuracy: 75.0,
    missedWords: const [
      Word(
        id: 'w_01',
        bangla: 'বই',
        accepted: ['book'],
        level: 1,
        difficulty: 'easy',
        example: 'I read a book.',
      ),
    ],
    recentActivities: [
      DailyActivityTableData(
        userId: 'u-1',
        dateStr:
            '${DateTime.now().year.toString().padLeft(4, '0')}-${DateTime.now().month.toString().padLeft(2, '0')}-${DateTime.now().day.toString().padLeft(2, '0')}',
        wordsAttemptedJson: '["w_01"]',
        count: 6,
        isActive: false,
        lastAttemptTimestamp: DateTime.now(),
      ),
    ],
  );

  List<Override> buildBaseOverrides({_FakeProfileRepository? profileRepo}) {
    final pRepo = profileRepo ?? _FakeProfileRepository();
    return [
      authRepositoryProvider.overrideWithValue(_FakeAuthRepository()),
      profileRepositoryProvider.overrideWithValue(pRepo),
      userProfileProvider.overrideWith((ref) => pRepo.getProfile()),
      totalMasteredCountProvider.overrideWith((ref) async => 15),
      creditBalanceProvider.overrideWith((ref) async => 22),
      creditHistoryProvider.overrideWith(
        (ref) async => [
          CreditLedgerEntry(
            id: 1,
            delta: 1,
            type: 'word_mastered_reward',
            refId: 'word_reward_w_01',
            balanceAfter: 22,
            at: DateTime(2026, 12, 6, 10, 30),
          ),
        ],
      ),
      rewardRulesProvider.overrideWith(
        (ref) async => const RewardRules(
          retryCost: 1,
          hardWordReward: 2,
          streakLength: 7,
          streakReward: 10,
          activeDayMinWords: 10,
          maxBalance: 100,
        ),
      ),
      streakInfoProvider.overrideWith(
        (ref) async => const StreakInfo(
          currentStreak: 3,
          wordsTodayCount: 6,
          isTodayActive: false,
        ),
      ),
      levelsInfoProvider.overrideWith((ref) async => sampleLevels),
      progressStatsProvider.overrideWith((ref) async => sampleStats),
    ];
  }

  testWidgets('HomeScreen renders Daily challenge, weekly strip, and Your plan bento cards',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: buildBaseOverrides(),
        child: const MaterialApp(home: HomeScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Hello, Jane'), findsOneWidget);
    expect(find.text('22'), findsOneWidget);
    expect(find.text('Daily\nchallenge'), findsOneWidget);
    expect(find.text('Your plan'), findsOneWidget);
    expect(find.text('Continue\nSpelling'), findsOneWidget);
    expect(find.text('Tap to Play'), findsOneWidget);
    expect(find.text('Missed Words'), findsOneWidget);
  });

  testWidgets('SettingsScreen renders branded Profile hero card, mini stats, and preferences',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: buildBaseOverrides(),
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Profile & Settings'), findsOneWidget);
    expect(find.text('Jane'), findsOneWidget);
    expect(find.text('22 Coins'), findsOneWidget);
    expect(find.text('3/7'), findsOneWidget);
    expect(find.text('Sound Effects / শব্দ'), findsOneWidget);
    expect(find.text('Dark Mode / ডার্ক মোড'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Sign Out / লগআউট করুন'),
      250,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Sign Out / লগআউট করুন'), findsOneWidget);
  });

  testWidgets('ProgressScreen renders Learning Overview, chart tooltip, metric cards, and missed words',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: buildBaseOverrides(),
        child: const MaterialApp(home: ProgressScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Learning\nOverview'), findsOneWidget);
    expect(find.text('15 words'), findsOneWidget);
    expect(find.text('75%'), findsOneWidget);
    expect(find.textContaining('3-day learning streak!'), findsOneWidget);
    expect(find.text('বই'), findsOneWidget);
    expect(find.text('Review All Missed Words'), findsOneWidget);
  });

  testWidgets('LevelsScreen filters levels and toggles between stacked deck and Score View',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: buildBaseOverrides(),
        child: const MaterialApp(home: LevelsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Spelling Levels'), findsOneWidget);
    expect(find.text('22'), findsOneWidget);
    expect(find.text('Foundation / ভিত্তি'), findsOneWidget);
    expect(find.text('Everyday Words / দৈনন্দিন শব্দ'), findsOneWidget);

    // Filter unlocked only
    await tester.tap(find.text('Unlocked'));
    await tester.pumpAndSettle();
    expect(find.text('Foundation / ভিত্তি'), findsOneWidget);
    expect(find.text('Everyday Words / দৈনন্দিন শব্দ'), findsNothing);

    // Toggle to Score View
    await tester.tap(find.text('Score View'));
    await tester.pumpAndSettle();
    expect(find.text('Result'), findsOneWidget);
    expect(find.text('15/70'), findsOneWidget);
  });

  testWidgets('SettingsScreen opens profile picture picker and selects preset avatar',
      (WidgetTester tester) async {
    final profileRepo = _FakeProfileRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: buildBaseOverrides(profileRepo: profileRepo),
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Change Profile Picture'));
    await tester.pumpAndSettle();

    expect(find.text('Choose Profile Picture'), findsOneWidget);
    expect(find.text('Gallery / গ্যালারি'), findsOneWidget);
    expect(find.text('Camera / ক্যামেরা'), findsOneWidget);
    expect(find.text('Scholar'), findsOneWidget);

    await tester.tap(find.text('Scholar'));
    await tester.pumpAndSettle();

    expect(profileRepo.profile.avatarPath, 'preset:book');
  });

  testWidgets('CreditsScreen renders stitched Coin Wallet card without VISA and toggles visibility',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: buildBaseOverrides(),
        child: const MaterialApp(home: CreditsScreen()),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Coin Wallet'), findsOneWidget);
    expect(find.text('COIN CARD'), findsOneWidget);
    expect(find.text('Total Coin Balance'), findsOneWidget);
    expect(find.text('22'), findsOneWidget);
    expect(find.text('COINS'), findsOneWidget);
    expect(find.text('Earn Coins'), findsOneWidget);
    expect(find.text('VISA'), findsNothing);
    expect(find.text('Word Mastered Reward'), findsOneWidget);

    // Toggle hide balance
    await tester.tap(find.byTooltip('Hide balance'));
    await tester.pumpAndSettle();
    expect(find.text('••••'), findsOneWidget);
    expect(find.text('22'), findsNothing);
  });
}
