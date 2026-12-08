import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../data/providers.dart';

// TODO: Firebase Phase 8 - Future Auth Gate (Google / Email Sign-In)
// Replace or follow local onboarding with cloud authentication gate.

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _pageController = PageController();
  final TextEditingController _nameController = TextEditingController();
  int _currentPage = 0;

  @override
  void dispose() {
    _pageController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeInOut,
      );
    }
  }

  Future<void> _completeOnboarding() async {
    final name = _nameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your name / অনুগ্রহ করে আপনার নাম লিখুন')),
      );
      return;
    }

    final repo = ref.read(profileRepositoryProvider);
    final currentProfile = await repo.getProfile();
    final updated = currentProfile.copyWith(
      displayName: name,
      hasCompletedOnboarding: true,
    );
    await repo.updateProfile(updated);
    ref.invalidate(userProfileProvider);

    if (mounted) {
      context.go('/');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Top Skip Button on slides 0-2
            Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.only(top: 8, right: 16),
                child: _currentPage < 3
                    ? TextButton(
                        onPressed: () {
                          _pageController.animateToPage(
                            3,
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        },
                        child: const Text('Skip / এড়িয়ে যান'),
                      )
                    : const SizedBox(height: 48),
              ),
            ),

            // PageView with 3 slides + 1 name entry slide
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (idx) => setState(() => _currentPage = idx),
                children: [
                  _buildIntroSlide(
                    icon: Icons.spellcheck_rounded,
                    color: Colors.blue.shade700,
                    titleBn: 'বাংলা অর্থ বুঝে ইংরেজি বানান শিখুন',
                    titleEn: 'Master English Spelling with Bangla Meanings',
                    description:
                        'Learn over 700+ curated vocabulary words across 10 progressive levels with clear Bengali translations and example sentences.',
                  ),
                  _buildIntroSlide(
                    icon: Icons.local_fire_department_rounded,
                    color: Colors.deepOrange,
                    titleBn: 'প্রতিদিন ১০টি বানান ও ৭ দিনের স্ট্রিক',
                    titleEn: 'Build a Daily 7-Day Habit',
                    description:
                        'Practice at least 10 words daily to keep your flame burning. Complete 7 consecutive days to earn +10 bonus credits!',
                  ),
                  _buildIntroSlide(
                    icon: Icons.workspace_premium_rounded,
                    color: Colors.amber.shade800,
                    titleBn: 'অর্জন করুন সাফল্য সনদ',
                    titleEn: 'Earn Verifiable Certificates',
                    description:
                        'Reach milestones of 500 and 1,000 mastered words to generate personalized, high-resolution achievement certificates to share with the world.',
                  ),
                  _buildNameEntrySlide(),
                ],
              ),
            ),

            // Dots indicator & Next/Finish buttons
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(4, (index) {
                      final isActive = index == _currentPage;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        margin: const EdgeInsets.symmetric(horizontal: 4),
                        width: isActive ? 24 : 8,
                        height: 8,
                        decoration: BoxDecoration(
                          color: isActive
                              ? Theme.of(context).colorScheme.primary
                              : Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      );
                    }),
                  ),
                  const SizedBox(height: 20),
                  if (_currentPage < 3)
                    ElevatedButton(
                      onPressed: _nextPage,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text('Next / পরবর্তী', style: TextStyle(fontSize: 16)),
                    )
                  else
                    ElevatedButton(
                      onPressed: _completeOnboarding,
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      ),
                      child: const Text('Start Learning / শুরু করুন', style: TextStyle(fontSize: 16)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildIntroSlide({
    required IconData icon,
    required Color color,
    required String titleBn,
    required String titleEn,
    required String description,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 56,
            backgroundColor: color.withValues(alpha: 0.12),
            child: Icon(icon, color: color, size: 64),
          ),
          const SizedBox(height: 36),
          Text(
            titleBn,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            titleEn,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade700,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey.shade600,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNameEntrySlide() {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 40),
          CircleAvatar(
            radius: 48,
            backgroundColor: Colors.amber.shade50,
            child: Icon(Icons.person_outline_rounded, color: Colors.amber.shade800, size: 54),
          ),
          const SizedBox(height: 28),
          const Text(
            'আপনার নাম লিখুন',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'What is your name?\nThis name will be displayed on your certificates of achievement.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.4),
          ),
          const SizedBox(height: 28),
          TextField(
            controller: _nameController,
            textInputAction: TextInputAction.done,
            autofocus: true,
            decoration: InputDecoration(
              labelText: 'Full Name / পুরো নাম',
              hintText: 'e.g. Rahim Ahmed',
              prefixIcon: const Icon(Icons.badge_outlined),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '💡 You can edit this anytime in Settings until your first certificate is issued.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
          ),
        ],
      ),
    );
  }
}
