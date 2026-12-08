import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_constants.dart';
import '../../core/widgets/user_avatar.dart';
import '../../data/database/app_database.dart';
import '../../data/providers.dart';
import '../../domain/models/level_info.dart';

// TODO: Firebase Sync - sync home stats with Firestore on launch

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final masteredCountAsync = ref.watch(totalMasteredCountProvider);
    final currentLevel = ref.watch(currentLevelProvider);
    final creditBalanceAsync = ref.watch(creditBalanceProvider);
    final streakInfoAsync = ref.watch(streakInfoProvider);
    final profileAsync = ref.watch(userProfileProvider);
    final statsAsync = ref.watch(progressStatsProvider);
    final levelsAsync = ref.watch(levelsInfoProvider);
    final authState = ref.watch(authStateProvider);

    final user = authState.user;
    final displayName =
        user?.displayName ?? profileAsync.value?.displayName ?? 'Learner';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // If onboarding is not completed, navigate to onboarding screen
    profileAsync.whenData((profile) {
      if (!profile.hasCompletedOnboarding) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            context.go('/onboarding');
          }
        });
      }
    });

    final now = DateTime.now();
    final todayFormatted = DateFormat('d MMM').format(now);
    final streak = streakInfoAsync.valueOrNull;
    final streakDays = streak?.currentStreak ?? 0;
    final wordsToday = streak?.wordsTodayCount ?? 0;
    final activities = statsAsync.valueOrNull?.recentActivities ?? const [];
    final missedCount = statsAsync.valueOrNull?.missedWords.length ?? 0;
    final masteredCount = masteredCountAsync.valueOrNull ?? 0;
    final levels = levelsAsync.valueOrNull ?? const <LevelInfo>[];
    final currentLevelInfo = levels
        .where((l) => l.level == currentLevel)
        .firstOrNull;
    final coins = creditBalanceAsync.valueOrNull;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0E121D)
          : const Color(0xFFF6F7FB),
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(totalMasteredCountProvider);
            ref.invalidate(levelsInfoProvider);
            ref.invalidate(creditBalanceProvider);
            ref.invalidate(streakInfoProvider);
            ref.invalidate(progressStatsProvider);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 112),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Clean Top Header (Avatar | Hello, Name + Date | Wallet Pill)
                _buildHeader(
                  context: context,
                  isDark: isDark,
                  displayName: displayName,
                  avatarPath: profileAsync.value?.avatarPath,
                  todayFormatted: todayFormatted,
                  coins: coins,
                ),
                const SizedBox(height: 20),

                // 2. Hero "Daily challenge" Lavender Card
                _buildDailyChallengeCard(
                  context: context,
                  currentLevel: currentLevel,
                  wordsToday: wordsToday,
                  streakDays: streakDays,
                  masteredCount: masteredCount,
                  onTap: () => context.push('/play'),
                ),
                const SizedBox(height: 18),

                // 3. 7-Day Weekly Strip
                _buildWeeklyStrip(
                  context: context,
                  isDark: isDark,
                  now: now,
                  activities: activities,
                ),
                const SizedBox(height: 24),

                // 4. "Your plan" Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      'Your plan',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: isDark ? Colors.white : const Color(0xFF141720),
                      ),
                    ),
                    TextButton.icon(
                      onPressed: () => context.go('/levels'),
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        visualDensity: VisualDensity.compact,
                      ),
                      icon: const Icon(Icons.grid_view_rounded, size: 16),
                      label: const Text(
                        'All Levels',
                        style: TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // 5. Full-width "Continue Spelling" Hero Plan Card + 2 Cards Below
                _buildContinuePlanCard(
                  context: context,
                  currentLevel: currentLevel,
                  levelInfo: currentLevelInfo,
                  masteredCount: masteredCount,
                  isMasteredLoading: masteredCountAsync.isLoading,
                  onTap: () => context.push('/play'),
                ),
                const SizedBox(height: 14),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(
                        child: _buildReviewPlanCard(
                          context: context,
                          missedCount: missedCount,
                          onTap: () {
                            ref
                                .read(playNotifierProvider.notifier)
                                .initReviewSession();
                            context.push('/play');
                          },
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: _buildQuickActionsPinkCard(
                          context: context,
                          coins: coins,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader({
    required BuildContext context,
    required bool isDark,
    required String displayName,
    required String? avatarPath,
    required String todayFormatted,
    required int? coins,
  }) {
    final textPrimary = isDark ? Colors.white : const Color(0xFF141720);
    final textMuted = isDark ? Colors.white60 : const Color(0xFF6B7280);

    return Row(
      children: [
        // Profile Avatar -> Settings & Profile
        Tooltip(
          message: 'Profile & Settings / প্রোফাইল ও সেটিংস',
          child: InkWell(
            onTap: () => context.push('/settings'),
            borderRadius: BorderRadius.circular(24),
            child: Container(
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFF9F85F7).withValues(alpha: 0.45),
                  width: 2,
                ),
              ),
              child: UserAvatar(
                displayName: displayName,
                avatarPath: avatarPath,
                radius: 20,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),

        // Center Greeting + Date + App Name
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Hello, $displayName',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: textPrimary,
                ),
              ),
              Text(
                'Today $todayFormatted • SpellBD',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: textMuted,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),

        // Right Wallet Coins Pill -> Credits Wallet
        Tooltip(
          message: 'Credits Wallet',
          child: InkWell(
            onTap: () => context.push('/credits'),
            borderRadius: BorderRadius.circular(22),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1B2232) : Colors.white,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.08)
                      : const Color(0xFFE5E7EB),
                ),
                boxShadow: isDark
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.04),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.monetization_on_rounded,
                    size: 18,
                    color: Color(0xFFF59E0B),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    coins != null ? '$coins' : '...',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: textPrimary,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDailyChallengeCard({
    required BuildContext context,
    required int currentLevel,
    required int wordsToday,
    required int streakDays,
    required int masteredCount,
    required VoidCallback onTap,
  }) {
    final target = AppConstants.totalMilestoneWords;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFC8BAFC),
              Color(0xFFA78BFA),
            ],
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFA78BFA).withValues(alpha: 0.28),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Decorative 3D-inspired floating geometric shapes on top-right
            Positioned(
              right: -14,
              top: 8,
              bottom: 8,
              width: 128,
              child: IgnorePointer(
                child: _buildHeroGeometricArt(),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 22, 118, 22),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Daily\nchallenge',
                    style: TextStyle(
                      fontSize: 27,
                      height: 1.05,
                      fontWeight: FontWeight.w800,
                      letterSpacing: -0.5,
                      color: Color(0xFF141720),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Today: $wordsToday/10 words • Level $currentLevel',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF141720).withValues(alpha: 0.78),
                    ),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      // Stacked mini stat badges echoing avatar cluster in reference
                      SizedBox(
                        width: 82,
                        height: 32,
                        child: Stack(
                          children: [
                            Positioned(
                              left: 0,
                              child: _miniCircleBadge(
                                bgColor: const Color(0xFFFF8A2B),
                                child: const Icon(
                                  Icons.local_fire_department_rounded,
                                  size: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                            Positioned(
                              left: 22,
                              child: _miniCircleBadge(
                                bgColor: const Color(0xFF141720),
                                child: Text(
                                  '$streakDays/7',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                            Positioned(
                              left: 44,
                              child: _miniCircleBadge(
                                bgColor: const Color(0xFF6D28D9),
                                child: Text(
                                  '$masteredCount',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF141720),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.play_arrow_rounded,
                              size: 15,
                              color: Colors.white,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              '$masteredCount/$target',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _miniCircleBadge({required Color bgColor, required Widget child}) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: bgColor,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }

  Widget _buildHeroGeometricArt() {
    return Stack(
      alignment: Alignment.center,
      children: [
        Positioned(
          right: 12,
          top: 4,
          child: Transform.rotate(
            angle: 0.45,
            child: Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFA726), Color(0xFFFF6D00)],
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.14),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: const BoxDecoration(
                    color: Color(0xFFB35000),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ),
          ),
        ),
        Positioned(
          left: 10,
          top: 30,
          child: Transform.rotate(
            angle: -0.35,
            child: Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: const Color(0xFF282E3D),
                borderRadius: BorderRadius.circular(18),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(
                  Icons.spellcheck_rounded,
                  color: Colors.white70,
                  size: 20,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: 22,
          top: 54,
          child: Container(
            width: 52,
            height: 44,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFE9E4F5), Color(0xFFB6AFC9)],
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
          ),
        ),
        Positioned(
          left: 14,
          bottom: 10,
          child: Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: const Color(0xFFFDE047),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.12),
                  blurRadius: 6,
                ),
              ],
            ),
            child: Center(
              child: Container(
                width: 12,
                height: 12,
                decoration: const BoxDecoration(
                  color: Color(0xFFCA8A04),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ),
        Positioned(
          right: 10,
          bottom: 4,
          child: Container(
            width: 44,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF9F968E),
              borderRadius: BorderRadius.circular(16),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWeeklyStrip({
    required BuildContext context,
    required bool isDark,
    required DateTime now,
    required List<DailyActivityTableData> activities,
  }) {
    // Build Sun .. Sat for the current week
    final daysSinceSunday = now.weekday % 7;
    final sunday = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: daysSinceSunday));

    final dayLetters = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
    final activeDateSet = activities
        .where((a) => a.count > 0)
        .map((a) => a.dateStr)
        .toSet();

    return Row(
      children: List.generate(7, (i) {
        final date = sunday.add(Duration(days: i));
        final dateStr =
            '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
        final isToday =
            date.year == now.year && date.month == now.month && date.day == now.day;
        final hasActivity = activeDateSet.contains(dateStr);

        final selectedBg =
            isDark ? const Color(0xFFA78BFA) : const Color(0xFF141720);
        final selectedFg = isDark ? const Color(0xFF141720) : Colors.white;
        final normalBg = isDark ? const Color(0xFF1A2030) : Colors.white;
        final normalFg = isDark ? Colors.white : const Color(0xFF141720);
        final mutedFg = isDark ? Colors.white54 : const Color(0xFF6B7280);

        return Expanded(
          child: Padding(
            padding: EdgeInsets.only(right: i < 6 ? 6 : 0),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: isToday ? selectedBg : normalBg,
                borderRadius: BorderRadius.circular(22),
                border: isToday
                    ? null
                    : Border.all(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.08)
                            : const Color(0xFFE5E7EB),
                      ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isToday
                          ? selectedFg
                          : (hasActivity
                              ? const Color(0xFF10B981)
                              : Colors.grey.withValues(alpha: 0.35)),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    dayLetters[i],
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: isToday ? FontWeight.w700 : FontWeight.w500,
                      color: isToday ? selectedFg.withValues(alpha: 0.85) : mutedFg,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${date.day}',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: isToday ? selectedFg : normalFg,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }

  Widget _buildContinuePlanCard({
    required BuildContext context,
    required int currentLevel,
    required LevelInfo? levelInfo,
    required int masteredCount,
    required bool isMasteredLoading,
    required VoidCallback onTap,
  }) {
    final target = AppConstants.totalMilestoneWords;
    final progress = (masteredCount / target).clamp(0.0, 1.0);
    final percent = (progress * 100).toInt();
    final lvlMastered = levelInfo?.masteredWords ?? 0;
    final lvlTotal = levelInfo?.totalWords ?? 0;
    final lvlTitle = levelInfo?.title.isNotEmpty == true
        ? levelInfo!.title.split('/').first.trim()
        : 'Level $currentLevel';

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(28),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFFCA6B),
              Color(0xFFFFB243),
            ],
          ),
          borderRadius: BorderRadius.circular(28),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFBE55).withValues(alpha: 0.28),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.5),
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Text(
                          'Level $currentLevel • $lvlTitle',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF141720),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Continue\nSpelling',
                        style: TextStyle(
                          fontSize: 22,
                          height: 1.08,
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.3,
                          color: Color(0xFF141720),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        isMasteredLoading
                            ? 'Loading mastery...'
                            : '$masteredCount / $target words mastered',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color:
                              const Color(0xFF141720).withValues(alpha: 0.8),
                        ),
                      ),
                      if (lvlTotal > 0) ...[
                        const SizedBox(height: 2),
                        Text(
                          'Level stage: $lvlMastered / $lvlTotal words',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF141720)
                                .withValues(alpha: 0.66),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                // Prominent Vocabulary Mastery Ring on the right
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.36),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 86,
                        height: 86,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            SizedBox(
                              width: 86,
                              height: 86,
                              child: CircularProgressIndicator(
                                value: progress,
                                strokeWidth: 8,
                                strokeCap: StrokeCap.round,
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.72),
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Color(0xFF141720),
                                ),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  '$percent%',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                    color: Color(0xFF141720),
                                  ),
                                ),
                                Text(
                                  '$masteredCount/$target',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF141720)
                                        .withValues(alpha: 0.7),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Mastery',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF141720),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Full-width Primary "Tap to Play" CTA Button
            Container(
              width: double.infinity,
              height: 54,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                color: const Color(0xFF141720),
                borderRadius: BorderRadius.circular(27),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.18),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.play_arrow_rounded,
                    size: 24,
                    color: Colors.white,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Tap to Play',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.2,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 6),
                  Icon(
                    Icons.arrow_forward_rounded,
                    size: 18,
                    color: Colors.white70,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildReviewPlanCard({
    required BuildContext context,
    required int missedCount,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(26),
      child: Container(
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: const Color(0xFFA6D2FF),
          borderRadius: BorderRadius.circular(26),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFA6D2FF).withValues(alpha: 0.28),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Soft 3D sphere decoration bottom right
            Positioned(
              right: -12,
              bottom: -10,
              child: IgnorePointer(
                child: SizedBox(
                  width: 82,
                  height: 82,
                  child: Stack(
                    children: [
                      Positioned(
                        right: 2,
                        top: 4,
                        child: Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                const Color(0xFFFDE8DC),
                                const Color(0xFFE7BAAD),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.1),
                                blurRadius: 8,
                              ),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 6,
                        bottom: 8,
                        child: Container(
                          width: 30,
                          height: 30,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [Color(0xFF81B29A), Color(0xFF3D5A58)],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        right: 16,
                        bottom: 10,
                        child: Container(
                          width: 16,
                          height: 16,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFE07A5F),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.45),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      'Review',
                      style: TextStyle(
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF141720),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Missed Words',
                    style: TextStyle(
                      fontSize: 17.5,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF141720),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    missedCount == 0
                        ? 'All words clear!'
                        : '$missedCount words due\nTap to practice',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF141720).withValues(alpha: 0.72),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionsPinkCard({
    required BuildContext context,
    required int? coins,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFFCA5F1),
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFCA5F1).withValues(alpha: 0.25),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              coins != null ? '$coins Coins' : 'Tools',
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: Color(0xFF141720),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Quick Tools',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Color(0xFF141720),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _pinkCircleAction(
                tooltip: 'Credits Wallet',
                label: 'Wallet',
                icon: Icons.monetization_on_rounded,
                color: const Color(0xFFD97706),
                onTap: () => context.push('/credits'),
              ),
              _pinkCircleAction(
                tooltip: 'Browse Levels',
                label: 'Levels',
                icon: Icons.grid_view_rounded,
                color: const Color(0xFF4F46E5),
                onTap: () => context.go('/levels'),
              ),
              _pinkCircleAction(
                tooltip: 'Certificates',
                label: 'Awards',
                icon: Icons.workspace_premium_rounded,
                color: const Color(0xFF059669),
                onTap: () => context.go('/certificates'),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _pinkCircleAction({
    required String tooltip,
    required String label,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 19, color: color),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Color(0xFF141720),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
