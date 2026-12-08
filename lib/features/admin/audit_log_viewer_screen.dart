import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../data/providers.dart';
import '../../domain/models/audit_log_entry.dart';

class AuditLogViewerScreen extends ConsumerStatefulWidget {
  const AuditLogViewerScreen({super.key});

  @override
  ConsumerState<AuditLogViewerScreen> createState() => _AuditLogViewerScreenState();
}

class _AuditLogViewerScreenState extends ConsumerState<AuditLogViewerScreen> {
  final TextEditingController _searchController = TextEditingController();

  static const List<String> _actionTypes = [
    'CREATE_WORD',
    'UPDATE_WORD',
    'ENABLE_WORD',
    'DISABLE_WORD',
    'IMPORT_CSV',
    'CREATE_AUTHOR',
    'ENABLE_ACCOUNT',
    'DISABLE_ACCOUNT',
    'RESET_LEARNER_PROGRESS',
    'UPDATE_LEVEL_CONFIG',
    'UPDATE_APP_CONFIG',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String val) {
    ref.read(auditLogFilterProvider.notifier).update(
          (s) => s.copyWith(query: val.trim()),
        );
  }

  void _onActionTypeSelected(String? action) {
    ref.read(auditLogFilterProvider.notifier).update(
          (s) => s.copyWith(actionType: action, clearActionType: action == null),
        );
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(auditLogFilterProvider);
    final logsAsync = ref.watch(auditLogsListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('System Audit Trail • অডিট লগ'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh',
            onPressed: () => ref.invalidate(auditLogsListProvider),
          ),
        ],
      ),
      body: Column(
        children: [
          // Filter Bar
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
                    hintText: 'Search audit logs by actor, table, or details...',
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
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      DropdownButton<String?>(
                        value: filter.actionType,
                        hint: const Text('All Actions'),
                        underline: const SizedBox(),
                        items: [
                          const DropdownMenuItem(value: null, child: Text('All Actions')),
                          ..._actionTypes.map(
                            (a) => DropdownMenuItem(value: a, child: Text(a)),
                          ),
                        ],
                        onChanged: _onActionTypeSelected,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Log List
          Expanded(
            child: logsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(child: Text('Error loading audit trail: $err')),
              data: (logs) {
                if (logs.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.history_outlined, size: 64, color: Colors.grey.shade400),
                        const SizedBox(height: 12),
                        Text(
                          'No audit log entries found',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: logs.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final log = logs[index];
                    return _buildLogCard(log);
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLogCard(AuditLogEntry log) {
    final dateFormat = DateFormat('yyyy-MM-dd HH:mm:ss');
    final timeStr = dateFormat.format(log.loggedAt);

    return Card(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _buildActionBadge(log.actionType),
                const Spacer(),
                Text(
                  timeStr,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.person_outline, size: 14, color: Colors.grey.shade700),
                const SizedBox(width: 4),
                Text(
                  'Actor: ${log.userId}',
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                ),
                const SizedBox(width: 16),
                Icon(Icons.table_chart_outlined, size: 14, color: Colors.grey.shade700),
                const SizedBox(width: 4),
                Text(
                  '${log.targetTable} • ID: ${log.targetId}',
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade800),
                ),
              ],
            ),
            if (log.details != null && log.details!.isNotEmpty) ...[
              const SizedBox(height: 6),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: Text(
                  log.details!,
                  style: const TextStyle(fontFamily: 'monospace', fontSize: 11),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildActionBadge(String action) {
    Color bg;
    Color fg;

    if (action.contains('CREATE')) {
      bg = Colors.green.shade50;
      fg = Colors.green.shade800;
    } else if (action.contains('DISABLE') || action.contains('RESET')) {
      bg = Colors.red.shade50;
      fg = Colors.red.shade800;
    } else if (action.contains('UPDATE') || action.contains('ENABLE')) {
      bg = Colors.blue.shade50;
      fg = Colors.blue.shade800;
    } else {
      bg = Colors.purple.shade50;
      fg = Colors.purple.shade800;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        action,
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11, color: fg),
      ),
    );
  }
}
