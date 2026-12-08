import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/security/password_hasher.dart';
import '../../data/providers.dart';
import '../../domain/models/user.dart';

class UserManagementScreen extends ConsumerStatefulWidget {
  const UserManagementScreen({super.key});

  @override
  ConsumerState<UserManagementScreen> createState() => _UserManagementScreenState();
}

class _UserManagementScreenState extends ConsumerState<UserManagementScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String val) {
    ref.read(adminUsersFilterProvider.notifier).update(
          (s) => s.copyWith(query: val.trim()),
        );
  }

  void _onRoleSelected(String? role) {
    ref.read(adminUsersFilterProvider.notifier).update(
          (s) => s.copyWith(role: role, clearRole: role == null),
        );
  }

  void _onStatusSelected(String? status) {
    ref.read(adminUsersFilterProvider.notifier).update(
          (s) => s.copyWith(status: status, clearStatus: status == null),
        );
  }

  Future<void> _toggleUserStatus(User user) async {
    final currentAdmin = ref.read(currentUserProvider);
    if (user.userId == currentAdmin?.userId) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('You cannot disable your own admin account.')),
      );
      return;
    }

    final newStatus = user.status == UserStatus.active ? 'disabled' : 'active';
    final repo = ref.read(adminRepositoryProvider);
    final adminId = currentAdmin?.userId ?? 'admin-001';

    await repo.setUserStatus(user.userId, newStatus, adminId: adminId);
    ref.invalidate(adminUsersListProvider);

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${user.displayName} account is now ${newStatus.toUpperCase()}'),
          backgroundColor: newStatus == 'active' ? Colors.green : Colors.red,
        ),
      );
    }
  }

  Future<void> _showResetProgressDialog(User user) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Row(
          children: [
            Icon(Icons.warning_amber_rounded, color: Colors.red),
            SizedBox(width: 8),
            Text('Reset Learner Progress'),
          ],
        ),
        content: Text(
          'Are you sure you want to completely wipe all practice progress, streak days, credits, and certificates for "${user.displayName}"?\n\nThis action is irreversible.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text('Reset Everything'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      final currentAdmin = ref.read(currentUserProvider);
      final repo = ref.read(adminRepositoryProvider);
      final adminId = currentAdmin?.userId ?? 'admin-001';

      await repo.resetLearnerProgress(user.userId, adminId: adminId);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Progress for ${user.displayName} has been reset.'),
            backgroundColor: Colors.orange.shade800,
          ),
        );
      }
    }
  }

  void _showCreateAuthorDialog() {
    final nameCtrl = TextEditingController();
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController(text: 'Author1234');
    final formKey = GlobalKey<FormState>();
    bool isSubmitting = false;

    showDialog(
      context: context,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) => AlertDialog(
          title: const Row(
            children: [
              Icon(Icons.person_add_alt_1, color: Colors.indigo),
              SizedBox(width: 8),
              Text('Create Author Account'),
            ],
          ),
          content: Form(
            key: formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextFormField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Full Name*',
                      prefixIcon: Icon(Icons.badge_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => (v == null || v.trim().isEmpty) ? 'Name is required' : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: emailCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Email Address*',
                      prefixIcon: Icon(Icons.email_outlined),
                      border: OutlineInputBorder(),
                    ),
                    validator: (v) => PasswordHasher.validateEmail(v ?? ''),
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: passCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Temporary Password*',
                      prefixIcon: Icon(Icons.lock_outline),
                      border: OutlineInputBorder(),
                      helperText: 'Min 8 chars, 1 letter & 1 digit',
                    ),
                    validator: (v) => PasswordHasher.validatePassword(v ?? ''),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogCtx).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.indigo),
              onPressed: isSubmitting
                  ? null
                  : () async {
                      if (!formKey.currentState!.validate()) return;

                      setDialogState(() => isSubmitting = true);
                      try {
                        final currentAdmin = ref.read(currentUserProvider);
                        final adminId = currentAdmin?.userId ?? 'admin-001';
                        final repo = ref.read(adminRepositoryProvider);

                        await repo.createAuthorAccount(
                          name: nameCtrl.text.trim(),
                          email: emailCtrl.text.trim(),
                          temporaryPassword: passCtrl.text,
                          adminId: adminId,
                        );

                        ref.invalidate(adminUsersListProvider);

                        if (dialogCtx.mounted) {
                          Navigator.of(dialogCtx).pop();
                        }
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Author account created successfully!'),
                              backgroundColor: Colors.green,
                            ),
                          );
                        }
                      } catch (e) {
                        setDialogState(() => isSubmitting = false);
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
                          );
                        }
                      }
                    },
              child: isSubmitting
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                    )
                  : const Text('Create Author'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filter = ref.watch(adminUsersFilterProvider);
    final usersAsync = ref.watch(adminUsersListProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('User Management • ব্যবহারকারী তালিকা'),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateAuthorDialog,
        icon: const Icon(Icons.person_add),
        label: const Text('Create Author'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          // Filter & Search Header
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
                    hintText: 'Search by user name or email...',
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
                Row(
                  children: [
                    // Role Filter Dropdown
                    DropdownButton<String?>(
                      value: filter.role,
                      hint: const Text('All Roles'),
                      underline: const SizedBox(),
                      items: const [
                        DropdownMenuItem(value: null, child: Text('All Roles')),
                        DropdownMenuItem(value: 'learner', child: Text('Learners')),
                        DropdownMenuItem(value: 'author', child: Text('Authors')),
                        DropdownMenuItem(value: 'admin', child: Text('Admins')),
                      ],
                      onChanged: _onRoleSelected,
                    ),
                    const SizedBox(width: 12),
                    // Status Filter Dropdown
                    DropdownButton<String?>(
                      value: filter.status,
                      hint: const Text('All Status'),
                      underline: const SizedBox(),
                      items: const [
                        DropdownMenuItem(value: null, child: Text('All Status')),
                        DropdownMenuItem(value: 'active', child: Text('Active Only')),
                        DropdownMenuItem(value: 'disabled', child: Text('Disabled Only')),
                      ],
                      onChanged: _onStatusSelected,
                    ),
                  ],
                ),
              ],
            ),
          ),

          // User List
          Expanded(
            child: usersAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (err, _) => Center(child: Text('Error loading users: $err')),
              data: (users) {
                if (users.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.person_off_outlined, size: 64, color: Colors.grey.shade400),
                        const SizedBox(height: 12),
                        Text(
                          'No users found matching query',
                          style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
                        ),
                      ],
                    ),
                  );
                }

                return ListView.separated(
                  padding: const EdgeInsets.only(left: 16, right: 16, top: 12, bottom: 80),
                  itemCount: users.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final u = users[index];
                    final isSelf = u.userId == ref.read(currentUserProvider)?.userId;

                    return Card(
                      elevation: 1,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: u.isActive ? Colors.grey.shade200 : Colors.red.shade100,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: _getRoleColor(u.role).withValues(alpha: 0.15),
                              child: Icon(
                                _getRoleIcon(u.role),
                                color: _getRoleColor(u.role),
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        u.displayName,
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                          color: u.isActive ? null : Colors.grey,
                                          decoration: u.isActive ? null : TextDecoration.lineThrough,
                                        ),
                                      ),
                                      if (isSelf) ...[
                                        const SizedBox(width: 6),
                                        Container(
                                          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.shade50,
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          child: const Text(
                                            'YOU',
                                            style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.blue),
                                          ),
                                        ),
                                      ],
                                    ],
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    u.email,
                                    style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: _getRoleColor(u.role).withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          u.role.name.toUpperCase(),
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: _getRoleColor(u.role),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: u.isActive ? Colors.green.shade50 : Colors.red.shade50,
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          u.status.name.toUpperCase(),
                                          style: TextStyle(
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            color: u.isActive ? Colors.green.shade800 : Colors.red.shade800,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            // Actions Menu
                            PopupMenuButton<String>(
                              onSelected: (val) {
                                if (val == 'toggle_status') {
                                  _toggleUserStatus(u);
                                } else if (val == 'reset_progress') {
                                  _showResetProgressDialog(u);
                                }
                              },
                              itemBuilder: (ctx) => [
                                if (!isSelf)
                                  PopupMenuItem(
                                    value: 'toggle_status',
                                    child: Row(
                                      children: [
                                        Icon(
                                          u.isActive ? Icons.block : Icons.check_circle,
                                          color: u.isActive ? Colors.red : Colors.green,
                                          size: 18,
                                        ),
                                        const SizedBox(width: 8),
                                        Text(u.isActive ? 'Disable Account' : 'Enable Account'),
                                      ],
                                    ),
                                  ),
                                if (u.isLearner)
                                  const PopupMenuItem(
                                    value: 'reset_progress',
                                    child: Row(
                                      children: [
                                        Icon(Icons.restart_alt, color: Colors.orange, size: 18),
                                        SizedBox(width: 8),
                                        Text('Reset Progress'),
                                      ],
                                    ),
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

  Color _getRoleColor(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return Colors.indigo;
      case UserRole.author:
        return Colors.teal;
      case UserRole.learner:
        return Colors.green;
    }
  }

  IconData _getRoleIcon(UserRole role) {
    switch (role) {
      case UserRole.admin:
        return Icons.admin_panel_settings;
      case UserRole.author:
        return Icons.edit_note;
      case UserRole.learner:
        return Icons.school;
    }
  }
}
