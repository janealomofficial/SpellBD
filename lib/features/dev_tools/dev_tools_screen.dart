import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../domain/models/word.dart';
import '../../domain/models/word_progress.dart';

class DevToolsScreen extends ConsumerStatefulWidget {
  const DevToolsScreen({super.key});

  @override
  ConsumerState<DevToolsScreen> createState() => _DevToolsScreenState();
}

class _DevToolsScreenState extends ConsumerState<DevToolsScreen> {
  void _showSnack(String msg) {
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(msg), duration: const Duration(seconds: 2)),
      );
    }
  }

  Future<void> _addCredits(int amount) async {
    final creditRepo = ref.read(creditRepositoryProvider);
    try {
      final newBal = await creditRepo.addTransaction(
        delta: amount,
        type: 'dev_grant',
        refId: 'dev_grant_${DateTime.now().millisecondsSinceEpoch}',
      );
      ref.invalidate(creditBalanceProvider);
      ref.invalidate(creditLedgerProvider);
      _showSnack('Added +$amount credits! New balance: $newBal');
    } catch (e) {
      _showSnack('Error adding credits: $e');
    }
  }

  Future<void> _setMasteredCount(int targetCount) async {
    final db = ref.read(databaseProvider);
    final allWords = await db.getAllWords();
    if (allWords.isEmpty) {
      _showSnack('Database is empty! Seed words first.');
      return;
    }

    final wordsToMaster = allWords.take(targetCount).toList();

    // If word bank has fewer than targetCount words (e.g. initial 150 words),
    // generate mock word records to reach targetCount so certificate triggers can be tested!
    if (allWords.length < targetCount) {
      final mockWords = <Word>[];
      for (int i = allWords.length + 1; i <= targetCount; i++) {
        mockWords.add(
          Word(
            id: 'mock_word_${i.toString().padLeft(6, '0')}',
            bangla: 'শব্দ $i',
            accepted: ['word$i'],
            level: 1,
            difficulty: 'easy',
            example: 'Example for word $i',
          ),
        );
      }
      await db.insertOrUpdateWords(mockWords);
      wordsToMaster.addAll(mockWords);
    }

    for (final word in wordsToMaster) {
      await db.saveWordProgress(
        WordProgress(
          wordId: word.id,
          status: WordStatus.mastered,
          attempts: 1,
          missCount: 0,
          lastAttemptAt: DateTime.now(),
        ),
      );
    }

    ref.invalidate(totalMasteredCountProvider);
    ref.invalidate(levelsInfoProvider);
    _showSnack('Mastered count set to $targetCount words!');
  }

  Future<void> _simulate7ActiveDays() async {
    final streakRepo = ref.read(streakRepositoryProvider);
    final now = DateTime.now();

    for (int i = 6; i >= 1; i--) {
      final pastDate = now.subtract(Duration(days: i));
      for (int w = 1; w <= 10; w++) {
        await streakRepo.recordWordAttempt('mock_streak_w_$w', simulatedNow: pastDate);
      }
    }

    // Day 7: today
    for (int w = 1; w <= 10; w++) {
      await streakRepo.recordWordAttempt('mock_streak_w_$w', simulatedNow: now);
    }

    ref.invalidate(streakInfoProvider);
    ref.invalidate(creditBalanceProvider);
    ref.invalidate(creditLedgerProvider);
    _showSnack('Simulated 7 consecutive active days! +10 credits awarded.');
  }

  Future<void> _resetAllData() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Factory Reset?'),
        content: const Text('This will delete all progress, resets credits to 3, streak to 0, and clear certificates.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reset Everything'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;

    final db = ref.read(databaseProvider);
    await db.resetAllData();
    final wordRepo = ref.read(wordRepositoryProvider);
    await wordRepo.initializeDatabaseIfNeeded();

    ref.invalidate(totalMasteredCountProvider);
    ref.invalidate(levelsInfoProvider);
    ref.invalidate(creditBalanceProvider);
    ref.invalidate(creditLedgerProvider);
    ref.invalidate(streakInfoProvider);
    ref.invalidate(certificatesListProvider);

    _showSnack('All data factory reset completed!');
  }

  @override
  Widget build(BuildContext context) {
    if (!kDebugMode) {
      return const Scaffold(
        body: Center(child: Text('Developer Tools are disabled in release builds.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Developer Tools / ডেভেলপার মেনু'),
        backgroundColor: Colors.blueGrey.shade800,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Banner
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.amber.shade100,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.amber.shade400),
            ),
            child: const Row(
              children: [
                Icon(Icons.bug_report_rounded, color: Colors.brown),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Debug sandbox for testing economy, streaks, and certificate milestones without hours of play.',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Section 1: Economy & Credits
          const Text('Credits Economy', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _addCredits(10),
                  icon: const Icon(Icons.add),
                  label: const Text('+10 Credits'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _addCredits(50),
                  icon: const Icon(Icons.add),
                  label: const Text('+50 Credits'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Section 2: Certificate Milestones
          const Text('Certificate Milestones', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 4),
          const Text('Set mastered words count to immediately test certificate unlocking:', style: TextStyle(fontSize: 12, color: Colors.grey)),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _setMasteredCount(495),
                  child: const Text('Set 495 Words\n(5 words to 500)'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => _setMasteredCount(995),
                  child: const Text('Set 995 Words\n(5 words to 1000)'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Section 3: Streaks
          const Text('Streak Simulation', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            onPressed: _simulate7ActiveDays,
            icon: const Icon(Icons.local_fire_department_rounded, color: Colors.deepOrange),
            label: const Text('Simulate Complete 7 Active Days (+10 Coins)'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
          const SizedBox(height: 32),

          // Section 4: Factory Reset
          const Divider(),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: _resetAllData,
            icon: const Icon(Icons.delete_forever_rounded),
            label: const Text('Reset All Data (Factory Default)'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade700,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ],
      ),
    );
  }
}
