import 'package:flutter/material.dart';
import 'avatar_image_provider.dart';

class PresetAvatarOption {
  final String key;
  final IconData icon;
  final Color bgColor;
  final Color fgColor;
  final String label;

  const PresetAvatarOption({
    required this.key,
    required this.icon,
    required this.bgColor,
    required this.fgColor,
    required this.label,
  });
}

const List<PresetAvatarOption> kPresetAvatars = [
  PresetAvatarOption(
    key: 'preset:book',
    icon: Icons.menu_book_rounded,
    bgColor: Color(0xFFDCD3FF),
    fgColor: Color(0xFF4F46E5),
    label: 'Scholar',
  ),
  PresetAvatarOption(
    key: 'preset:rocket',
    icon: Icons.rocket_launch_rounded,
    bgColor: Color(0xFFCDE0FE),
    fgColor: Color(0xFF0284C7),
    label: 'Explorer',
  ),
  PresetAvatarOption(
    key: 'preset:crown',
    icon: Icons.workspace_premium_rounded,
    bgColor: Color(0xFFFFE082),
    fgColor: Color(0xFFB45309),
    label: 'Champion',
  ),
  PresetAvatarOption(
    key: 'preset:star',
    icon: Icons.auto_awesome_rounded,
    bgColor: Color(0xFFFBC2E1),
    fgColor: Color(0xFFBE185D),
    label: 'Star',
  ),
  PresetAvatarOption(
    key: 'preset:school',
    icon: Icons.school_rounded,
    bgColor: Color(0xFFC2F5D7),
    fgColor: Color(0xFF047857),
    label: 'Student',
  ),
  PresetAvatarOption(
    key: 'preset:bolt',
    icon: Icons.bolt_rounded,
    bgColor: Color(0xFFFFD6A5),
    fgColor: Color(0xFFC2410C),
    label: 'Spark',
  ),
  PresetAvatarOption(
    key: 'preset:owl',
    icon: Icons.psychology_rounded,
    bgColor: Color(0xFFE0F989),
    fgColor: Color(0xFF3F6212),
    label: 'Thinker',
  ),
  PresetAvatarOption(
    key: 'preset:smile',
    icon: Icons.sentiment_very_satisfied_rounded,
    bgColor: Color(0xFFFFA8A3),
    fgColor: Color(0xFF991B1B),
    label: 'Bright',
  ),
];

class UserAvatar extends StatelessWidget {
  final String displayName;
  final String? avatarPath;
  final double radius;
  final Color fallbackBgColor;
  final Color fallbackTextColor;

  const UserAvatar({
    super.key,
    required this.displayName,
    this.avatarPath,
    this.radius = 20,
    this.fallbackBgColor = const Color(0xFFDCD3FF),
    this.fallbackTextColor = const Color(0xFF141720),
  });

  @override
  Widget build(BuildContext context) {
    final path = avatarPath?.trim();

    if (path != null && path.isNotEmpty) {
      if (path.startsWith('preset:')) {
        final preset = kPresetAvatars.where((p) => p.key == path).firstOrNull;
        if (preset != null) {
          return CircleAvatar(
            radius: radius,
            backgroundColor: preset.bgColor,
            child: Icon(
              preset.icon,
              size: radius * 1.05,
              color: preset.fgColor,
            ),
          );
        }
      } else if (path.startsWith('data:image')) {
        try {
          final bytes = UriData.parse(path).contentAsBytes();
          return CircleAvatar(
            radius: radius,
            backgroundColor: fallbackBgColor,
            backgroundImage: MemoryImage(bytes),
          );
        } catch (_) {
          // Fall back to initials avatar if data URI is malformed.
        }
      } else if (path.startsWith('http://') ||
          path.startsWith('https://') ||
          path.startsWith('blob:')) {
        return CircleAvatar(
          radius: radius,
          backgroundColor: fallbackBgColor,
          backgroundImage: NetworkImage(path),
        );
      } else {
        final localImage = loadLocalAvatarImage(path);
        if (localImage != null) {
          return CircleAvatar(
            radius: radius,
            backgroundColor: fallbackBgColor,
            backgroundImage: localImage,
          );
        }
      }
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: fallbackBgColor,
      child: Text(
        displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U',
        style: TextStyle(
          fontSize: radius * 0.85,
          fontWeight: FontWeight.w800,
          color: fallbackTextColor,
        ),
      ),
    );
  }
}
