import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../domain/csv_word_importer.dart';
import '../../domain/models/csv_import_result.dart';

class CsvImportScreen extends ConsumerStatefulWidget {
  const CsvImportScreen({super.key});

  @override
  ConsumerState<CsvImportScreen> createState() => _CsvImportScreenState();
}

class _CsvImportScreenState extends ConsumerState<CsvImportScreen> {
  final TextEditingController _csvController = TextEditingController();
  CsvImportResult? _previewResult;
  bool _isImporting = false;

  static const String _sampleCsv = '''bangla,accepted,level,difficulty
সূর্য,sun,1,easy
বিদ্যালয়,school|academy,1,medium
স্বাধীনতা,freedom|liberty|independence,5,hard
নদী,river,1,easy
ফুল,flower,1,easy''';

  @override
  void dispose() {
    _csvController.dispose();
    super.dispose();
  }

  void _loadSample() {
    setState(() {
      _csvController.text = _sampleCsv;
      _previewResult = null;
    });
  }

  void _handleParse() {
    final text = _csvController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please paste or enter CSV text first.')),
      );
      return;
    }

    final authorId = ref.read(currentUserProvider)?.userId ?? 'author-001';
    final result = CsvWordImporter.parseCsv(text, authorId: authorId);

    setState(() {
      _previewResult = result;
    });
  }

  Future<void> _handleConfirmImport() async {
    if (_previewResult == null || _previewResult!.validWords.isEmpty) return;

    setState(() {
      _isImporting = true;
    });

    try {
      final authorId = ref.read(currentUserProvider)?.userId ?? 'author-001';
      final repo = ref.read(wordAuthorRepositoryProvider);

      await repo.importWordsFromCsv(_csvController.text, authorId: authorId);

      ref.invalidate(authorWordsListProvider);

      if (!mounted) return;

      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.check_circle, color: Colors.green),
              SizedBox(width: 8),
              Text('Import Successful'),
            ],
          ),
          content: Text(
            'Successfully imported ${_previewResult!.validWords.length} words into the database!\n\nসফলভাবে শব্দগুলো ডাটাবেজে যুক্ত করা হয়েছে।',
          ),
          actions: [
            FilledButton(
              onPressed: () {
                Navigator.of(ctx).pop();
                Navigator.of(context).pop();
              },
              child: const Text('Done'),
            ),
          ],
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Import failed: $e'), backgroundColor: Colors.red),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isImporting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Import Words from CSV • সিএসভি ইমপোর্ট'),
        actions: [
          TextButton.icon(
            onPressed: _loadSample,
            icon: const Icon(Icons.paste),
            label: const Text('Load Sample'),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Guidelines Card
              Card(
                elevation: 0,
                color: Colors.teal.shade50,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.teal.shade200),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.info_outline, color: Colors.teal.shade800),
                          const SizedBox(width: 8),
                          Text(
                            'CSV Format Specifications',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                              color: Colors.teal.shade900,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Columns: bangla, accepted, level, difficulty\n'
                        '• accepted: Separate multiple spellings with pipe "|"\n'
                        '• level: Integer from 1 to 10\n'
                        '• difficulty: easy, medium, or hard',
                        style: TextStyle(fontSize: 13, height: 1.4),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),

              // CSV Text Area
              TextField(
                controller: _csvController,
                maxLines: 8,
                decoration: InputDecoration(
                  labelText: 'CSV Content (সিএসভি টেক্সট)',
                  hintText: 'Paste CSV text here...\n$_sampleCsv',
                  border: const OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                style: const TextStyle(fontFamily: 'monospace', fontSize: 13),
              ),
              const SizedBox(height: 12),

              FilledButton.icon(
                onPressed: _handleParse,
                icon: const Icon(Icons.preview),
                label: const Text('Parse & Preview (যাচাই ও প্রিভিউ করুন)'),
                style: FilledButton.styleFrom(
                  backgroundColor: Colors.teal,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
              ),

              // Preview Section
              if (_previewResult != null) ...[
                const SizedBox(height: 24),
                const Divider(),
                const SizedBox(height: 12),

                // Summary Row
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.green.shade300),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '${_previewResult!.validWords.length}',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.green.shade900,
                              ),
                            ),
                            Text(
                              'Valid Words',
                              style: TextStyle(fontSize: 12, color: Colors.green.shade800),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _previewResult!.errors.isEmpty ? Colors.grey.shade50 : Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: _previewResult!.errors.isEmpty ? Colors.grey.shade300 : Colors.red.shade300,
                          ),
                        ),
                        child: Column(
                          children: [
                            Text(
                              '${_previewResult!.errors.length}',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: _previewResult!.errors.isEmpty ? Colors.grey.shade700 : Colors.red.shade900,
                              ),
                            ),
                            Text(
                              'Invalid Rows',
                              style: TextStyle(
                                fontSize: 12,
                                color: _previewResult!.errors.isEmpty ? Colors.grey.shade600 : Colors.red.shade800,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Error List (if any)
                if (_previewResult!.errors.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    'Errors to Fix (${_previewResult!.errors.length}):',
                    style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red),
                  ),
                  const SizedBox(height: 8),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _previewResult!.errors.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 6),
                    itemBuilder: (context, idx) {
                      final err = _previewResult!.errors[idx];
                      return Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.red.shade200),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Row ${err.rowNumber}: ${err.errorMessage}',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                                color: Colors.red.shade900,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              err.rawRow,
                              style: TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 11,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ],

                // Valid Preview List
                if (_previewResult!.validWords.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  Text(
                    'Valid Words Ready to Import (${_previewResult!.validWords.length}):',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _previewResult!.validWords.length.clamp(0, 10),
                    separatorBuilder: (_, _) => const SizedBox(height: 4),
                    itemBuilder: (context, idx) {
                      final w = _previewResult!.validWords[idx];
                      return ListTile(
                        dense: true,
                        tileColor: Colors.grey.shade50,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                        title: Text('${w.bangla} → ${w.accepted.join(", ")}'),
                        subtitle: Text('Level ${w.level} • ${w.difficulty.toUpperCase()}'),
                        leading: const Icon(Icons.check, color: Colors.green, size: 18),
                      );
                    },
                  ),
                  if (_previewResult!.validWords.length > 10) ...[
                    const SizedBox(height: 4),
                    Text(
                      '...and ${_previewResult!.validWords.length - 10} more words',
                      style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey.shade600),
                    ),
                  ],
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _isImporting ? null : _handleConfirmImport,
                    icon: _isImporting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                          )
                        : const Icon(Icons.cloud_upload_outlined),
                    label: Text(
                      'Confirm & Import ${_previewResult!.validWords.length} Words',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.green.shade700,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}
