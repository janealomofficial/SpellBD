import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../domain/models/word.dart';
import '../../domain/word_validator.dart';

class AddEditWordScreen extends ConsumerStatefulWidget {
  final Word? wordToEdit;

  const AddEditWordScreen({super.key, this.wordToEdit});

  @override
  ConsumerState<AddEditWordScreen> createState() => _AddEditWordScreenState();
}

class _AddEditWordScreenState extends ConsumerState<AddEditWordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _banglaController = TextEditingController();
  final _spellingController = TextEditingController();
  final _exampleController = TextEditingController();
  final _audioPathController = TextEditingController();

  final List<String> _acceptedSpellings = [];
  int _selectedLevel = 1;
  String _selectedDifficulty = 'easy';
  bool _isActive = true;
  bool _isSaving = false;
  String? _spellingError;

  bool get _isEditing => widget.wordToEdit != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      final w = widget.wordToEdit!;
      _banglaController.text = w.bangla;
      _acceptedSpellings.addAll(w.accepted);
      _selectedLevel = w.level;
      _selectedDifficulty = w.difficulty.toLowerCase();
      _exampleController.text = w.example;
      _isActive = w.isActive;
    }
  }

  @override
  void dispose() {
    _banglaController.dispose();
    _spellingController.dispose();
    _exampleController.dispose();
    _audioPathController.dispose();
    super.dispose();
  }

  void _addSpellingTag() {
    final text = _spellingController.text.trim();
    if (text.isEmpty) return;

    final lower = text.toLowerCase();
    if (_acceptedSpellings.any((s) => s.toLowerCase() == lower)) {
      setState(() {
        _spellingError = 'Spelling "$text" is already added.';
      });
      return;
    }

    setState(() {
      _acceptedSpellings.add(text);
      _spellingController.clear();
      _spellingError = null;
    });
  }

  void _removeSpellingTag(String tag) {
    setState(() {
      _acceptedSpellings.remove(tag);
      if (_acceptedSpellings.isEmpty) {
        _spellingError = 'At least one accepted English spelling is required.';
      }
    });
  }

  Future<void> _handleSave() async {
    setState(() {
      _spellingError = null;
    });

    final spellErr = WordValidator.validateAcceptedSpellings(_acceptedSpellings);
    if (spellErr != null) {
      setState(() {
        _spellingError = spellErr;
      });
      return;
    }

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isSaving = true;
    });

    try {
      final authUser = ref.read(currentUserProvider);
      final authorId = authUser?.userId ?? 'author-001';
      final repo = ref.read(wordAuthorRepositoryProvider);

      if (_isEditing) {
        final updated = widget.wordToEdit!.copyWith(
          bangla: _banglaController.text.trim(),
          accepted: _acceptedSpellings,
          level: _selectedLevel,
          difficulty: _selectedDifficulty,
          example: _exampleController.text.trim(),
          isActive: _isActive,
          updatedAt: DateTime.now(),
        );
        await repo.updateWord(updated, authorId: authorId);
      } else {
        final now = DateTime.now();
        final firstSlug = _acceptedSpellings.first.replaceAll(RegExp(r'[^a-zA-Z0-9]'), '_').toLowerCase();
        final wordId = 'w_${_selectedLevel}_${firstSlug}_${now.millisecondsSinceEpoch}';

        final newWord = Word(
          id: wordId,
          bangla: _banglaController.text.trim(),
          accepted: _acceptedSpellings,
          level: _selectedLevel,
          difficulty: _selectedDifficulty,
          example: _exampleController.text.trim(),
          createdBy: authorId,
          updatedAt: now,
          isActive: _isActive,
        );
        await repo.addWord(newWord, authorId: authorId);
      }

      ref.invalidate(authorWordsListProvider);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEditing ? 'Word updated successfully!' : 'Word added successfully!'),
          backgroundColor: Colors.green,
        ),
      );

      Navigator.of(context).pop();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error saving word: $e'),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Edit Word • সম্পাদনা' : 'Add New Word • নতুন শব্দ'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Bangla Word Input
                TextFormField(
                  controller: _banglaController,
                  decoration: const InputDecoration(
                    labelText: 'Bangla Word (বাংলা শব্দ)*',
                    hintText: 'যেমন: বিদ্যালয়, সূর্য, স্বাধীনতা',
                    prefixIcon: Icon(Icons.translate),
                    border: OutlineInputBorder(),
                  ),
                  validator: WordValidator.validateBangla,
                ),
                const SizedBox(height: 20),

                // Accepted English Spellings (Tag Input)
                Text(
                  'Accepted English Spellings (গৃহীত ইংরেজি বানান)*',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey.shade800,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _spellingController,
                        decoration: const InputDecoration(
                          hintText: 'Type spelling & tap + (e.g. school)',
                          border: OutlineInputBorder(),
                          isDense: true,
                        ),
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => _addSpellingTag(),
                      ),
                    ),
                    const SizedBox(width: 8),
                    FilledButton.icon(
                      onPressed: _addSpellingTag,
                      icon: const Icon(Icons.add),
                      label: const Text('Add'),
                    ),
                  ],
                ),
                if (_spellingError != null) ...[
                  const SizedBox(height: 6),
                  Text(
                    _spellingError!,
                    style: const TextStyle(color: Colors.red, fontSize: 12),
                  ),
                ],
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: _acceptedSpellings.map((tag) {
                    return Chip(
                      label: Text(tag, style: const TextStyle(fontWeight: FontWeight.bold)),
                      backgroundColor: Colors.teal.shade50,
                      side: BorderSide(color: Colors.teal.shade200),
                      deleteIcon: const Icon(Icons.close, size: 16),
                      onDeleted: () => _removeSpellingTag(tag),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                // Level and Difficulty Row
                Row(
                  children: [
                    // Level
                    Expanded(
                      child: DropdownButtonFormField<int>(
                        initialValue: _selectedLevel,
                        decoration: const InputDecoration(
                          labelText: 'Level (লেভেল)*',
                          border: OutlineInputBorder(),
                        ),
                        items: List.generate(10, (i) => i + 1).map((lvl) {
                          return DropdownMenuItem<int>(
                            value: lvl,
                            child: Text('Level $lvl'),
                          );
                        }).toList(),
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedLevel = val);
                        },
                      ),
                    ),
                    const SizedBox(width: 16),
                    // Difficulty
                    Expanded(
                      child: DropdownButtonFormField<String>(
                        initialValue: _selectedDifficulty,
                        decoration: const InputDecoration(
                          labelText: 'Difficulty (কঠিনতা)*',
                          border: OutlineInputBorder(),
                        ),
                        items: const [
                          DropdownMenuItem(value: 'easy', child: Text('Easy (সহজ)')),
                          DropdownMenuItem(value: 'medium', child: Text('Medium (মাঝারি)')),
                          DropdownMenuItem(value: 'hard', child: Text('Hard (কঠিন)')),
                        ],
                        onChanged: (val) {
                          if (val != null) setState(() => _selectedDifficulty = val);
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // Example Sentence
                TextFormField(
                  controller: _exampleController,
                  decoration: const InputDecoration(
                    labelText: 'Example Context / Sentence (ঐচ্ছিক উদাহরণ)',
                    hintText: 'e.g. We go to school every day.',
                    prefixIcon: Icon(Icons.format_quote),
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 20),

                // Audio Path (Optional)
                TextFormField(
                  controller: _audioPathController,
                  decoration: const InputDecoration(
                    labelText: 'Audio Path (.mp3 up to 1 MB) (ঐচ্ছিক অডিও)',
                    hintText: 'assets/audio/custom_word.mp3',
                    prefixIcon: Icon(Icons.audiotrack),
                    border: OutlineInputBorder(),
                  ),
                  validator: WordValidator.validateAudioPath,
                ),
                const SizedBox(height: 20),

                // Status Switch
                SwitchListTile(
                  title: const Text('Word Status (সক্রিয় অবস্থা)'),
                  subtitle: Text(
                    _isActive ? 'Active (Learners will see this word in practice)' : 'Disabled (Hidden from learner sessions)',
                    style: TextStyle(color: _isActive ? Colors.green : Colors.grey, fontSize: 13),
                  ),
                  value: _isActive,
                  onChanged: (val) => setState(() => _isActive = val),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                    side: BorderSide(color: Colors.grey.shade300),
                  ),
                ),
                const SizedBox(height: 28),

                // Save Button
                FilledButton(
                  onPressed: _isSaving ? null : _handleSave,
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    backgroundColor: Colors.teal,
                  ),
                  child: _isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                        )
                      : Text(
                          _isEditing ? 'Save Changes (সংরক্ষণ করুন)' : 'Add Word (শব্দ যুক্ত করুন)',
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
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
