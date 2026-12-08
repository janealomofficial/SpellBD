import 'package:flutter/material.dart';
import '../../core/config/app_config.dart';

class LearnerProfile {
  final String userId;
  final int currentLevel;
  final int creditBalance;
  final int uniqueCorrect;
  final int streakCount;
  final bool isNameLocked;
  final TimeOfDay reminderTime;
  final bool soundEnabled;
  final bool hapticsEnabled;
  final bool isDarkMode;
  final String locale;
  final String? avatarPath;

  const LearnerProfile({
    required this.userId,
    this.currentLevel = 1,
    this.creditBalance = AppConfig.startingCredits,
    this.uniqueCorrect = 0,
    this.streakCount = 0,
    this.isNameLocked = false,
    this.reminderTime = const TimeOfDay(hour: 20, minute: 0),
    this.soundEnabled = true,
    this.hapticsEnabled = true,
    this.isDarkMode = false,
    this.locale = 'bn',
    this.avatarPath,
  });

  LearnerProfile copyWith({
    String? userId,
    int? currentLevel,
    int? creditBalance,
    int? uniqueCorrect,
    int? streakCount,
    bool? isNameLocked,
    TimeOfDay? reminderTime,
    bool? soundEnabled,
    bool? hapticsEnabled,
    bool? isDarkMode,
    String? locale,
    String? avatarPath,
    bool clearAvatar = false,
  }) {
    return LearnerProfile(
      userId: userId ?? this.userId,
      currentLevel: currentLevel ?? this.currentLevel,
      creditBalance: creditBalance ?? this.creditBalance,
      uniqueCorrect: uniqueCorrect ?? this.uniqueCorrect,
      streakCount: streakCount ?? this.streakCount,
      isNameLocked: isNameLocked ?? this.isNameLocked,
      reminderTime: reminderTime ?? this.reminderTime,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      hapticsEnabled: hapticsEnabled ?? this.hapticsEnabled,
      isDarkMode: isDarkMode ?? this.isDarkMode,
      locale: locale ?? this.locale,
      avatarPath: clearAvatar ? null : (avatarPath ?? this.avatarPath),
    );
  }
}
