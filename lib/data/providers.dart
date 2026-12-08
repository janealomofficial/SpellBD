import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/config/app_config.dart';
import '../domain/credit_engine.dart';
import '../domain/game_engine.dart';
import '../domain/models/audit_log_entry.dart';
import '../domain/models/certificate_model.dart';
import '../domain/models/credit_ledger_entry.dart';
import '../domain/models/level_config.dart';
import '../domain/models/level_info.dart';
import '../domain/models/most_missed_word.dart';
import '../domain/models/reward_rules.dart';
import '../domain/models/round_state.dart';
import '../domain/models/streak_info.dart';
import '../domain/models/user.dart';
import '../domain/models/user_profile.dart';
import '../domain/models/word.dart';
import '../domain/models/word_progress.dart';
import '../domain/repositories/admin_repository.dart';
import '../domain/repositories/auth_repository.dart';
import '../domain/repositories/certificate_repository.dart';
import '../domain/repositories/credit_repository.dart';
import '../domain/repositories/profile_repository.dart';
import '../domain/repositories/streak_repository.dart';
import '../domain/repositories/word_author_repository.dart';
import 'database/app_database.dart';
import 'repositories/local_admin_repository.dart';
import 'repositories/local_auth_repository.dart';
import 'repositories/local_certificate_repository.dart';
import 'repositories/local_credit_repository.dart';
import 'repositories/local_profile_repository.dart';
import 'repositories/local_streak_repository.dart';
import 'repositories/local_word_author_repository.dart';
import 'repositories/word_repository.dart';

// --- Auth State & Providers ---

class AuthState {
  final User? user;
  final bool isLoading;
  final String? error;

  const AuthState({this.user, this.isLoading = false, this.error});

  bool get isAuthenticated => user != null;
  bool get isLearner => user?.isLearner ?? false;
  bool get isAuthor => user?.isAuthor ?? false;
  bool get isAdmin => user?.isAdmin ?? false;
}

class AuthNotifier extends StateNotifier<AuthState> {
  final AuthRepository _repo;

  AuthNotifier(this._repo) : super(const AuthState(isLoading: true)) {
    _loadUser();
  }

  Future<void> _loadUser() async {
    try {
      final user = await _repo.getCurrentUser();
      state = AuthState(user: user, isLoading: false);
    } catch (e) {
      state = AuthState(user: null, isLoading: false, error: e.toString());
    }
  }

  Future<void> register({
    required String displayName,
    required String email,
    required String password,
  }) async {
    state = AuthState(user: state.user, isLoading: true);
    try {
      await _repo.registerLearner(
        displayName: displayName,
        email: email,
        password: password,
      );
      state = AuthState(user: state.user, isLoading: false);
    } catch (e) {
      state = AuthState(user: state.user, isLoading: false, error: e.toString());
      rethrow;
    }
  }

  Future<User> login({
    required String email,
    required String password,
  }) async {
    state = AuthState(user: state.user, isLoading: true);
    try {
      final user = await _repo.login(email: email, password: password);
      state = AuthState(user: user, isLoading: false);
      return user;
    } catch (e) {
      state = const AuthState(user: null, isLoading: false);
      rethrow;
    }
  }

  Future<void> logout() async {
    state = const AuthState(isLoading: true);
    await _repo.logout();
    state = const AuthState(user: null, isLoading: false);
  }

  Future<void> updateDisplayName(String name) async {
    await _repo.updateDisplayName(name);
    final user = await _repo.getCurrentUser();
    state = AuthState(user: user, isLoading: false);
  }
}

// --- Database & Repository Providers ---

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return LocalAuthRepository(db: db);
});

final authStateProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  final repo = ref.watch(authRepositoryProvider);
  return AuthNotifier(repo);
});

final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider).user;
});

final wordRepositoryProvider = Provider<WordRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return WordRepository(db: db);
});

final creditRepositoryProvider = Provider<CreditRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return LocalCreditRepository(db: db);
});

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return LocalProfileRepository(db: db);
});

final userProfileProvider = FutureProvider<UserProfile>((ref) async {
  final repo = ref.watch(profileRepositoryProvider);
  return repo.getProfile();
});

final creditEngineProvider = Provider<CreditEngine>((ref) {
  final repo = ref.watch(creditRepositoryProvider);
  return CreditEngine(repository: repo);
});

final creditBalanceProvider = FutureProvider<int>((ref) async {
  final repo = ref.watch(creditRepositoryProvider);
  return repo.getBalance();
});

final creditLedgerProvider = FutureProvider<List<CreditLedgerEntry>>((ref) async {
  final repo = ref.watch(creditRepositoryProvider);
  return repo.getLedgerHistory();
});

final creditHistoryProvider = creditLedgerProvider;

final streakRepositoryProvider = Provider<StreakRepository>((ref) {
  final db = ref.watch(databaseProvider);
  final creditEngine = ref.watch(creditEngineProvider);
  return LocalStreakRepository(db: db, creditEngine: creditEngine);
});

final streakInfoProvider = FutureProvider<StreakInfo>((ref) async {
  final repo = ref.watch(streakRepositoryProvider);
  return repo.getStreakInfo();
});

final certificateRepositoryProvider = Provider<CertificateRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return LocalCertificateRepository(db: db);
});

final certificatesListProvider = FutureProvider<List<CertificateModel>>((ref) async {
  final repo = ref.watch(certificateRepositoryProvider);
  return repo.getCertificates();
});

final appInitProvider = FutureProvider<void>((ref) async {
  final repo = ref.watch(wordRepositoryProvider);
  await repo.initializeDatabaseIfNeeded();
});

final currentLevelProvider = StateProvider<int>((ref) => 1);

final totalMasteredCountProvider = FutureProvider<int>((ref) async {
  final repo = ref.watch(wordRepositoryProvider);
  return repo.getTotalMasteredCount();
});

final levelsInfoProvider = FutureProvider<List<LevelInfo>>((ref) async {
  final repo = ref.watch(wordRepositoryProvider);
  return repo.getLevelsInfo();
});

class ProgressStats {
  final int masteredCount;
  final int totalAttempts;
  final double accuracy;
  final List<Word> missedWords;
  final List<DailyActivityTableData> recentActivities;

  const ProgressStats({
    required this.masteredCount,
    required this.totalAttempts,
    required this.accuracy,
    required this.missedWords,
    required this.recentActivities,
  });
}

final progressStatsProvider = FutureProvider<ProgressStats>((ref) async {
  final repo = ref.watch(wordRepositoryProvider);
  final progressMap = await repo.getAllProgressMap();
  int totalAttempts = 0;
  int mastered = 0;
  for (final p in progressMap.values) {
    totalAttempts += p.attempts;
    if (p.status == WordStatus.mastered) {
      mastered++;
    }
  }
  final accuracy = totalAttempts > 0 ? (mastered / totalAttempts * 100).clamp(0.0, 100.0) : 0.0;
  final missedWords = await repo.getMissedWords();
  final recentActivities = await repo.getRecentDailyActivities(7);

  return ProgressStats(
    masteredCount: mastered,
    totalAttempts: totalAttempts,
    accuracy: accuracy,
    missedWords: missedWords,
    recentActivities: recentActivities,
  );
});

// --- Play Session State & Notifier ---

class PlayState {
  final GameEngine? engine;
  final RoundState? roundState;
  final bool isLoading;
  final String? errorMessage;
  final int currentLevel;
  final bool isReviewMode;

  const PlayState({
    this.engine,
    this.roundState,
    this.isLoading = true,
    this.errorMessage,
    this.currentLevel = 1,
    this.isReviewMode = false,
  });

  PlayState copyWith({
    GameEngine? engine,
    RoundState? roundState,
    bool? isLoading,
    String? errorMessage,
    int? currentLevel,
    bool? isReviewMode,
  }) {
    return PlayState(
      engine: engine ?? this.engine,
      roundState: roundState ?? this.roundState,
      isLoading: isLoading ?? this.isLoading,
      errorMessage: errorMessage,
      currentLevel: currentLevel ?? this.currentLevel,
      isReviewMode: isReviewMode ?? this.isReviewMode,
    );
  }
}

class PlayNotifier extends StateNotifier<PlayState> {
  final WordRepository repository;
  final CreditEngine creditEngine;
  final StreakRepository streakRepository;
  final CertificateRepository certificateRepository;
  final Ref ref;

  PlayNotifier({
    required this.repository,
    required this.creditEngine,
    required this.streakRepository,
    required this.certificateRepository,
    required this.ref,
  }) : super(const PlayState());

  Future<void> initGameSession(int level) async {
    state = state.copyWith(isLoading: true, currentLevel: level);

    final words = await repository.getWordsForLevel(level);
    if (words.isEmpty) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'No words available for Level $level.',
      );
      return;
    }

    final progressMap = await repository.getAllProgressMap();
    final masteredWordIds = progressMap.entries
        .where((e) => e.value.status == WordStatus.mastered)
        .map((e) => e.key)
        .toSet();

    // Pick first word
    final firstWord = words.first;

    final engine = GameEngine(
      initialWord: firstWord,
      initialMasteredWordIds: masteredWordIds,
    );

    // If first word happens to be already mastered, select through pool
    final preferredFirst = engine.selectNextWordFromPool(
      currentLevelWords: words,
      progressMap: progressMap,
    );

    if (preferredFirst != null && preferredFirst.id != firstWord.id) {
      engine.startNextRound(preferredFirst);
    }

    state = PlayState(
      engine: engine,
      roundState: engine.currentRound,
      isLoading: false,
      currentLevel: level,
      isReviewMode: false,
    );
  }

  Future<void> initReviewSession() async {
    state = state.copyWith(isLoading: true, isReviewMode: true, currentLevel: 0);

    final missedWords = await repository.getMissedWords();
    if (missedWords.isEmpty) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: 'No missed words to review! You have mastered all words practiced so far! / কোনো ভুল বানান নেই!',
      );
      return;
    }

    final progressMap = await repository.getAllProgressMap();
    final masteredWordIds = progressMap.entries
        .where((e) => e.value.status == WordStatus.mastered)
        .map((e) => e.key)
        .toSet();

    final engine = GameEngine(
      initialWord: missedWords.first,
      initialMasteredWordIds: masteredWordIds,
    );

    state = PlayState(
      engine: engine,
      roundState: engine.currentRound,
      isLoading: false,
      currentLevel: 0,
      isReviewMode: true,
    );
  }

  void submitAttempt(String answer) async {
    final engine = state.engine;
    if (engine == null) return;

    final updatedRound = engine.submitAttempt(answer);
    state = state.copyWith(roundState: updatedRound);

    // If won or exhausted, record progress in local Drift database
    if (updatedRound.isWon || updatedRound.isExhausted) {
      try {
        await repository.recordAttempt(
          wordId: updatedRound.word.id,
          isCorrect: updatedRound.isWon,
          attemptsInRound: updatedRound.attemptsUsed,
          isPaid: updatedRound.isPaidAttempt,
        );
      } catch (e, stack) {
        debugPrint('Error recording word attempt: $e\n$stack');
      }

      if (updatedRound.isWon) {
        try {
          // Evaluate word reward with dynamic config (+2 for hard, +1 for normal words)
          final rules = await ref.read(rewardRulesProvider.future);
          await creditEngine.evaluateWordMasteredReward(
            wordId: updatedRound.word.id,
            difficulty: updatedRound.word.difficulty,
            rewardAmount: rules.hardWordReward,
            normalWordReward: 1,
          );
        } catch (e, stack) {
          debugPrint('Error evaluating word reward: $e\n$stack');
        }

        ref.invalidate(creditBalanceProvider);
        ref.invalidate(creditLedgerProvider);
        ref.invalidate(totalMasteredCountProvider);
        ref.invalidate(levelsInfoProvider);

        // Check 500 / 1000 certificate milestones
        try {
          final totalMastered = await repository.getTotalMasteredCount(
            countPaidRetry: AppConfig.countPaidRetryTowardCertificate,
          );
          for (final milestone in AppConfig.certificateMilestones) {
            if (totalMastered >= milestone) {
              final isIssued = await certificateRepository.isMilestoneIssued(milestone);
              if (!isIssued) {
                final profile = await repository.db.getUserProfile();
                await certificateRepository.issueCertificate(
                  milestone: milestone,
                  displayName: profile.displayName,
                );
                ref.invalidate(certificatesListProvider);
              }
            }
          }
        } catch (e, stack) {
          debugPrint('Error checking certificate milestones: $e\n$stack');
        }
      }

      // Record towards daily streak activity
      try {
        final streakCycleCompleted = await streakRepository.recordWordAttempt(updatedRound.word.id);
        ref.invalidate(streakInfoProvider);
        if (streakCycleCompleted) {
          ref.invalidate(creditBalanceProvider);
          ref.invalidate(creditLedgerProvider);
        }
      } catch (e, stack) {
        debugPrint('Error recording streak activity: $e\n$stack');
      }
    }
  }

  /// Deducts retry credits and grants 1 extra attempt for the current exhausted word.
  Future<bool> retryWithPaidCredit() async {
    final engine = state.engine;
    if (engine == null || !engine.currentRound.isExhausted) {
      return false;
    }

    try {
      final rules = await ref.read(rewardRulesProvider.future);
      await creditEngine.spendRetryCredit(
        wordId: engine.currentRound.word.id,
        retryCost: rules.retryCost,
      );
      ref.invalidate(creditBalanceProvider);
      ref.invalidate(creditLedgerProvider);

      final updatedRound = engine.grantPaidAttempt();
      state = state.copyWith(roundState: updatedRound);
      return true;
    } catch (_) {
      return false;
    }
  }

  void toggleHint() {
    final engine = state.engine;
    if (engine == null) return;
    final updatedRound = engine.toggleHint();
    state = state.copyWith(roundState: updatedRound);
  }

  void skipWord() async {
    final engine = state.engine;
    if (engine == null) return;

    final updatedRound = engine.skipWord();
    state = state.copyWith(roundState: updatedRound);

    await repository.recordAttempt(
      wordId: updatedRound.word.id,
      isCorrect: false,
      attemptsInRound: updatedRound.attemptsUsed,
    );

    await loadNextWord();
  }

  Future<void> loadNextWord() async {
    final engine = state.engine;
    if (engine == null) return;

    if (state.isReviewMode) {
      final missedWords = await repository.getMissedWords();
      final remaining = missedWords.where((w) => !engine.masteredWordIds.contains(w.id)).toList();
      if (remaining.isEmpty) {
        state = state.copyWith(
          errorMessage: 'Review session complete! You have cleared all missed words! / সমস্ত ভুল বানান সম্পন্ন!',
        );
        return;
      }

      final candidates = remaining.where((w) => w.id != engine.currentRound.word.id).toList();
      final nextWord = candidates.isNotEmpty ? candidates.first : remaining.first;
      final updatedRound = engine.startNextRound(nextWord);
      state = state.copyWith(roundState: updatedRound);
      return;
    }

    final words = await repository.getWordsForLevel(state.currentLevel);
    final progressMap = await repository.getAllProgressMap();

    final nextWord = engine.selectNextWordFromPool(
      currentLevelWords: words,
      progressMap: progressMap,
    );

    if (nextWord != null) {
      final updatedRound = engine.startNextRound(nextWord);
      state = state.copyWith(roundState: updatedRound);
    }
  }
}

final playNotifierProvider =
    StateNotifierProvider<PlayNotifier, PlayState>((ref) {
  final repo = ref.watch(wordRepositoryProvider);
  final creditEngine = ref.watch(creditEngineProvider);
  final streakRepo = ref.watch(streakRepositoryProvider);
  final certRepo = ref.watch(certificateRepositoryProvider);
  return PlayNotifier(
    repository: repo,
    creditEngine: creditEngine,
    streakRepository: streakRepo,
    certificateRepository: certRepo,
    ref: ref,
  );
});

// --- Word Authoring Providers ---

final wordAuthorRepositoryProvider = Provider<WordAuthorRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return LocalWordAuthorRepository(db: db);
});

class WordFilterState {
  final String searchQuery;
  final int? level;
  final String? difficulty;
  final bool? isActive;

  const WordFilterState({
    this.searchQuery = '',
    this.level,
    this.difficulty,
    this.isActive,
  });

  WordFilterState copyWith({
    String? searchQuery,
    int? level,
    String? difficulty,
    bool? isActive,
    bool clearLevel = false,
    bool clearDifficulty = false,
    bool clearActive = false,
  }) {
    return WordFilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      level: clearLevel ? null : (level ?? this.level),
      difficulty: clearDifficulty ? null : (difficulty ?? this.difficulty),
      isActive: clearActive ? null : (isActive ?? this.isActive),
    );
  }
}

final authorWordFilterProvider = StateProvider<WordFilterState>((ref) {
  return const WordFilterState();
});

final authorWordsListProvider = FutureProvider<List<Word>>((ref) async {
  final repo = ref.watch(wordAuthorRepositoryProvider);
  final filter = ref.watch(authorWordFilterProvider);
  return repo.getAuthorWords(
    searchQuery: filter.searchQuery.isNotEmpty ? filter.searchQuery : null,
    level: filter.level,
    difficulty: filter.difficulty,
    isActive: filter.isActive,
  );
});

final mostMissedWordsProvider = FutureProvider<List<MostMissedWord>>((ref) async {
  final repo = ref.watch(wordAuthorRepositoryProvider);
  return repo.getMostMissedWords();
});

// --- Admin Module Providers ---

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return LocalAdminRepository(db: db);
});

class AdminUsersFilter {
  final String query;
  final String? role;
  final String? status;

  const AdminUsersFilter({this.query = '', this.role, this.status});

  AdminUsersFilter copyWith({
    String? query,
    String? role,
    String? status,
    bool clearRole = false,
    bool clearStatus = false,
  }) {
    return AdminUsersFilter(
      query: query ?? this.query,
      role: clearRole ? null : (role ?? this.role),
      status: clearStatus ? null : (status ?? this.status),
    );
  }
}

final adminUsersFilterProvider = StateProvider<AdminUsersFilter>((ref) {
  return const AdminUsersFilter();
});

final adminUsersListProvider = FutureProvider<List<User>>((ref) async {
  final repo = ref.watch(adminRepositoryProvider);
  final filter = ref.watch(adminUsersFilterProvider);
  return repo.getUsers(
    query: filter.query.isNotEmpty ? filter.query : null,
    role: filter.role,
    status: filter.status,
  );
});

final levelConfigsProvider = FutureProvider<List<LevelConfig>>((ref) async {
  final repo = ref.watch(adminRepositoryProvider);
  return repo.getLevelConfigs();
});

final rewardRulesProvider = FutureProvider<RewardRules>((ref) async {
  final repo = ref.watch(adminRepositoryProvider);
  return repo.getRewardRules();
});

class AuditLogFilter {
  final String? actionType;
  final String? userId;
  final String query;
  final DateTime? fromDate;
  final DateTime? toDate;

  const AuditLogFilter({
    this.actionType,
    this.userId,
    this.query = '',
    this.fromDate,
    this.toDate,
  });

  AuditLogFilter copyWith({
    String? actionType,
    String? userId,
    String? query,
    DateTime? fromDate,
    DateTime? toDate,
    bool clearActionType = false,
    bool clearUserId = false,
    bool clearDates = false,
  }) {
    return AuditLogFilter(
      actionType: clearActionType ? null : (actionType ?? this.actionType),
      userId: clearUserId ? null : (userId ?? this.userId),
      query: query ?? this.query,
      fromDate: clearDates ? null : (fromDate ?? this.fromDate),
      toDate: clearDates ? null : (toDate ?? this.toDate),
    );
  }
}

final auditLogFilterProvider = StateProvider<AuditLogFilter>((ref) {
  return const AuditLogFilter();
});

final auditLogsListProvider = FutureProvider<List<AuditLogEntry>>((ref) async {
  final repo = ref.watch(adminRepositoryProvider);
  final filter = ref.watch(auditLogFilterProvider);
  return repo.getAuditLogs(
    actionType: filter.actionType,
    userId: filter.userId,
    query: filter.query.isNotEmpty ? filter.query : null,
    fromDate: filter.fromDate,
    toDate: filter.toDate,
  );
});
