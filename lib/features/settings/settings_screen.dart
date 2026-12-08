import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../../core/services/notification_service.dart';
import '../../core/widgets/user_avatar.dart';
import '../../data/providers.dart';
import '../../domain/models/user_profile.dart';

// TODO: Firebase Phase 8 - Link Account & Cloud Backup Sync Settings

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  final TextEditingController _nameController = TextEditingController();
  bool _isEditingName = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _updateProfile(UserProfile updated) async {
    final repo = ref.read(profileRepositoryProvider);
    await repo.updateProfile(updated);
    ref.invalidate(userProfileProvider);
  }

  Future<void> _pickImageFromDevice(
    ImageSource source,
    UserProfile profile,
  ) async {
    try {
      final picker = ImagePicker();
      final picked = await picker.pickImage(
        source: source,
        maxWidth: 512,
        maxHeight: 512,
        imageQuality: 85,
      );
      if (picked == null) return;

      final docsDir = await getApplicationDocumentsDirectory();
      final avatarsDir = Directory(p.join(docsDir.path, 'avatars'));
      if (!avatarsDir.existsSync()) {
        avatarsDir.createSync(recursive: true);
      }

      final ext = p.extension(picked.path).isNotEmpty
          ? p.extension(picked.path)
          : '.jpg';
      final fileName = 'avatar_${DateTime.now().millisecondsSinceEpoch}$ext';
      final destFile = File(p.join(avatarsDir.path, fileName));
      await File(picked.path).copy(destFile.path);

      await _updateProfile(profile.copyWith(avatarPath: destFile.path));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xFF141720),
            content: Text(
              'Could not select photo: $e',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        );
      }
    }
  }

  void _showAvatarPickerSheet(UserProfile profile) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF181D2C) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (sheetCtx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white24 : Colors.grey.shade300,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Choose Profile Picture',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF141720),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'প্রোফাইল ছবি বা অবতার বেছে নিন',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: isDark ? Colors.white60 : const Color(0xFF64748B),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.of(sheetCtx).pop();
                          _pickImageFromDevice(ImageSource.gallery, profile);
                        },
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFCDE0FE),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Column(
                            children: [
                              Icon(
                                Icons.photo_library_rounded,
                                color: Color(0xFF141720),
                                size: 26,
                              ),
                              SizedBox(height: 6),
                              Text(
                                'Gallery / গ্যালারি',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF141720),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: InkWell(
                        onTap: () {
                          Navigator.of(sheetCtx).pop();
                          _pickImageFromDevice(ImageSource.camera, profile);
                        },
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFD6A5),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Column(
                            children: [
                              Icon(
                                Icons.camera_alt_rounded,
                                color: Color(0xFF141720),
                                size: 26,
                              ),
                              SizedBox(height: 6),
                              Text(
                                'Camera / ক্যামেরা',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF141720),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Text(
                  'Or pick an avatar',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white70 : const Color(0xFF475569),
                  ),
                ),
                const SizedBox(height: 12),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: kPresetAvatars.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 1.0,
                  ),
                  itemBuilder: (_, index) {
                    final preset = kPresetAvatars[index];
                    final isSelected = profile.avatarPath == preset.key;
                    return InkWell(
                      onTap: () async {
                        Navigator.of(sheetCtx).pop();
                        await _updateProfile(
                          profile.copyWith(avatarPath: preset.key),
                        );
                      },
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        decoration: BoxDecoration(
                          color: preset.bgColor,
                          borderRadius: BorderRadius.circular(18),
                          border: isSelected
                              ? Border.all(
                                  color: isDark
                                      ? Colors.white
                                      : const Color(0xFF141720),
                                  width: 2.5,
                                )
                              : null,
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(preset.icon, color: preset.fgColor, size: 26),
                            const SizedBox(height: 3),
                            Text(
                              preset.label,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w700,
                                color: preset.fgColor,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
                if (profile.avatarPath != null &&
                    profile.avatarPath!.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  TextButton.icon(
                    onPressed: () async {
                      Navigator.of(sheetCtx).pop();
                      await _updateProfile(
                        profile.copyWith(clearAvatar: true),
                      );
                    },
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      color: Color(0xFFDC2626),
                    ),
                    label: const Text(
                      'Remove Photo / ছবি মুছুন',
                      style: TextStyle(
                        color: Color(0xFFDC2626),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickReminderTime(
    BuildContext pickerContext,
    UserProfile profile,
  ) async {
    final picked = await showTimePicker(
      context: pickerContext,
      initialTime: profile.reminderTime,
    );

    if (picked != null) {
      final updated = profile.copyWith(reminderTime: picked);
      await _updateProfile(updated);

      final notif = NotificationService();
      await notif.initialize();
      await notif.requestPermission();

      if (mounted) {
        final timeStr = picked.format(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            behavior: SnackBarBehavior.floating,
            backgroundColor: const Color(0xFF141720),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            content: Text(
              'Reminder set for $timeStr / দৈনিক রিমাইন্ডার সেট হয়েছে',
              style: const TextStyle(color: Colors.white),
            ),
          ),
        );
      }
    }
  }

  void _showSignOutDialog(bool isDark) {
    showDialog(
      context: context,
      builder: (dialogCtx) => Dialog(
        backgroundColor: isDark ? const Color(0xFF181D2C) : Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFA8A3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.logout_rounded,
                        color: Color(0xFFDC2626),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Sign Out',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF141720),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Are you sure you want to sign out? Your local progress will remain safely saved on this device.\n\nআপনি কি নিশ্চিত লগআউট করতে চান?',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.45,
                  color: isDark ? Colors.white70 : const Color(0xFF334155),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(dialogCtx).pop(),
                    child: Text(
                      'Cancel',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: isDark
                            ? Colors.white70
                            : const Color(0xFF475569),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDC2626),
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(22),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 11,
                      ),
                    ),
                    onPressed: () async {
                      Navigator.of(dialogCtx).pop();
                      await ref.read(authStateProvider.notifier).logout();
                    },
                    child: const Text(
                      'Sign Out',
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final profileAsync = ref.watch(userProfileProvider);
    final authState = ref.watch(authStateProvider);
    final creditBalanceAsync = ref.watch(creditBalanceProvider);
    final masteredCountAsync = ref.watch(totalMasteredCountProvider);
    final streakInfoAsync = ref.watch(streakInfoProvider);

    final user = authState.user;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final coins = creditBalanceAsync.valueOrNull ?? 0;
    final mastered = masteredCountAsync.valueOrNull ?? 0;
    final streakDays = streakInfoAsync.valueOrNull?.currentStreak ?? 0;

    return Scaffold(
      backgroundColor:
          isDark ? const Color(0xFF0E121D) : const Color(0xFFF6F7FB),
      body: SafeArea(
        child: profileAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, _) => Center(child: Text('Error loading settings: $err')),
          data: (profile) {
            if (!_isEditingName && _nameController.text.isEmpty) {
              _nameController.text = profile.displayName;
            }

            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
              children: [
                // 1. Clean Top Header Bar
                _buildTopBar(context, isDark),
                const SizedBox(height: 18),

                // 2. Hero Profile Card (Pastel Lavender Gradient)
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFC8BAFC),
                        Color(0xFFA78BFA),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFA78BFA).withValues(alpha: 0.28),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Tooltip(
                            message: 'Change Profile Picture',
                            child: InkWell(
                              onTap: () => _showAvatarPickerSheet(profile),
                              borderRadius: BorderRadius.circular(36),
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: Colors.white,
                                        width: 2.5,
                                      ),
                                    ),
                                    child: UserAvatar(
                                      displayName: profile.displayName,
                                      avatarPath: profile.avatarPath,
                                      radius: 30,
                                      fallbackBgColor: const Color(0xFF141720),
                                      fallbackTextColor: Colors.white,
                                    ),
                                  ),
                                  Positioned(
                                    right: -2,
                                    bottom: -2,
                                    child: Container(
                                      width: 24,
                                      height: 24,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF141720),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                      ),
                                      child: const Icon(
                                        Icons.camera_alt_rounded,
                                        size: 12,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  profile.displayName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.w800,
                                    color: Color(0xFF141720),
                                  ),
                                ),
                                if (user?.email != null) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    user!.email,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF141720)
                                          .withValues(alpha: 0.72),
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 6),
                                Wrap(
                                  spacing: 6,
                                  runSpacing: 4,
                                  crossAxisAlignment: WrapCrossAlignment.center,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF141720),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        user?.role.name.toUpperCase() ??
                                            'LEARNER',
                                        style: const TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w800,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Colors.white
                                            .withValues(alpha: 0.55),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        profile.isNameLocked
                                            ? '🔒 Name locked'
                                            : 'Editable name',
                                        style: const TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF141720),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          if (!profile.isNameLocked)
                            Container(
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                              ),
                              child: IconButton(
                                icon: Icon(
                                  _isEditingName
                                      ? Icons.check_rounded
                                      : Icons.edit_rounded,
                                  color: const Color(0xFF141720),
                                  size: 20,
                                ),
                                onPressed: () async {
                                  if (_isEditingName) {
                                    final newName = _nameController.text.trim();
                                    if (newName.isNotEmpty) {
                                      await _updateProfile(
                                        profile.copyWith(displayName: newName),
                                      );
                                      if (user != null) {
                                        await ref
                                            .read(authStateProvider.notifier)
                                            .updateDisplayName(newName);
                                      }
                                    }
                                  }
                                  setState(() {
                                    _isEditingName = !_isEditingName;
                                  });
                                },
                              ),
                            ),
                        ],
                      ),
                      if (_isEditingName && !profile.isNameLocked) ...[
                        const SizedBox(height: 14),
                        TextField(
                          controller: _nameController,
                          style: const TextStyle(
                            color: Color(0xFF141720),
                            fontWeight: FontWeight.w600,
                          ),
                          decoration: InputDecoration(
                            labelText: 'Learner Name / শিক্ষার্থীর নাম',
                            labelStyle: const TextStyle(
                              color: Color(0xFF334155),
                            ),
                            hintText: 'e.g. Tanvir Ahmed',
                            filled: true,
                            fillColor: Colors.white.withValues(alpha: 0.92),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 16),
                      // Mini summary stats row inside Profile Card
                      Row(
                        children: [
                          Expanded(
                            child: InkWell(
                              onTap: () => context.push('/credits'),
                              borderRadius: BorderRadius.circular(16),
                              child: _profileMiniStat(
                                icon: Icons.monetization_on_rounded,
                                iconColor: const Color(0xFFD97706),
                                value: '$coins Coins',
                                label: 'Wallet',
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _profileMiniStat(
                              icon: Icons.stars_rounded,
                              iconColor: const Color(0xFF7C3AED),
                              value: '$mastered',
                              label: 'Mastered',
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: _profileMiniStat(
                              icon: Icons.local_fire_department_rounded,
                              iconColor: const Color(0xFFEA580C),
                              value: '$streakDays/7',
                              label: 'Streak',
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // 3. Preferences Section
                _buildSectionHeader('Preferences / সেটিংস', isDark),
                _buildRoundedSurface(
                  isDark: isDark,
                  child: Column(
                    children: [
                      SwitchListTile(
                        secondary: _iconPill(
                          icon: Icons.volume_up_rounded,
                          bgColor: const Color(0xFFE0F2FE),
                          iconColor: const Color(0xFF0284C7),
                        ),
                        title: const Text(
                          'Sound Effects / শব্দ',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: const Text(
                          'Pronunciation and answer feedback audio',
                        ),
                        value: profile.soundEnabled,
                        onChanged: (val) {
                          _updateProfile(profile.copyWith(soundEnabled: val));
                        },
                      ),
                      const Divider(height: 1, indent: 68),
                      SwitchListTile(
                        secondary: _iconPill(
                          icon: Icons.vibration_rounded,
                          bgColor: const Color(0xFFFEF3C7),
                          iconColor: const Color(0xFFD97706),
                        ),
                        title: const Text(
                          'Haptics / ভাইব্রেশন',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: const Text(
                          'Vibration on tap, submit, and error',
                        ),
                        value: profile.hapticsEnabled,
                        onChanged: (val) {
                          if (val) HapticFeedback.selectionClick();
                          _updateProfile(profile.copyWith(hapticsEnabled: val));
                        },
                      ),
                      const Divider(height: 1, indent: 68),
                      SwitchListTile(
                        secondary: _iconPill(
                          icon: Icons.dark_mode_rounded,
                          bgColor: const Color(0xFFF3E8FF),
                          iconColor: const Color(0xFF7C3AED),
                        ),
                        title: const Text(
                          'Dark Mode / ডার্ক মোড',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        subtitle: const Text('Easier on the eyes in low light'),
                        value: profile.isDarkMode,
                        onChanged: (val) {
                          _updateProfile(profile.copyWith(isDarkMode: val));
                        },
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 22),

                // 4. Daily Habits & Reminder
                _buildSectionHeader('Daily Habits / দৈনিক অভ্যাস', isDark),
                _buildRoundedSurface(
                  isDark: isDark,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 6,
                    ),
                    leading: _iconPill(
                      icon: Icons.notifications_active_rounded,
                      bgColor: const Color(0xFFFFE4C4),
                      iconColor: const Color(0xFFEA580C),
                    ),
                    title: const Text(
                      'Daily Practice Reminder / রিমাইন্ডার',
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(
                      'Time: ${profile.reminderTime.format(context)}',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _pickReminderTime(context, profile),
                  ),
                ),

                const SizedBox(height: 22),

                // 5. Language Section
                _buildSectionHeader('Language / ভাষা', isDark),
                _buildRoundedSurface(
                  isDark: isDark,
                  child: RadioGroup<String>(
                    groupValue: profile.locale,
                    onChanged: (val) {
                      if (val != null) {
                        _updateProfile(profile.copyWith(locale: val));
                      }
                    },
                    child: const Column(
                      children: [
                        RadioListTile<String>(
                          title: Text(
                            'বাংলা (Bengali - Default)',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text('বাংলা নির্দেশিকা ও অর্থ'),
                          value: 'bn',
                        ),
                        Divider(height: 1),
                        RadioListTile<String>(
                          title: Text(
                            'English (ইংরেজি)',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text('English labels and instructions'),
                          value: 'en',
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // 6. Account & Sign Out Section
                _buildSectionHeader('Account / অ্যাকাউন্ট', isDark),
                _buildRoundedSurface(
                  isDark: isDark,
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            _iconPill(
                              icon: Icons.verified_user_rounded,
                              bgColor: const Color(0xFFDCD3FF),
                              iconColor: const Color(0xFF4F46E5),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Logged in as / লগইন করা আছে:',
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isDark
                                          ? Colors.white60
                                          : const Color(0xFF64748B),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    user?.email ?? 'Local Session',
                                    style: TextStyle(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w800,
                                      color: isDark
                                          ? Colors.white
                                          : const Color(0xFF141720),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        SizedBox(
                          height: 48,
                          child: OutlinedButton.icon(
                            icon: const Icon(
                              Icons.logout_rounded,
                              color: Color(0xFFDC2626),
                              size: 20,
                            ),
                            label: const Text(
                              'Sign Out / লগআউট করুন',
                              style: TextStyle(
                                color: Color(0xFFDC2626),
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFE4E6)
                                  .withValues(alpha: isDark ? 0.12 : 0.7),
                              side: const BorderSide(
                                color: Color(0xFFEF4444),
                                width: 1.2,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(24),
                              ),
                            ),
                            onPressed: () => _showSignOutDialog(isDark),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 22),

                // 7. Data & Safety Card (Soft Mint Pastel)
                _buildSectionHeader('Data & Safety / তথ্য ও সুরক্ষা', isDark),
                Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFF162320)
                        : const Color(0xFFECFDF5),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: isDark
                          ? const Color(0xFF10B981).withValues(alpha: 0.3)
                          : const Color(0xFFA7F3D0),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: isDark
                                  ? const Color(0xFF065F46)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.shield_rounded,
                              color: Color(0xFF10B981),
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            '100% Offline & Local-First',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                              color: isDark
                                  ? const Color(0xFFA7F3D0)
                                  : const Color(0xFF065F46),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Your spelling progress, credits, and earned certificates are stored securely on this phone using Drift SQLite. Android Auto-Backup is enabled to safeguard your progress across phone backups.',
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.4,
                          color: isDark
                              ? Colors.white70
                              : const Color(0xFF047857),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Divider(
                        color: isDark
                            ? Colors.white.withValues(alpha: 0.1)
                            : const Color(0xFFA7F3D0),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'SpellBD Version 1.0.0 (Local Edition)',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? Colors.white54
                              : const Color(0xFF059669),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context, bool isDark) {
    final textPrimary = isDark ? Colors.white : const Color(0xFF141720);
    final textMuted = isDark ? Colors.white60 : const Color(0xFF64748B);

    return Row(
      children: [
        InkWell(
          onTap: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go('/');
            }
          },
          borderRadius: BorderRadius.circular(22),
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF181D2C) : Colors.white,
              shape: BoxShape.circle,
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : const Color(0xFFE5E7EB),
              ),
            ),
            child: Icon(
              Icons.arrow_back_rounded,
              color: textPrimary,
              size: 20,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Profile & Settings',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.3,
                  color: textPrimary,
                ),
              ),
              Text(
                'প্রোফাইল ও সেটিংস • SpellBD',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: textMuted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _profileMiniStat({
    required IconData icon,
    required Color iconColor,
    required String value,
    required String label,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: iconColor),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF141720),
                  ),
                ),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF141720).withValues(alpha: 0.65),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconPill({
    required IconData icon,
    required Color bgColor,
    required Color iconColor,
  }) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(icon, color: iconColor, size: 21),
    );
  }

  Widget _buildRoundedSurface({required bool isDark, required Widget child}) {
    final bgColor = isDark ? const Color(0xFF181D2C) : Colors.white;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.08)
              : const Color(0xFFE5E7EB),
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Material(
        color: bgColor,
        borderRadius: BorderRadius.circular(23),
        clipBehavior: Clip.antiAlias,
        child: child,
      ),
    );
  }

  Widget _buildSectionHeader(String title, bool isDark) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w800,
          color: isDark ? const Color(0xFFA78BFA) : const Color(0xFF6D28D9),
          letterSpacing: 0.4,
        ),
      ),
    );
  }
}
