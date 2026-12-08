import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../domain/models/word.dart';
import 'add_edit_word_screen.dart';

class WordLibraryScreen extends ConsumerStatefulWidget {
  const WordLibraryScreen({super.key});

  @override
  ConsumerState<WordLibraryScreen> createState() => _WordLibraryScreenState();
}

class _WordLibraryScreenState extends ConsumerState<WordLibraryScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String val) {
    ref.read(authorWordFilterProvider.notifier).update(
          (s) => s.copyWith(searchQuery: val.trim()),
        );
  }

  void _onLevelSelected(int? lvl) {
    ref.read(authorWordFilterProvider.notifier).update(
          (s) => s.copyWith(level: lvl, clearLevel: lvl == null),
        );
  }

  void _onDifficultySelected(String? diff) {
    ref.read(authorWordFilterProvider.notifier).update(
          (s) => s.copyWith(difficulty: diff, clearDifficulty: diff == null),
        );
  }

  void _onStatusSelected(bool? isActive) {
    ref.read(authorWordFilterProvider.notifier).update(
          (s) => s.copyWith(isActive: isActive, clearActive: isActive == null),
        );
  }

  Future<void> _toggleWordStatus(Word word) async {
    final authorId = ref.read(currentUserProvider)?.userId ?? 'author-001';
    final repo = ref.read(wordAuthorRepositoryProvider);
    final newStatus = !word.isActive;

    await repo.setWordActiveStatus(word.id, newStatus, authorId: authorId);
    ref.invalidate(authorWordsListProvider);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            newStatus ? '"${word.bangla}" has been Enabled' : '"${word.bangla}" has been Disabled',
          ),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(authorWordFilterProvider);
    final wordsAsync = ref.watch(authorWordsListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Word Library • শব্দ ভাণ্ডার'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const AddEditWordScreen()),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('Add Word'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Search & Filter Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              border: Border(bottom: BorderSide(color: Colors.grey.shade200)),
            ),
            child: Column(
              children: [
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Search by Bangla or English spelling...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              _searchController.clear();
                              _onSearchChanged('');
                            },
                          )
                        : null,
                    isDense: true,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  onChanged: _onSearchChanged,
                ),
                const SizedBox(height: 10),
                // Filters Row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      // Level Filter
                      DropdownButton<int?>(
                        value: filter.level,
                        hint: const Text('All Levels'),
                        underline: const SizedBox(),
                        items: [
                          const DropdownMenuItem(value: null, child: Text('All Levels')),
                          ...List.generate(10, (i) => i + 1).map(
                            (l) => DropdownMenuItem(value: l, child: Text('Level $l')),
                          ),
                        ],
                        onChanged: _onLevelSelected,
                      ),
                      const SizedBox(width: 8),
                      // Difficulty Filter
                      ChoiceChip(
                        label: const Text('Easy'),
                        selected: filter.difficulty == 'easy',
                        onSelected: (sel) => _onDifficultySelected(sel ? 'easy' : null),
                      ),
                      const SizedBox(width: 6),
                      ChoiceChip(
                        label: const Text('Med'),
                        selected: filter.difficulty == 'medium',
                        onSelected: (sel) => _onDifficultySelected(sel ? 'medium' : null),
                      ),
                      const SizedBox(width: 6),
                      ChoiceChip(
                        label: const Text('Hard'),
                        selected: filter.difficulty == 'hard',
                        onSelected: (sel) => _onDifficultySelected(sel ? 'hard' : null),
                      ),
                      const SizedBox(width: 12),
                      // Status Filter
                      ChoiceChip(
                        label: const Text('Active'),
                        selected: filter.isActive == true,
                        onSelected: (sel) => _onStatusSelected(sel ? true : null),
                      ),
                      const SizedBox(width: 6),
                      ChoiceChip(
                        label: const Text('Disabled'),
                        selected: filter.isActive == false,
                        onSelected: (sel) => _onStatusSelected(sel ? false : null),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Words List
          Expanded(
            child: wordsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(child: Text('Error loading words: $err')),
              data: (words) {
                if (words.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.search_off, size: 64, color: Colors.grey.shade400),
                        const SizedBox(height: 12),
                        Text(
                          'No words found matching filters',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 80),
                  itemCount: words.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final word = words[index];
                    return Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: word.isActive ? Colors.grey.shade200 : Colors.red.shade100,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Level Badge
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.teal.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.teal.shade200),
                              ),
                              child: Text(
                                'L${word.level}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                  color: Colors.teal.shade800,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            // Word Details
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        word.bangla,
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: word.isActive ? null : Colors.grey,
                                          decoration: word.isActive ? null : TextDecoration.lineThrough,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      // Difficulty Badge
                                      _buildDifficultyBadge(word.difficulty),
                                      const SizedBox(width: 6),
                                      // Active/Disabled Tag
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: word.isActive ? Colors.green.shade50 : Colors.grey.shade100,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          word.isActive ? 'Active' : 'Disabled',
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: word.isActive ? Colors.green.shade800 : Colors.grey.shade600,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  // Accepted spellings
                                  Wrap(
                                    spacing: 4,
                                    runSpacing: 4,
                                    children: word.accepted.map((s) {
                                      return Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: Colors.grey.shade100,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          s,
                                          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500),
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                  if (word.example.isNotEmpty) ...[
                                    const SizedBox(height: 4),
                                    Text(
                                      '"${word.example}"',
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontStyle: FontStyle.italic,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                            // Actions
                            Column(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit_outlined, size: 20),
                                  tooltip: 'Edit Word',
                                  onPressed: () {
                                    Navigator.of(context).push(
                                      MaterialPageRoute(
                                        builder: (_) => AddEditWordScreen(wordToEdit: word),
                                      ),
                                    );
                                  },
                                ),
                                IconButton(
                                  icon: Icon(
                                    word.isActive ? Icons.visibility : Icons.visibility_off,
                                    size: 20,
                                    color: word.isActive ? Colors.green : Colors.grey,
                                  ),
                                  tooltip: word.isActive ? 'Disable Word' : 'Enable Word',
                                  onPressed: () => _toggleWordStatus(word),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDifficultyBadge(String difficulty) {
    Color bg;
    Color fg;
    switch (difficulty.toLowerCase()) {
      case 'easy':
        bg = Colors.green.shade50;
        fg = Colors.green.shade800;
        break;
      case 'hard':
        bg = Colors.red.shade50;
        fg = Colors.red.shade800;
        break;
      case 'medium':
      default:
        bg = Colors.orange.shade50;
        fg = Colors.orange.shade800;
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        difficulty.toUpperCase(),
        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: fg),
      ),
    );
  }
}
