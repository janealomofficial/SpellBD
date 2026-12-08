import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../data/providers.dart';
import 'add_edit_word_screen.dart';
import 'csv_import_screen.dart';
import 'most_missed_words_screen.dart';
import 'word_library_screen.dart';

class AuthorDashboardScreen extends ConsumerWidget {
  const AuthorDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authStateProvider);
    final user = authState.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('SpellBD Author Studio'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
            onPressed: () => _confirmSignOut(context, ref),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Author Profile Card
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 30,
                      backgroundColor: Colors.teal,
                      child: Icon(Icons.edit_note, size: 36, color: Colors.white),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.displayName ?? 'Content Author',
                            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            user?.email ?? '',
                            style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.teal.shade50,
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(color: Colors.teal.shade200),
                            ),
                            child: Text(
                              'AUTHOR ROLE',
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                color: Colors.teal.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            const Text(
              'Author Workspace • কনটেন্ট পরিচালনা',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),

            // Navigation Grid/Cards
            // 1. Word Library
            _buildActionTile(
              context: context,
              icon: Icons.menu_book,
              color: Colors.teal,
              title: 'Word Library (শব্দ ভাণ্ডার)',
              subtitle: 'Search, filter, edit accepted spellings & disable words',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const WordLibraryScreen()),
                );
              },
            ),
            const SizedBox(height: 10),

            // 2. Add New Word
            _buildActionTile(
              context: context,
              icon: Icons.add_circle_outline,
              color: Colors.indigo,
              title: 'Add New Word (নতুন শব্দ যোগ)',
              subtitle: 'Add a new Bangla word with accepted English spellings',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const AddEditWordScreen()),
                );
              },
            ),
            const SizedBox(height: 10),

            // 3. Import CSV
            _buildActionTile(
              context: context,
              icon: Icons.file_upload_outlined,
              color: Colors.orange.shade800,
              title: 'Import Words from CSV (সিএসভি ইমপোর্ট)',
              subtitle: 'Bulk import words with validation and error preview',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const CsvImportScreen()),
                );
              },
            ),
            const SizedBox(height: 10),

            // 4. Most Missed Words
            _buildActionTile(
              context: context,
              icon: Icons.analytics_outlined,
              color: Colors.red.shade700,
              title: 'Most-Missed Words (সর্বাধিক ভুল হওয়া শব্দ)',
              subtitle: 'Analyze learner difficulty and update accepted spellings',
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (_) => const MostMissedWordsScreen()),
                );
              },
            ),

            const SizedBox(height: 24),
            OutlinedButton.icon(
              icon: const Icon(Icons.logout, color: Colors.red),
              label: const Text('Sign Out (লগআউট)', style: TextStyle(color: Colors.red)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.red),
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
              onPressed: () => _confirmSignOut(context, ref),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionTile({
    required BuildContext context,
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha: 0.12),
          child: Icon(icon, color: color),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        subtitle: Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }

  void _confirmSignOut(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out from the Author studio?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogCtx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.of(dialogCtx).pop();
              await ref.read(authStateProvider.notifier).logout();
              if (context.mounted) {
                context.go('/login');
              }
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }
}
