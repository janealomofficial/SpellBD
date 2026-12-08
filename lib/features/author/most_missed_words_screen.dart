import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import 'add_edit_word_screen.dart';

class MostMissedWordsScreen extends ConsumerWidget {
  const MostMissedWordsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mostMissedAsync = ref.watch(mostMissedWordsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Most-Missed Words • সর্বাধিক ভুল হওয়া শব্দ'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: () => ref.invalidate(mostMissedWordsProvider),
          ),
        ],
      ),
      body: mostMissedAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error loading analytics: $err')),
        data: (missedList) {
          if (missedList.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(32),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.thumb_up_alt_outlined, size: 64, color: Colors.green.shade400),
                    const SizedBox(height: 16),
                    const Text(
                      'No Missed Words Recorded Yet',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'As learners practice and encounter tricky words, the most frequently missed words will appear here with analytics.\n\nশিক্ষার্থীরা অনুশীলন শুরু করলে বেশি ভুল হওয়া শব্দগুলো এখানে দেখা যাবে।',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey.shade600, height: 1.4),
                    ),
                  ],
                ),
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: missedList.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = missedList[index];
              final rank = index + 1;
              final word = item.word;

              return Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Row(
                    children: [
                      // Rank indicator
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: rank <= 3 ? Colors.amber.shade100 : Colors.grey.shade100,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Text(
                          '#$rank',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                            color: rank <= 3 ? Colors.amber.shade900 : Colors.grey.shade800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),

                      // Word Info
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  word.bangla,
                                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.teal.shade50,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    'Lvl ${word.level}',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.teal.shade800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Accepted: ${word.accepted.join(", ")}',
                              style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Icon(Icons.close, size: 14, color: Colors.red.shade700),
                                const SizedBox(width: 4),
                                Text(
                                  'Misses: ${item.missCount} / ${item.attempts} attempts (${item.missRate.toStringAsFixed(1)}%)',
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.red.shade700,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      // Edit Word Button
                      IconButton(
                        icon: const Icon(Icons.edit_note, color: Colors.teal),
                        tooltip: 'Edit Word',
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => AddEditWordScreen(wordToEdit: word),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
