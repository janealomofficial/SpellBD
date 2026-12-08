import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/config/app_config.dart';
import '../../data/providers.dart';
import '../../domain/models/reward_rules.dart';

class RewardRulesScreen extends ConsumerStatefulWidget {
  const RewardRulesScreen({super.key});

  @override
  ConsumerState<RewardRulesScreen> createState() => _RewardRulesScreenState();
}

class _RewardRulesScreenState extends ConsumerState<RewardRulesScreen> {
  final _formKey = GlobalKey<FormState>();

  final _freeAttemptsCtrl = TextEditingController();
  final _retryCostCtrl = TextEditingController();
  final _hardRewardCtrl = TextEditingController();
  final _streakLengthCtrl = TextEditingController();
  final _streakRewardCtrl = TextEditingController();
  final _activeDayMinCtrl = TextEditingController();
  final _maxBalanceCtrl = TextEditingController();
  final _startingCreditsCtrl = TextEditingController();

  bool _isSaving = false;
  bool _isLoaded = false;

  @override
  void dispose() {
    _freeAttemptsCtrl.dispose();
    _retryCostCtrl.dispose();
    _hardRewardCtrl.dispose();
    _streakLengthCtrl.dispose();
    _streakRewardCtrl.dispose();
    _activeDayMinCtrl.dispose();
    _maxBalanceCtrl.dispose();
    _startingCreditsCtrl.dispose();
    super.dispose();
  }

  void _populateForm(RewardRules rules) {
    if (_isLoaded) return;
    _freeAttemptsCtrl.text = rules.freeAttemptsPerWord.toString();
    _retryCostCtrl.text = rules.retryCost.toString();
    _hardRewardCtrl.text = rules.hardWordReward.toString();
    _streakLengthCtrl.text = rules.streakLength.toString();
    _streakRewardCtrl.text = rules.streakReward.toString();
    _activeDayMinCtrl.text = rules.activeDayMinWords.toString();
    _maxBalanceCtrl.text = rules.maxBalance.toString();
    _startingCreditsCtrl.text = rules.startingCredits.toString();
    _isLoaded = true;
  }

  void _resetToDefaults() {
    setState(() {
      _freeAttemptsCtrl.text = AppConfig.freeAttemptsPerWord.toString();
      _retryCostCtrl.text = AppConfig.retryCost.toString();
      _hardRewardCtrl.text = AppConfig.hardWordReward.toString();
      _streakLengthCtrl.text = AppConfig.streakLength.toString();
      _streakRewardCtrl.text = AppConfig.streakReward.toString();
      _activeDayMinCtrl.text = AppConfig.activeDayMinWords.toString();
      _maxBalanceCtrl.text = AppConfig.maxBalance.toString();
      _startingCreditsCtrl.text = AppConfig.startingCredits.toString();
    });
  }

  Future<void> _handleSave() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);
    try {
      final updatedRules = RewardRules(
        freeAttemptsPerWord: int.parse(_freeAttemptsCtrl.text.trim()),
        retryCost: int.parse(_retryCostCtrl.text.trim()),
        hardWordReward: int.parse(_hardRewardCtrl.text.trim()),
        streakLength: int.parse(_streakLengthCtrl.text.trim()),
        streakReward: int.parse(_streakRewardCtrl.text.trim()),
        activeDayMinWords: int.parse(_activeDayMinCtrl.text.trim()),
        maxBalance: int.parse(_maxBalanceCtrl.text.trim()),
        startingCredits: int.parse(_startingCreditsCtrl.text.trim()),
      );

      final adminId = ref.read(currentUserProvider)?.userId ?? 'admin-001';
      final repo = ref.read(adminRepositoryProvider);

      await repo.updateRewardRules(updatedRules, adminId: adminId);
      ref.invalidate(rewardRulesProvider);

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Reward economy rules saved successfully!'),
          backgroundColor: Colors.green,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error saving rules: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final rulesAsync = ref.watch(rewardRulesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reward Economy Rules • গেমের নিয়ম ও পুরস্কার'),
        actions: [
          TextButton(
            onPressed: _resetToDefaults,
            child: const Text('Reset Defaults'),
          ),
        ],
      ),
      body: rulesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error loading rules: $err')),
        data: (rules) {
          _populateForm(rules);

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSectionHeader('Credits & Attempts / ক্রেডিট ও প্রচেষ্টা'),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _buildNumberField(
                              controller: _freeAttemptsCtrl,
                              label: 'Free Attempts Per Word',
                              helper: 'Default 3 attempts with progressive hints',
                            ),
                            const SizedBox(height: 12),
                            _buildNumberField(
                              controller: _retryCostCtrl,
                              label: 'Paid Retry Cost (Credits)',
                              helper: 'Credits spent for 1 extra attempt',
                            ),
                            const SizedBox(height: 12),
                            _buildNumberField(
                              controller: _hardRewardCtrl,
                              label: 'Hard Word Reward (Credits)',
                              helper: 'Awarded first time a HARD word is mastered',
                            ),
                            const SizedBox(height: 12),
                            _buildNumberField(
                              controller: _startingCreditsCtrl,
                              label: 'Starting Credits for New Learners',
                              helper: 'Initial wallet balance upon registration',
                            ),
                            const SizedBox(height: 12),
                            _buildNumberField(
                              controller: _maxBalanceCtrl,
                              label: 'Maximum Wallet Credit Cap',
                              helper: 'Cap on wallet (excess credits discarded)',
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                    _buildSectionHeader('Streaks & Active Days / স্ট্রিক ও সক্রিয় দিন'),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            _buildNumberField(
                              controller: _activeDayMinCtrl,
                              label: 'Active Day Minimum Words',
                              helper: 'Distinct words practiced to count as active',
                            ),
                            const SizedBox(height: 12),
                            _buildNumberField(
                              controller: _streakLengthCtrl,
                              label: 'Streak Cycle Length (Days)',
                              helper: 'Days required to trigger streak reward',
                            ),
                            const SizedBox(height: 12),
                            _buildNumberField(
                              controller: _streakRewardCtrl,
                              label: 'Streak Completion Reward (Credits)',
                              helper: 'Credits awarded when 7-day streak completes',
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    FilledButton(
                      onPressed: _isSaving ? null : _handleSave,
                      style: FilledButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      child: _isSaving
                          ? const SizedBox(
                              width: 20,
                              height: 20,
                              child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                            )
                          : const Text(
                              'Save Economy Rules (সংরক্ষণ করুন)',
                              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Colors.indigo),
      ),
    );
  }

  Widget _buildNumberField({
    required TextEditingController controller,
    required String label,
    required String helper,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        helperText: helper,
        border: const OutlineInputBorder(),
        isDense: true,
      ),
      keyboardType: TextInputType.number,
      validator: (v) {
        final parsed = int.tryParse(v ?? '');
        if (parsed == null || parsed < 0) {
          return 'Enter a valid non-negative number';
        }
        return null;
      },
    );
  }
}
