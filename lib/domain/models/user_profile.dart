import 'package:flutter/material.dart';

class UserProfile {
  final String displayName;
  final bool isNameLocked;
  final bool hasCompletedOnboarding;
  final TimeOfDay reminderTime;
  final bool soundEnabled;
  final bool hapticsEnabled;
  final bool isDarkMode;
  final String locale;
  final String? avatarPath;

  const UserProfile({
    this.displayName = 'Learner',
    this.isNameLocked = false,
    this.hasCompletedOnboarding = false,
    this.reminderTime = const TimeOfDay(hour: 20, minute: 0),
    this.soundEnabled = true,
    this.hapticsEnabled = true,
    this.isDarkMode = false,
    this.locale = 'bn',
    this.avatarPath,
  });

  UserProfile copyWith({
    String? displayName,
    bool? isNameLocked,
    bool? hasCompletedOnboarding,
    TimeOfDay? reminderTime,
    bool? soundEnabled,
    bool? hapticsEnabled,
    bool? isDarkMode,
    String? locale,
    String? avatarPath,
    bool clearAvatar = false,
  }) {
    return UserProfile(
      displayName: displayName ?? this.displayName,
      isNameLocked: isNameLocked ?? this.isNameLocked,
      hasCompletedOnboarding:
          hasCompletedOnboarding ?? this.hasCompletedOnboarding,
      reminderTime: reminderTime ?? this.reminderTime,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      locale: locale ?? this.locale,
      avatarPath: clearAvatar ? null : (avatarPath ?? this.avatarPath),
    );
  }
}
