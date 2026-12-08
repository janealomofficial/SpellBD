import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/widgets/user_avatar.dart';
import '../../data/providers.dart';
import '../../domain/models/level_info.dart';

enum _LevelsFilter { all, unlocked, completed }

class LevelsScreen extends ConsumerStatefulWidget {
  const LevelsScreen({super.key});

  @override
  ConsumerState<LevelsScreen> createState() => _LevelsScreenState();
}

class _LevelsScreenState extends ConsumerState<LevelsScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  _LevelsFilter _filter = _LevelsFilter.all;
  bool _isScoreView = false;

  static const List<Color> _deckColors = [
    Color(0xFF8C9EE4), // Periwinkle Indigo
    Color(0xFFFFA8A3), // Coral Peach
    Color(0xFFE0F989), // Lime Chartreuse
    Color(0xFFBDE0FE), // Soft Sky
    Color(0xFFD8C7FF), // Lavender
    Color(0xFFC2F5D7), // Mint Green
    Color(0xFFFFD6A5), // Warm Apricot
    Color(0xFFFBC2E1), // Rose Pink
    Color(0xFFFFF1A8), // Butter Yellow
    Color(0xFFB2EFEF), // Soft Aqua
  ];

  static const List<({Color bg, Color accent})> _scoreRowColors = [
    (bg: Color(0xFFF3E8FF), accent: Color(0xFFA855F7)),
    (bg: Color(0xFFEDF7C8), accent: Color(0xFF1F2937)),
    (bg: Color(0xFFE0F2FE), accent: Color(0xFF38BDF8)),
    (bg: Color(0xFFFFDADA), accent: Color(0xFFEF4444)),
    (bg: Color(0xFFDCFCE7), accent: Color(0xFF34D399)),
    (bg: Color(0xFFFCE7F3), accent: Color(0xFFF472B6)),
    (bg: Color(0xFFFEF3C7), accent: Color(0xFFF59E0B)),
    (bg: Color(0xFFE0E7FF), accent: Color(0xFF6366F1)),
    (bg: Color(0xFFCCFBF1), accent: Color(0xFF14B8A6)),
    (bg: Color(0xFFF3F4F6), accent: Color(0xFF4B5563)),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final levelsAsync = ref.watch(levelsInfoProvider);
    final creditBalanceAsync = ref.watch(creditBalanceProvider);
    final profileAsync = ref.watch(userProfileProvider);
    final authState = ref.watch(authStateProvider);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final displayName =
        authState.user?.displayName ?? profileAsync.value?.displayName ?? 'Learner';
    final coins = creditBalanceAsync.valueOrNull;

    return Scaffold(
      backgroundColor: isDark
          ? const Color(0xFF0E121D)
          : const Color(0xFFEEF3FF),
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(levelsInfoProvider);
            ref.invalidate(creditBalanceProvider);
          },
          child: levelsAsync.when(
            data: (levels) {
              final filtered = levels.where((info) {
                if (_filter == _LevelsFilter.unlocked && !info.isUnlocked) {
                  return false;
                }
                if (_filter == _LevelsFilter.completed && !info.isCompleted) {
                  return false;
                }
                if (_searchQuery.isNotEmpty) {
                  final q = _searchQuery.toLowerCase();
                  final matchesTitle = info.title.toLowerCase().contains(q);
                  final matchesLvl = 'level ${info.level}'.contains(q);
                  return matchesTitle || matchesLvl;
                }
                return true;
              }).toList();

              return SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 112),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // 1. Header: Avatar + Greeting | Golden Coin Pill
                    _buildHeader(
                      context,
                      isDark,
                      displayName,
                      profileAsync.value?.avatarPath,
                      coins,
                    ),
                    const SizedBox(height: 18),

                    // 2. Search Bar ("Find level or topic")
                    _buildSearchBar(isDark),
                    const SizedBox(height: 14),

                    // 3. Filter & View Mode Chips
                    _buildFilterRow(isDark),
                    const SizedBox(height: 18),

                    if (filtered.isEmpty)
                      Container(
                        padding: const EdgeInsets.all(28),
                        decoration: BoxDecoration(
                          color: isDark ? const Color(0xFF181D2C) : Colors.white,
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Icons.search_off_rounded,
                              size: 42,
                              color: isDark ? Colors.white54 : Colors.grey.shade500,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'No levels match your filter',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: isDark
                                    ? Colors.white
                                    : const Color(0xFF141720),
                              ),
                            ),
                          ],
                        ),
                      )
                    else if (_isScoreView)
                      _buildScoreCardContainer(context, isDark, filtered)
                    else
                      _buildStackedFolderDeck(context, filtered),
                  ],
                ),
              );
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (err, _) => Center(child: Text('Error loading levels: $err')),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(
    BuildContext context,
    bool isDark,
    String displayName,
    String? avatarPath,
    int? coins,
  ) {
    final textPrimary = isDark ? Colors.white : const Color(0xFF141720);
    final textMuted = isDark ? Colors.white60 : const Color(0xFF64748B);

    return Row(
      children: [
        InkWell(
          onTap: () => context.push('/settings'),
          borderRadius: BorderRadius.circular(24),
          child: UserAvatar(
            displayName: displayName,
            avatarPath: avatarPath,
            radius: 22,
            fallbackBgColor: const Color(0xFFCDE0FE),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Hello,',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: textMuted,
                ),
              ),
              Text(
                'Spelling Levels',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: textPrimary,
                ),
              ),
            ],
          ),
        ),
        Tooltip(
          message: 'Credits Wallet',
          child: InkWell(
            onTap: () => context.push('/credits'),
            borderRadius: BorderRadius.circular(24),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1A2030) : Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: isDark
                    ? null
                    : [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.monetization_on_rounded,
                    color: Color(0xFFF59E0B),
                    size: 19,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    coins != null ? '$coins' : '...',
                    style: TextStyle(
                      fontSize: 14,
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

  Widget _buildSearchBar(bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF181D2C) : Colors.white.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.14)
              : const Color(0xFF141720).withValues(alpha: 0.65),
          width: 1.1,
        ),
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (val) => setState(() => _searchQuery = val.trim()),
        style: TextStyle(
          fontSize: 14,
          color: isDark ? Colors.white : const Color(0xFF141720),
        ),
        decoration: InputDecoration(
          hintText: 'Find level or topic...',
          hintStyle: TextStyle(
            fontSize: 14,
            color: isDark ? Colors.white54 : const Color(0xFF64748B),
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: isDark ? Colors.white70 : const Color(0xFF141720),
          ),
          suffixIcon: _searchQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close_rounded, size: 18),
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                )
              : null,
          filled: false,
          border: InputBorder.none,
          enabledBorder: InputBorder.none,
          focusedBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 13,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterRow(bool isDark) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _buildChip(
            label: 'All levels',
            selected: !_isScoreView && _filter == _LevelsFilter.all,
            isDark: isDark,
            onTap: () => setState(() {
              _isScoreView = false;
              _filter = _LevelsFilter.all;
            }),
          ),
          const SizedBox(width: 8),
          _buildChip(
            label: 'Unlocked',
            selected: !_isScoreView && _filter == _LevelsFilter.unlocked,
            isDark: isDark,
            onTap: () => setState(() {
              _isScoreView = false;
              _filter = _LevelsFilter.unlocked;
            }),
          ),
          const SizedBox(width: 8),
          _buildChip(
            label: 'Completed',
            selected: !_isScoreView && _filter == _LevelsFilter.completed,
            isDark: isDark,
            onTap: () => setState(() {
              _isScoreView = false;
              _filter = _LevelsFilter.completed;
            }),
          ),
          const SizedBox(width: 8),
          _buildChip(
            label: 'Score View',
            icon: Icons.format_list_numbered_rounded,
            selected: _isScoreView,
            isDark: isDark,
            onTap: () => setState(() => _isScoreView = !_isScoreView),
          ),
        ],
      ),
    );
  }

  Widget _buildChip({
    required String label,
    IconData? icon,
    required bool selected,
    required bool isDark,
    required VoidCallback onTap,
  }) {
    final bg = selected
        ? (isDark ? Colors.white : Colors.white)
        : (isDark ? const Color(0xFF1A2030) : Colors.white.withValues(alpha: 0.45));
    final fg = selected
        ? const Color(0xFF141720)
        : (isDark ? Colors.white70 : const Color(0xFF475569));

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(20),
          boxShadow: selected && !isDark
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.06),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 15, color: fg),
              const SizedBox(width: 5),
            ],
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                color: fg,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStackedFolderDeck(BuildContext context, List<LevelInfo> levels) {
    return Column(
      children: List.generate(levels.length, (i) {
        final info = levels[i];
        final isLast = i == levels.length - 1;
        final baseColor = _deckColors[(info.level - 1) % _deckColors.length];
        final cardColor = info.isUnlocked
            ? baseColor
            : Color.lerp(baseColor, const Color(0xFFDDE3EF), 0.55)!;

        // Overlap stacked folder cards cleanly while keeping enough bottom padding
        return Align(
          alignment: Alignment.topCenter,
          heightFactor: isLast ? 1.0 : 0.86,
          child: _FolderTabLevelCard(
            info: info,
            color: cardColor,
            isLast: isLast,
            onPlay: info.isUnlocked
                ? () {
                    ref.read(currentLevelProvider.notifier).state = info.level;
                    context.push('/play');
                  }
                : null,
          ),
        );
      }),
    );
  }

  Widget _buildScoreCardContainer(
    BuildContext context,
    bool isDark,
    List<LevelInfo> levels,
  ) {
    final totalMastered = levels.fold<int>(0, (sum, l) => sum + l.masteredWords);
    final totalWords = levels.fold<int>(0, (sum, l) => sum + l.totalWords);

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF181D2C) : Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.12)
              : const Color(0xFF141720).withValues(alpha: 0.6),
          width: 1.1,
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Result',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: isDark ? Colors.white : const Color(0xFF141720),
                ),
              ),
              Text(
                '$totalMastered / $totalWords mastered',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white60 : const Color(0xFF64748B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: levels.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final info = levels[index];
              final palette =
                  _scoreRowColors[(info.level - 1) % _scoreRowColors.length];
              final titleText = info.title.isNotEmpty
                  ? info.title
                  : 'Level ${info.level}';

              return InkWell(
                onTap: info.isUnlocked
                    ? () {
                        ref.read(currentLevelProvider.notifier).state =
                            info.level;
                        context.push('/play');
                      }
                    : null,
                borderRadius: BorderRadius.circular(24),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: info.isUnlocked
                        ? palette.bg
                        : const Color(0xFFF1F5F9),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 17,
                        backgroundColor: info.isUnlocked
                            ? palette.accent
                            : Colors.grey.shade400,
                        child: info.isUnlocked
                            ? Text(
                                '${info.level}',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 13,
                                ),
                              )
                            : const Icon(
                                Icons.lock_rounded,
                                size: 16,
                                color: Colors.white,
                              ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              titleText,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w700,
                                color: info.isUnlocked
                                    ? const Color(0xFF141720)
                                    : Colors.grey.shade600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(6),
                              child: LinearProgressIndicator(
                                value: info.progressPercentage,
                                minHeight: 5,
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.75),
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  info.isUnlocked
                                      ? palette.accent
                                      : Colors.grey.shade400,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Text(
                        '${info.masteredWords}/${info.totalWords}',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: info.isUnlocked
                              ? const Color(0xFF141720)
                              : Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _FolderTabLevelCard extends StatelessWidget {
  final LevelInfo info;
  final Color color;
  final bool isLast;
  final VoidCallback? onPlay;

  const _FolderTabLevelCard({
    required this.info,
    required this.color,
    required this.isLast,
    required this.onPlay,
  });

  @override
  Widget build(BuildContext context) {
    final percent = (info.progressPercentage * 100).toInt();
    final title = info.title.isNotEmpty ? info.title : 'Level ${info.level}';
    final levelCode = info.level.toString().padLeft(2, '0');

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPlay,
        customBorder: const _NotchedFolderBorder(radius: 26),
        child: CustomPaint(
          painter: _NotchedFolderPainter(
            fillColor: color,
            borderColor: const Color(0xFF141720).withValues(alpha: 0.65),
            radius: 26,
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(20, 22, 20, isLast ? 22 : 38),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: Word count on left | Level number / Lock badge on right
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${info.totalWords} words',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF141720).withValues(alpha: 0.72),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            info.isUnlocked
                                ? Icons.play_circle_fill_rounded
                                : Icons.lock_rounded,
                            size: 14,
                            color: const Color(0xFF141720),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            info.isUnlocked ? 'LVL $levelCode' : 'LOCKED',
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF141720),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                // Main Level Title + Right Score Block
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 20,
                          height: 1.15,
                          fontWeight: FontWeight.w800,
                          color: info.isUnlocked
                              ? const Color(0xFF141720)
                              : const Color(0xFF141720).withValues(alpha: 0.65),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          info.isUnlocked ? '$percent%' : '—',
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w900,
                            color: Color(0xFF141720),
                          ),
                        ),
                        Text(
                          '${info.masteredWords}/${info.totalWords}',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: const Color(0xFF141720)
                                .withValues(alpha: 0.68),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Progress bar or Explicit Unlock Requirement text
                if (info.isUnlocked)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: LinearProgressIndicator(
                      value: info.progressPercentage,
                      minHeight: 6,
                      backgroundColor: Colors.white.withValues(alpha: 0.5),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFF141720),
                      ),
                    ),
                  )
                else
                  Text(
                    'Unlocks when Level ${info.level - 1} reaches ${info.requiredPassPercent.toInt()}% mastery',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF141720).withValues(alpha: 0.65),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Path _buildNotchedFolderPath(Size size, double radius) {
  final w = size.width;
  final h = size.height;
  final r = radius.clamp(0.0, w / 4);
  final cx = w / 2;
  const notchHalfWidth = 18.0;
  const notchDepth = 8.0;

  return Path()
    ..moveTo(r, 0)
    ..lineTo(cx - notchHalfWidth, 0)
    ..cubicTo(
      cx - notchHalfWidth * 0.55,
      0,
      cx - notchHalfWidth * 0.45,
      notchDepth,
      cx,
      notchDepth,
    )
    ..cubicTo(
      cx + notchHalfWidth * 0.45,
      notchDepth,
      cx + notchHalfWidth * 0.55,
      0,
      cx + notchHalfWidth,
      0,
    )
    ..lineTo(w - r, 0)
    ..quadraticBezierTo(w, 0, w, r)
    ..lineTo(w, h - r)
    ..quadraticBezierTo(w, h, w - r, h)
    ..lineTo(r, h)
    ..quadraticBezierTo(0, h, 0, h - r)
    ..lineTo(0, r)
    ..quadraticBezierTo(0, 0, r, 0)
    ..close();
}

class _NotchedFolderPainter extends CustomPainter {
  final Color fillColor;
  final Color borderColor;
  final double radius;

  const _NotchedFolderPainter({
    required this.fillColor,
    required this.borderColor,
    required this.radius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = _buildNotchedFolderPath(size, radius);
    canvas.drawShadow(
      path,
      Colors.black.withValues(alpha: 0.14),
      6.0,
      false,
    );
    canvas.drawPath(path, Paint()..color = fillColor);
    canvas.drawPath(
      path,
      Paint()
        ..color = borderColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.1,
    );
  }

  @override
  bool shouldRepaint(covariant _NotchedFolderPainter oldDelegate) {
    return oldDelegate.fillColor != fillColor ||
        oldDelegate.borderColor != borderColor ||
        oldDelegate.radius != radius;
  }
}

class _NotchedFolderBorder extends ShapeBorder {
  final double radius;
  const _NotchedFolderBorder({required this.radius});

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) =>
      getOuterPath(rect, textDirection: textDirection);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    return _buildNotchedFolderPath(rect.size, radius).shift(rect.topLeft);
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {}

  @override
  ShapeBorder scale(double t) => _NotchedFolderBorder(radius: radius * t);
}
