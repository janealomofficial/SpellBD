import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../core/services/audio_service.dart';
import '../../data/providers.dart';
import '../../domain/models/round_state.dart';

// TODO: Firebase Sync - sync word attempts and mastery to cloud Firestore

class PlayScreen extends ConsumerStatefulWidget {
  const PlayScreen({super.key});

  @override
  ConsumerState<PlayScreen> createState() => _PlayScreenState();
}

class _PlayScreenState extends ConsumerState<PlayScreen> {
  final TextEditingController _inputController = TextEditingController();
  final FocusNode _focusNode = FocusNode();
  bool _dialogShowing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final level = ref.read(currentLevelProvider);
      ref.read(playNotifierProvider.notifier).initGameSession(level);
    });
  }

  @override
  void dispose() {
    _inputController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _handleSubmit() {
    final text = _inputController.text;
    if (text.trim().isEmpty) return;
    ref.read(playNotifierProvider.notifier).submitAttempt(text);
    _inputController.clear();
    _focusNode.requestFocus();
  }

  void _checkAndShowResultDialog(RoundState round) {
    if (_dialogShowing) return;

    if (round.isWon) {
      _dialogShowing = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;

        // Pronounce the word in English
        AudioService().playPronunciation(
          wordId: round.word.id,
          englishSpelling: round.primaryAcceptedSpelling,
        );

        final isHard = round.word.difficulty.toLowerCase() == 'hard';
        final message = isHard
            ? 'Correct! / চমৎকার! • +2 Credits 🪙'
            : 'Correct! / চমৎকার! • +1 Credit 🪙';

        // Branded floating celebratory top banner
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            margin: EdgeInsets.only(
              bottom: MediaQuery.of(context).size.height - 190,
              left: 16,
              right: 16,
            ),
            backgroundColor: const Color(0xFF141720),
            elevation: 8,
            duration: const Duration(milliseconds: 1400),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
              side: const BorderSide(color: Color(0xFF10B981), width: 1.5),
            ),
            content: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: const BoxDecoration(
                    color: Color(0xFF10B981),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_rounded,
                    color: Colors.white,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        message,
                        style: const TextStyle(
                          fontWeight: FontWeight.w800,
                          fontSize: 15,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${round.word.bangla} → ${round.primaryAcceptedSpelling}',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFA7F3D0),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );

        // Automatically load next word without blocking the user
        Future.delayed(const Duration(milliseconds: 700), () {
          if (mounted) {
            _dialogShowing = false;
            ref.read(playNotifierProvider.notifier).loadNextWord();
            _inputController.clear();
            _focusNode.requestFocus();
          }
        });
      });
    } else if (round.isExhausted) {
      _dialogShowing = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showDialog(
          context: context,
          barrierDismissible: false,
          builder: (ctx) => _buildExhaustedDialog(round),
        ).then((_) {
          _dialogShowing = false;
        });
      });
    }
  }

  void _handleRetryTap() async {
    final balanceAsync = ref.read(creditBalanceProvider);
    final balance =
        balanceAsync.value ?? await ref.read(creditRepositoryProvider).getBalance();
    final rules = ref.read(rewardRulesProvider).value;
    final retryCost = rules?.retryCost ?? 1;
    final hardReward = rules?.hardWordReward ?? 2;
    final streakReward = rules?.streakReward ?? 10;

    if (!mounted) return;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (balance < retryCost) {
      showDialog(
        context: context,
        builder: (ctx) => Dialog(
          backgroundColor: isDark ? const Color(0xFF181D2C) : Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFFC8BAFC),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.stars_rounded,
                          color: Color(0xFFD97706),
                          size: 24,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Text(
                          'No Credits Available',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF141720),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'You need $retryCost credit${retryCost > 1 ? "s" : ""} for an extra attempt.',
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white : const Color(0xFF141720),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF22293B)
                        : const Color(0xFFF6F7FB),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Text(
                    '💡 How to earn credits:\n'
                    '• Master normal (+1) & HARD (+$hardReward) words\n'
                    '• Complete 7-day streaks (+$streakReward credits)',
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.45,
                      color: isDark ? Colors.white70 : const Color(0xFF475569),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                ElevatedButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark
                        ? const Color(0xFFA78BFA)
                        : const Color(0xFF141720),
                    foregroundColor: isDark
                        ? const Color(0xFF141720)
                        : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  child: const Text(
                    'Got it! / বুঝতে পেরেছি',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: isDark ? const Color(0xFF181D2C) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFBE55),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.monetization_on_rounded,
                        color: Color(0xFFD97706),
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Paid Retry',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF141720),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Use $retryCost credit${retryCost > 1 ? "s" : ""} to try again?\nBalance: $balance credits',
                style: TextStyle(
                  fontSize: 15,
                  height: 1.45,
                  fontWeight: FontWeight.w600,
                  color: isDark ? Colors.white : const Color(0xFF141720),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(ctx).pop(false),
                    style: TextButton.styleFrom(
                      foregroundColor:
                          isDark ? Colors.white70 : const Color(0xFF475569),
                    ),
                    child: const Text(
                      'Cancel',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark
                          ? const Color(0xFFA78BFA)
                          : const Color(0xFF141720),
                      foregroundColor: isDark
                          ? const Color(0xFF141720)
                          : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 11,
                      ),
                    ),
                    child: Text(
                      'Use $retryCost Credit${retryCost > 1 ? "s" : ""}',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );

    if (confirmed == true && mounted) {
      Navigator.of(context).pop();
      final success =
          await ref.read(playNotifierProvider.notifier).retryWithPaidCredit();
      if (success && mounted) {
        _focusNode.requestFocus();
      }
    }
  }

  Widget _buildExhaustedDialog(RoundState round) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Dialog(
      backgroundColor: isDark ? const Color(0xFF181D2C) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Pastel Coral Header Banner matching new design
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFFFA8A3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.info_outline_rounded,
                      color: Color(0xFFEF4444),
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Attempts Finished',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF141720),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Bangla word
            Text(
              round.word.bangla,
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: isDark ? Colors.white : const Color(0xFF141720),
              ),
            ),
            const SizedBox(height: 10),

            // Revealed correct spelling card
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF22293B)
                    : const Color(0xFFEEF3FF),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Correct spelling:',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? Colors.white60
                                : const Color(0xFF64748B),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          round.primaryAcceptedSpelling,
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.w800,
                            color: isDark
                                ? const Color(0xFFFFA8A3)
                                : const Color(0xFFDC2626),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF2D354C) : Colors.white,
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: Icon(
                        Icons.volume_up_rounded,
                        color: isDark
                            ? const Color(0xFFA78BFA)
                            : const Color(0xFF141720),
                      ),
                      tooltip: 'Listen / শুনুন',
                      onPressed: () {
                        AudioService().playPronunciation(
                          wordId: round.word.id,
                          englishSpelling: round.primaryAcceptedSpelling,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            if (round.word.example.isNotEmpty) ...[
              const SizedBox(height: 10),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF232736)
                      : const Color(0xFFFEF3C7).withValues(alpha: 0.65),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  'Example: "${round.word.example}"',
                  style: TextStyle(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    color: isDark ? Colors.white70 : const Color(0xFF473715),
                  ),
                ),
              ),
            ],

            const SizedBox(height: 18),
            Wrap(
              alignment: WrapAlignment.end,
              spacing: 10,
              runSpacing: 8,
              children: [
                OutlinedButton.icon(
                  onPressed: _handleRetryTap,
                  style: OutlinedButton.styleFrom(
                    foregroundColor:
                        isDark ? const Color(0xFFFFBE55) : const Color(0xFF141720),
                    side: BorderSide(
                      color: isDark
                          ? const Color(0xFFFFBE55)
                          : const Color(0xFF141720).withValues(alpha: 0.35),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                  ),
                  icon: const Icon(Icons.refresh_rounded, size: 17),
                  label: const Text(
                    'Retry (1 Credit)',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    ref.read(playNotifierProvider.notifier).loadNextWord();
                    _focusNode.requestFocus();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark
                        ? const Color(0xFFA78BFA)
                        : const Color(0xFF141720),
                    foregroundColor:
                        isDark ? const Color(0xFF141720) : Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 11,
                    ),
                  ),
                  child: const Text(
                    'Next (Free)',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final playState = ref.watch(playNotifierProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (playState.isLoading) {
      return Scaffold(
        backgroundColor:
            isDark ? const Color(0xFF0E121D) : const Color(0xFFF6F7FB),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    if (playState.errorMessage != null) {
      return Scaffold(
        backgroundColor:
            isDark ? const Color(0xFF0E121D) : const Color(0xFFF6F7FB),
        appBar: AppBar(),
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(playState.errorMessage!),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => context.pop(),
                child: const Text('Back'),
              ),
            ],
          ),
        ),
      );
    }

    final round = playState.roundState;
    if (round == null) {
      return const Scaffold(body: Center(child: Text('No active round.')));
    }

    _checkAndShowResultDialog(round);

    final canRequestHint = round.attemptsUsed >= 1;
    final hintText = round.currentHint;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0E121D) : const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: Text(
          playState.isReviewMode
              ? 'Review Mode / পুনরাবৃত্তি'
              : 'Level ${playState.currentLevel}',
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () {
            ref.invalidate(creditBalanceProvider);
            ref.invalidate(creditLedgerProvider);
            ref.invalidate(totalMasteredCountProvider);
            ref.invalidate(levelsInfoProvider);
            context.pop();
          },
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF181D2C) : Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isDark
                      ? Colors.white.withValues(alpha: 0.08)
                      : const Color(0xFFE5E7EB),
                ),
              ),
              child: Row(
                children: [
                  const Icon(Icons.stars_rounded, color: Colors.amber, size: 20),
                  const SizedBox(width: 4),
                  Text(
                    '${playState.engine?.uniquePoints ?? 0}',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: isDark ? Colors.white : const Color(0xFF141720),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Attempt Dots Indicator
              _buildAttemptDots(round.attemptsRemaining, round.attemptsUsed),
              const SizedBox(height: 24),

              // Bangla Word Display & Pronunciation Card (Adaptive + High Contrast)
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 30, horizontal: 20),
                decoration: BoxDecoration(
                  color: isDark ? const Color(0xFF181D2C) : Colors.white,
                  borderRadius: BorderRadius.circular(28),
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
                            blurRadius: 16,
                            offset: const Offset(0, 6),
                          ),
                        ],
                ),
                alignment: Alignment.center,
                child: Column(
                  children: [
                    Text(
                      round.word.bangla,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 48,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                        color: isDark ? Colors.white : const Color(0xFF141720),
                      ),
                    ),
                    const SizedBox(height: 12),
                    IconButton.filledTonal(
                      onPressed: () {
                        AudioService().playPronunciation(
                          wordId: round.word.id,
                          englishSpelling: round.primaryAcceptedSpelling,
                        );
                      },
                      style: IconButton.styleFrom(
                        backgroundColor: const Color(0xFFDCD3FF),
                        foregroundColor: const Color(0xFF141720),
                      ),
                      icon: const Icon(Icons.volume_up_rounded, size: 24),
                      tooltip: 'Listen pronunciation / উচ্চারণ শুনুন',
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Accessible Feedback Banner (Color + Icon + Explicit Text)
              if (round.feedbackType != FeedbackType.none)
                _buildFeedbackBanner(round),

              const SizedBox(height: 16),

              // Hint Section
              if (round.hintRequested && hintText != null) ...[
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFEF3C7),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFF59E0B)),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.lightbulb_rounded,
                        color: Color(0xFFD97706),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Hint: $hintText',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF141720),
                            letterSpacing: 2,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // English Spelling Text Input (No Auto-Suggestion / No Autocorrect)
              TextField(
                controller: _inputController,
                focusNode: _focusNode,
                autofocus: true,
                keyboardType: TextInputType.visiblePassword,
                autocorrect: false,
                enableSuggestions: false,
                spellCheckConfiguration:
                    const SpellCheckConfiguration.disabled(),
                smartDashesType: SmartDashesType.disabled,
                smartQuotesType: SmartQuotesType.disabled,
                textInputAction: TextInputAction.done,
                onSubmitted: (_) => _handleSubmit(),
                decoration: InputDecoration(
                  labelText: 'Type English spelling',
                  hintText:
                      'e.g. ${round.primaryAcceptedSpelling.isNotEmpty ? "..." : ""}',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: BorderSide(
                      color: isDark
                          ? Colors.white.withValues(alpha: 0.16)
                          : const Color(0xFFCBD5E1),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(18),
                    borderSide: const BorderSide(
                      color: Color(0xFFA78BFA),
                      width: 2,
                    ),
                  ),
                  suffixIcon: IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () => _inputController.clear(),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Action Buttons Row: Hint & Skip & Submit
              Row(
                children: [
                  OutlinedButton.icon(
                    onPressed: canRequestHint
                        ? () {
                            ref
                                .read(playNotifierProvider.notifier)
                                .toggleHint();
                          }
                        : null,
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    icon: const Icon(Icons.lightbulb_outline),
                    label: Text(canRequestHint ? 'Hint' : 'Hint (1 fail)'),
                  ),
                  const SizedBox(width: 8),
                  TextButton.icon(
                    onPressed: () {
                      ref.read(playNotifierProvider.notifier).skipWord();
                    },
                    icon: const Icon(Icons.skip_next_rounded),
                    label: const Text('Skip'),
                  ),
                  const Spacer(),
                  ElevatedButton.icon(
                    onPressed: _handleSubmit,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isDark
                          ? const Color(0xFFA78BFA)
                          : const Color(0xFF141720),
                      foregroundColor:
                          isDark ? const Color(0xFF141720) : Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                    ),
                    icon: const Icon(Icons.arrow_forward_rounded),
                    label: const Text(
                      'Submit',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAttemptDots(int attemptsRemaining, int attemptsUsed) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final isUsed = index < attemptsUsed;
        final isAvailable = !isUsed;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            width: 24,
            height: 24,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isUsed
                  ? const Color(0xFFEF4444)
                  : (isAvailable
                      ? const Color(0xFFA78BFA)
                      : Colors.grey.shade300),
              border: Border.all(
                color: isUsed
                    ? const Color(0xFFB91C1C)
                    : const Color(0xFF7C3AED),
                width: 2,
              ),
            ),
            child: isUsed
                ? const Icon(Icons.close, size: 14, color: Colors.white)
                : const Icon(Icons.circle, size: 8, color: Colors.white),
          ),
        );
      }),
    );
  }

  Widget _buildFeedbackBanner(RoundState round) {
    final isCorrect = round.feedbackType == FeedbackType.correct;
    final isWrong = round.feedbackType == FeedbackType.wrong;

    Color bgColor = const Color(0xFFF1F5F9);
    Color textColor = const Color(0xFF141720);
    Color borderColor = const Color(0xFFCBD5E1);
    IconData icon = Icons.info_outline;

    if (isCorrect) {
      bgColor = const Color(0xFFDCFCE7);
      textColor = const Color(0xFF14532D);
      borderColor = const Color(0xFF4ADE80);
      icon = Icons.check_circle_outline;
    } else if (isWrong) {
      bgColor = const Color(0xFFFFE4E6);
      textColor = const Color(0xFF881337);
      borderColor = const Color(0xFFFB7185);
      icon = Icons.cancel_outlined;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: borderColor),
      ),
      child: Row(
        children: [
          Icon(icon, color: textColor, size: 22),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              round.feedbackMessage,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
