import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/providers.dart';
import '../../domain/models/level_config.dart';

class LevelConfigScreen extends ConsumerWidget {
  const LevelConfigScreen({super.key});

  void _showEditDialog(BuildContext context, WidgetRef ref, LevelConfig config) {
    final titleCtrl = TextEditingController(text: config.title);
    final passCtrl = TextEditingController(text: config.passPercent.toString());
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Edit Level ${config.level} Config'),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: titleCtrl,
                decoration: const InputDecoration(
                  labelText: 'Level Title',
                  border: OutlineInputBorder(),
                ),
                validator: (v) => (v == null || v.trim().isEmpty) ? 'Title cannot be empty' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: passCtrl,
                decoration: const InputDecoration(
                  labelText: 'Pass Percentage (50 - 100%)',
                  border: OutlineInputBorder(),
                  suffixText: '%',
                ),
                keyboardType: TextInputType.number,
                validator: (v) {
                  final parsed = int.tryParse(v ?? '');
                  if (parsed == null || parsed < 50 || parsed > 100) {
                    return 'Must be an integer between 50 and 100';
                  }
                  return null;
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () async {
              if (!formKey.currentState!.validate()) return;

              final adminId = ref.read(currentUserProvider)?.userId ?? 'admin-001';
              final repo = ref.read(adminRepositoryProvider);

              await repo.updateLevelConfig(
                config.level,
                title: titleCtrl.text.trim(),
                passPercent: int.parse(passCtrl.text.trim()),
                adminId: adminId,
              );

              ref.invalidate(levelConfigsProvider);

              if (context.mounted) {
                Navigator.of(ctx).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Level ${config.level} configuration updated!'),
                    backgroundColor: Colors.green,
                  ),
                );
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final levelsAsync = ref.watch(levelConfigsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Levels Configuration • লেভেল সেটিংস'),
      ),
      body: levelsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error loading level configs: $err')),
        data: (configs) {
          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: configs.length,
            separatorBuilder: (_, _) => const SizedBox(height: 8),
            itemBuilder: (context, index) {
              final c = configs[index];
              return Card(
                elevation: 1,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  leading: CircleAvatar(
                    backgroundColor: Colors.indigo.shade50,
                    child: Text(
                      'L${c.level}',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo.shade800),
                    ),
                  ),
                  title: Text(
                    c.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'Unlock Threshold: ${c.passPercent}% mastered to unlock Level ${c.level + 1}',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.edit, color: Colors.indigo),
                    onPressed: () => _showEditDialog(context, ref, c),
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
