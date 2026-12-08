import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/user_avatar.dart';
import '../../data/database/app_database.dart';
import '../../data/providers.dart';
import '../../domain/models/word.dart';

class ProgressScreen extends ConsumerStatefulWidget {
  const ProgressScreen({super.key});

  @override
  ConsumerState<ProgressScreen> createState() => _ProgressScreenState();
}

class _ProgressScreenState extends ConsumerState<ProgressScreen> {
  int? _selectedDayIndex;
  bool _showTargetMode = false;

  @override
  Widget build(BuildContext context) {
    final statsAsync = ref.watch(progressStatsProvider);
    final streakInfoAsync = ref.watch(streakInfoProvider);
    final profileAsync = ref.watch(userProfileProvider);
    final authState = ref.watch(authStateProvider);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final displayName =
        authState.user?.displayName ?? profileAsync.value?.displayName ?? 'Learner';
    final streak = streakInfoAsync.valueOrNull;
    final streakDays = streak?.currentStreak ?? 0;
    final wordsToday = streak?.wordsTodayCount ?? 0;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0E121D)
          : const Color(0xFFF6F7FB),
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(progressStatsProvider);
            ref.invalidate(totalMasteredCountProvider);
            ref.invalidate(streakInfoProvider);
          },
          child: statsAsync.when(
            data: (stats) {
              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 112),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. Top Avatar + Overflow Row (Image 2 right)
                    _buildTopBar(
                      context,
                      isDark,
                      displayName,
                      profileAsync.value?.avatarPath,
                    ),
                    const SizedBox(height: 18),

                    // 2. Title + Weekly Pill Dropdown Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Text(
                            'Learning\nOverview',
                            style: TextStyle(
                              fontSize: 28,
                              height: 1.08,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.5,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF141720),
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            setState(() {
                              _showTargetMode = !_showTargetMode;
                            });
                          },
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF1A2030)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: isDark
                                    ? Colors.white.withValues(alpha: 0.08)
                                    : const Color(0xFFE5E7EB),
                              ),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  _showTargetMode ? 'Goal: 10/d' : 'Weekly',
                                  style: TextStyle(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                    color: isDark
                                        ? Colors.white
                                        : const Color(0xFF141720),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                  size: 18,
                                  color: isDark
                                      ? Colors.white70
                                      : const Color(0xFF141720),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // 3. Pill Bar Chart Card with Floating Tooltip
                    Container(
                      padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF181D2C) : Colors.white,
                        borderRadius: BorderRadius.circular(26),
                        boxShadow: isDark
                            ? null
                            : [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.04),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                      ),
                      child: _build7DayPillChart(
                        context: context,
                        isDark: isDark,
                        activities: stats.recentActivities,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // 4. Two Vibrant Gradient Metric Cards (Purple & Sky Blue)
                    Row(
                      children: [
                        Expanded(
                          child: _buildVibrantStatCard(
                            gradient: const [
                              Color(0xFFC084FC),
                              Color(0xFFA855F7),
                            ],
                            icon: Icons.fact_check_rounded,
                            iconColor: const Color(0xFF7E22CE),
                            label: 'Words Mastered',
                            value: '${stats.masteredCount} words',
                            sublabel: '${stats.totalAttempts} attempts',
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _buildVibrantStatCard(
                            gradient: const [
                              Color(0xFF4AC3FF),
                              Color(0xFF2196F3),
                            ],
                            icon: Icons.rocket_launch_rounded,
                            iconColor: const Color(0xFFEF4444),
                            label: 'Spelling Accuracy',
                            value: '${stats.accuracy.toStringAsFixed(0)}%',
                            sublabel: '${stats.missedWords.length} need review',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // 5. Streak Tracker Banner Card
                    InkWell(
                      onTap: () => context.push('/credits'),
                      borderRadius: BorderRadius.circular(22),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 16,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF181D2C)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          boxShadow: isDark
                              ? null
                              : [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.04),
                                    blurRadius: 14,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFEF3C7),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(
                                Icons.bolt_rounded,
                                color: Color(0xFFF59E0B),
                                size: 28,
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Streak tracker',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: isDark
                                          ? Colors.white60
                                          : const Color(0xFF6B7280),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '$streakDays-day learning streak! ($wordsToday/10 today)',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: isDark
                                          ? Colors.white
                                          : const Color(0xFF141720),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              Icons.chevron_right_rounded,
                              color: isDark
                                  ? Colors.white54
                                  : const Color(0xFF6B7280),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 26),

                    // 6. Needs Review / Missed Words Section (Inspired by Image 2 left Lessons list)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Needs Review (${stats.missedWords.length})',
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                            color: isDark
                                ? Colors.white
                                : const Color(0xFF141720),
                          ),
                        ),
                        Text(
                          'ভুল বানান',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? Colors.white60
                                : const Color(0xFF6B7280),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    if (stats.missedWords.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(28),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isDark
                              ? const Color(0xFF182420)
                              : const Color(0xFFECFDF5),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: isDark
                                ? const Color(0xFF10B981).withValues(alpha: 0.3)
                                : const Color(0xFFA7F3D0),
                          ),
                        ),
                        child: Column(
                          children: [
                            const Icon(
                              Icons.sentiment_very_satisfied_rounded,
                              size: 46,
                              color: Color(0xFF10B981),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'No Missed Words! / কোনো ভুল বানান নেই!',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isDark
                                    ? const Color(0xFFA7F3D0)
                                    : const Color(0xFF065F46),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'You have spelled every word correctly so far.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 13,
                                color: isDark
                                    ? Colors.white70
                                    : const Color(0xFF047857),
                              ),
                            ),
                          ],
                        ),
                      )
                    else ...[
                      ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: stats.missedWords.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 10),
                        itemBuilder: (context, index) {
                          return _buildMissedWordLessonTile(
                            context: context,
                            isDark: isDark,
                            word: stats.missedWords[index],
                          );
                        },
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 54,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            ref
                                .read(playNotifierProvider.notifier)
                                .initReviewSession();
                            context.push('/play');
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isDark
                                ? const Color(0xFFB97AFF)
                                : const Color(0xFF141720),
                            foregroundColor: isDark
                                ? const Color(0xFF141720)
                                : Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(28),
                            ),
                            elevation: 0,
                          ),
                          icon: const Icon(Icons.play_arrow_rounded, size: 22),
                          label: const Text(
                            'Review All Missed Words',
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text('Error: $err')),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(
    BuildContext context,
    bool isDark,
    String displayName,
    String? avatarPath,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Tooltip(
          message: 'Profile & Settings',
          child: InkWell(
            onTap: () => context.push('/settings'),
            borderRadius: BorderRadius.circular(24),
            child: UserAvatar(
              displayName: displayName,
              avatarPath: avatarPath,
              radius: 21,
            ),
          ),
        ),
        InkWell(
          onTap: () => context.push('/settings'),
          borderRadius: BorderRadius.circular(24),
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF181D2C) : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : const Color(0xFFE5E7EB),
              ),
            ),
            child: Icon(
              Icons.more_horiz_rounded,
              color: isDark ? Colors.white : const Color(0xFF141720),
            ),
          ),
        ),
      ],
    );
  }

  Widget _build7DayPillChart({
    required BuildContext context,
    required bool isDark,
    required List<DailyActivityTableData> activities,
  }) {
    final now = DateTime.now();
    final dayList = <({String day, int count, bool isToday})>[];

    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      final dateStr =
          '${date.year.toString().padLeft(4, '0')}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
      final dayLabel = _dayOfWeekLabel(date.weekday);
      final match = activities.where((a) => a.dateStr == dateStr).firstOrNull;
      final count = match?.count ?? 0;

      dayList.add((day: dayLabel, count: count, isToday: i == 0));
    }

    // Default selected bar: day with max words, or today if all zero
    int defaultIndex = 6;
    int highestCount = 0;
    for (int i = 0; i < dayList.length; i++) {
      if (dayList[i].count >= highestCount && dayList[i].count > 0) {
        highestCount = dayList[i].count;
        defaultIndex = i;
      }
    }
    final activeIndex =
        (_selectedDayIndex != null &&
                _selectedDayIndex! >= 0 &&
                _selectedDayIndex! < dayList.length)
            ? _selectedDayIndex!
            : defaultIndex;

    final maxCount = dayList
        .map((e) => e.count)
        .fold(5, (m, c) => c > m ? c : m);

    return SizedBox(
      height: 190,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(dayList.length, (i) {
          final item = dayList[i];
          final isSelected = i == activeIndex;
          final double barHeight = item.count == 0
              ? 40.0
              : (56.0 + ((item.count / maxCount).clamp(0.0, 1.0) * 58.0));

          final inactiveBarColor = isDark
              ? const Color(0xFF29243A)
              : const Color(0xFFF3E8FF);
          const activeBarColor = Color(0xFFB97AFF);

          return Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                setState(() {
                  _selectedDayIndex = i;
                });
              },
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (isSelected) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF141720),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${item.count} w',
                        maxLines: 1,
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    CustomPaint(
                      size: const Size(10, 5),
                      painter: _TooltipArrowPainter(const Color(0xFF141720)),
                    ),
                    const SizedBox(height: 4),
                  ] else
                    const SizedBox(height: 29),

                  AnimatedContainer(
                    duration: const Duration(milliseconds: 240),
                    curve: Curves.easeOutCubic,
                    width: 28,
                    height: barHeight,
                    decoration: BoxDecoration(
                      color: isSelected ? activeBarColor : inactiveBarColor,
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    item.day,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight:
                          isSelected ? FontWeight.w800 : FontWeight.w500,
                      color: isSelected
                          ? (isDark ? Colors.white : const Color(0xFF141720))
                          : (isDark
                                ? Colors.white54
                                : const Color(0xFF9CA3AF)),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  String _dayOfWeekLabel(int weekday) {
    switch (weekday) {
      case 1:
        return 'Mon';
      case 2:
        return 'Tue';
      case 3:
        return 'Wed';
      case 4:
        return 'Thu';
      case 5:
        return 'Fri';
      case 6:
        return 'Sat';
      case 7:
        return 'Sun';
      default:
        return '';
    }
  }

  Widget _buildVibrantStatCard({
    required List<Color> gradient,
    required IconData icon,
    required Color iconColor,
    required String label,
    required String value,
    required String sublabel,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: gradient,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: gradient.last.withValues(alpha: 0.28),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(height: 18),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.88),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            sublabel,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: Colors.white.withValues(alpha: 0.78),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMissedWordLessonTile({
    required BuildContext context,
    required bool isDark,
    required Word word,
  }) {
    return InkWell(
      onTap: () {
        ref.read(playNotifierProvider.notifier).initReviewSession();
        context.push('/play');
      },
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF181D2C) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: isDark
              ? null
              : [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF1E293B)
                    : const Color(0xFFE0F2FE),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: Color(0xFF0284C7),
                size: 22,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    word.bangla,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : const Color(0xFF141720),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Accepted: ${word.accepted.join(", ")}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12.5,
                      color: isDark ? Colors.white60 : const Color(0xFF6B7280),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                color: Color(0xFF9F6BFF),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TooltipArrowPainter extends CustomPainter {
  final Color color;
  _TooltipArrowPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width / 2, size.height)
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _TooltipArrowPainter oldDelegate) =>
      oldDelegate.color != color;
}
