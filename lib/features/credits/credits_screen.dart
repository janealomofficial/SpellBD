import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../core/config/app_config.dart';
import '../../data/providers.dart';
import '../../domain/models/credit_ledger_entry.dart';

class CreditsScreen extends ConsumerStatefulWidget {
  const CreditsScreen({super.key});

  @override
  ConsumerState<CreditsScreen> createState() => _CreditsScreenState();
}

class _CreditsScreenState extends ConsumerState<CreditsScreen> {
  bool _hideBalance = false;

  @override
  Widget build(BuildContext context) {
    final balanceAsync = ref.watch(creditBalanceProvider);
    final historyAsync = ref.watch(creditHistoryProvider);
    final profileAsync = ref.watch(userProfileProvider);
    final authState = ref.watch(authStateProvider);
    final rulesAsync = ref.watch(rewardRulesProvider);

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final displayName =
        authState.user?.displayName ?? profileAsync.value?.displayName ?? 'Learner';
    final rules = rulesAsync.valueOrNull;
    final hardReward = rules?.hardWordReward ?? AppConfig.hardWordReward;
    final streakReward = rules?.streakReward ?? AppConfig.streakReward;
    final retryCost = rules?.retryCost ?? AppConfig.retryCost;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0E121D) : const Color(0xFFF6F7FB),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            ref.invalidate(creditBalanceProvider);
            ref.invalidate(creditHistoryProvider);
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 1. Clean Top Header
                _buildTopBar(context, isDark),
                const SizedBox(height: 20),

                // 2. Stitched Purple Coin Wallet Pouch Card (No VISA / Payment branding)
                _StitchedCoinWalletCard(
                  displayName: displayName,
                  balance: balanceAsync.valueOrNull,
                  isLoading: balanceAsync.isLoading,
                  hasError: balanceAsync.hasError,
                  hideBalance: _hideBalance,
                  onToggleVisibility: () {
                    setState(() => _hideBalance = !_hideBalance);
                  },
                  onRefresh: () {
                    ref.invalidate(creditBalanceProvider);
                    ref.invalidate(creditHistoryProvider);
                  },
                  onEarnTap: () => context.push('/play'),
                ),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    'Use $retryCost coin to retry a missed word',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: isDark ? Colors.white60 : const Color(0xFF64748B),
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // 3. How to Earn Coins Card
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: isDark ? const Color(0xFF181D2C) : Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.08)
                          : const Color(0xFFE5E7EB),
                    ),
                    boxShadow: isDark
                        ? null
                        : [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.03),
                              blurRadius: 12,
                              offset: const Offset(0, 4),
                            ),
                          ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'How to Earn Coins / কয়েন পাওয়ার উপায়',
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15.5,
                          color:
                              isDark ? Colors.white : const Color(0xFF141720),
                        ),
                      ),
                      const SizedBox(height: 14),
                      _buildEarnRule(
                        isDark: isDark,
                        icon: Icons.check_circle_rounded,
                        bgColor: const Color(0xFFDCFCE7),
                        iconColor: const Color(0xFF059669),
                        title: 'Spell Words Correctly (+1)',
                        desc:
                            'Earn 1 coin the first time you master any easy or medium word.',
                      ),
                      const SizedBox(height: 12),
                      _buildEarnRule(
                        isDark: isDark,
                        icon: Icons.psychology_rounded,
                        bgColor: const Color(0xFFF3E8FF),
                        iconColor: const Color(0xFF7C3AED),
                        title: 'Master Hard Words (+$hardReward)',
                        desc:
                            'Earn $hardReward coins the first time you correctly spell any hard word.',
                      ),
                      const SizedBox(height: 12),
                      _buildEarnRule(
                        isDark: isDark,
                        icon: Icons.local_fire_department_rounded,
                        bgColor: const Color(0xFFFFE4C4),
                        iconColor: const Color(0xFFEA580C),
                        title: '7-Day Active Streak (+$streakReward)',
                        desc:
                            'Complete 7 consecutive active days (10 words/day) to earn $streakReward coins.',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // 4. Ledger History Header
                Text(
                  'Transaction History / লেনদেনের ইতিহাস',
                  style: TextStyle(
                    fontSize: 17.5,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF141720),
                  ),
                ),
                const SizedBox(height: 12),

                historyAsync.when(
                  data: (history) {
                    if (history.isEmpty) {
                      return Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color:
                              isDark ? const Color(0xFF181D2C) : Colors.white,
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color: isDark
                                ? Colors.white.withValues(alpha: 0.08)
                                : const Color(0xFFE5E7EB),
                          ),
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          'No transactions recorded yet.\nStarting balance is ${AppConfig.startingCredits} coins.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: isDark
                                ? Colors.white60
                                : const Color(0xFF64748B),
                          ),
                        ),
                      );
                    }

                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: history.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        return _buildLedgerTile(isDark, history[index]);
                      },
                    );
                  },
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Text('Error loading history: $e'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, bool isDark) {
    final textPrimary = isDark ? Colors.white : const Color(0xFF141720);
    final textMuted = isDark ? Colors.white60 : const Color(0xFF64748B);

    return Row(
      children: [
        InkWell(
          onTap: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/');
            }
          },
          borderRadius: BorderRadius.circular(22),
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
              Icons.arrow_back_rounded,
              color: textPrimary,
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Coin Wallet',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: textPrimary,
                ),
              ),
              Text(
                'কয়েন ওয়ালেট • SpellBD',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildEarnRule({
    required bool isDark,
    required IconData icon,
    required Color bgColor,
    required Color iconColor,
    required String title,
    required String desc,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: iconColor, size: 22),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  color: isDark ? Colors.white : const Color(0xFF141720),
                ),
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: TextStyle(
                  color: isDark ? Colors.white60 : const Color(0xFF64748B),
                  fontSize: 12,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLedgerTile(bool isDark, CreditLedgerEntry entry) {
    final isPositive = entry.delta > 0;
    final formattedDate =
        DateFormat('dd MMM, yyyy • hh:mm a').format(entry.at);

    String label = entry.type;
    if (entry.type == 'word_mastered_reward') label = 'Word Mastered Reward';
    if (entry.type == 'hard_word_reward') label = 'Hard Word Mastered';
    if (entry.type == 'streak_reward') label = '7-Day Streak Complete';
    if (entry.type == 'retry_spend') label = 'Paid Word Retry';
    if (entry.type == 'dev_grant') label = 'Developer Credit Grant';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF181D2C) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : const Color(0xFFE5E7EB),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isPositive
                  ? const Color(0xFFDCFCE7)
                  : const Color(0xFFFFE4E6),
              shape: BoxShape.circle,
            ),
            child: Icon(
              isPositive ? Icons.add_rounded : Icons.remove_rounded,
              color: isPositive
                  ? const Color(0xFF059669)
                  : const Color(0xFFDC2626),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    color: isDark ? Colors.white : const Color(0xFF141720),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  formattedDate,
                  style: TextStyle(
                    color: isDark ? Colors.white54 : const Color(0xFF64748B),
                    fontSize: 11.5,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${isPositive ? "+" : ""}${entry.delta}',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                  fontSize: 16,
                  color: isPositive
                      ? const Color(0xFF10B981)
                      : const Color(0xFFEF4444),
                ),
              ),
              Text(
                'Bal: ${entry.balanceAfter}',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white54 : const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StitchedCoinWalletCard extends StatelessWidget {
  final String displayName;
  final int? balance;
  final bool isLoading;
  final bool hasError;
  final bool hideBalance;
  final VoidCallback onToggleVisibility;
  final VoidCallback onRefresh;
  final VoidCallback onEarnTap;

  const _StitchedCoinWalletCard({
    required this.displayName,
    required this.balance,
    required this.isLoading,
    required this.hasError,
    required this.hideBalance,
    required this.onToggleVisibility,
    required this.onRefresh,
    required this.onEarnTap,
  });

  @override
  Widget build(BuildContext context) {
    final bal = balance ?? 0;
    final balanceDisplay = isLoading
        ? '...'
        : (hasError ? '0' : (hideBalance ? '••••' : '$bal'));

    return SizedBox(
      height: 256,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Back deep violet card layer peeking at very top
          Positioned(
            top: 0,
            left: 32,
            right: 32,
            height: 70,
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF7B5CFA),
                borderRadius: BorderRadius.circular(22),
              ),
            ),
          ),

          // Middle lavender metallic Coin Card peeking out of pocket
          Positioned(
            top: 12,
            left: 16,
            right: 16,
            height: 114,
            child: Container(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFFD9CCFF),
                    Color(0xFFB59EFB),
                    Color(0xFF9C7EF8),
                  ],
                ),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.14),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          displayName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          'SpellBD Learner Card',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.25),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.monetization_on_rounded,
                              size: 14,
                              color: Color(0xFFFDE047),
                            ),
                            SizedBox(width: 4),
                            Text(
                              'COIN CARD',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.8,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Cap: ${AppConfig.maxBalance} Coins',
                        style: TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white.withValues(alpha: 0.85),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Front Stitched Purple Wallet Pouch
          Positioned(
            top: 72,
            left: 0,
            right: 0,
            bottom: 0,
            child: CustomPaint(
              painter: _StitchedWalletPouchPainter(),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 28, 22, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Total Coin Balance',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: Colors.white.withValues(alpha: 0.82),
                          ),
                        ),
                        if (bal >= AppConfig.maxBalance)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber.shade300,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              'Max Cap',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF141720),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Text(
                          balanceDisplay,
                          style: const TextStyle(
                            fontSize: 38,
                            height: 1.05,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          'COINS',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                          onTap: onEarnTap,
                          borderRadius: BorderRadius.circular(22),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(22),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.2),
                              ),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.add_rounded,
                                  color: Colors.white,
                                  size: 18,
                                ),
                                SizedBox(width: 6),
                                Text(
                                  'Earn Coins',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            _pouchCircleButton(
                              tooltip: 'Refresh balance',
                              icon: Icons.sync_rounded,
                              onTap: onRefresh,
                            ),
                            const SizedBox(width: 10),
                            _pouchCircleButton(
                              tooltip: hideBalance
                                  ? 'Show balance'
                                  : 'Hide balance',
                              icon: hideBalance
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              onTap: onToggleVisibility,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pouchCircleButton({
    required String tooltip,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.18),
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.2),
            ),
          ),
          child: Icon(icon, color: Colors.white, size: 19),
        ),
      ),
    );
  }
}

class _StitchedWalletPouchPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    const corner = 28.0;
    const shoulder = 22.0;

    // Outer wallet pocket silhouette with curved top dip
    final outerPath = Path()
      ..moveTo(0, shoulder)
      ..quadraticBezierTo(0, 0, shoulder, 6)
      ..quadraticBezierTo(w * 0.5, 28, w - shoulder, 6)
      ..quadraticBezierTo(w, 0, w, shoulder)
      ..lineTo(w, h - corner)
      ..quadraticBezierTo(w, h, w - corner, h)
      ..lineTo(corner, h)
      ..quadraticBezierTo(0, h, 0, h - corner)
      ..close();

    canvas.drawShadow(
      outerPath,
      const Color(0xFF4A25D8).withValues(alpha: 0.35),
      14,
      false,
    );

    final fillPaint = Paint()
      ..shader = ui.Gradient.linear(
        const Offset(0, 0),
        Offset(w, h),
        [
          const Color(0xFF6B47FF),
          const Color(0xFF532EE8),
          const Color(0xFF4321C9),
        ],
        [0.0, 0.55, 1.0],
      );
    canvas.drawPath(outerPath, fillPaint);

    // Subtle inset stitched dashed seam
    const inset = 6.5;
    final stitchPath = Path()
      ..moveTo(inset, shoulder + 2)
      ..quadraticBezierTo(inset, inset + 4, shoulder + 2, inset + 7)
      ..quadraticBezierTo(w * 0.5, 28 + inset * 0.85, w - shoulder - 2, inset + 7)
      ..quadraticBezierTo(w - inset, inset + 4, w - inset, shoulder + 2)
      ..lineTo(w - inset, h - corner)
      ..quadraticBezierTo(w - inset, h - inset, w - corner, h - inset)
      ..lineTo(corner, h - inset)
      ..quadraticBezierTo(inset, h - inset, inset, h - corner)
      ..close();

    final stitchPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.36)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;

    const dashWidth = 4.5;
    const dashSpace = 4.5;
    for (final metric in stitchPath.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final next = (distance + dashWidth).clamp(0.0, metric.length);
        canvas.drawPath(metric.extractPath(distance, next), stitchPaint);
        distance += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
