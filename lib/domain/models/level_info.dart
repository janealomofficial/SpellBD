import '../../core/config/app_config.dart';

class LevelInfo {
  final int level;
  final String title;
  final int totalWords;
  final int masteredWords;
  final bool isUnlocked;
  final double requiredPassPercent;

  const LevelInfo({
    required this.level,
    this.title = '',
    required this.totalWords,
    required this.masteredWords,
    required this.isUnlocked,
    this.requiredPassPercent = AppConfig.levelPassPercent,
  });

  double get progressPercentage =>
      totalWords == 0 ? 0.0 : (masteredWords / totalWords).clamp(0.0, 1.0);

  bool get isCompleted =>
      progressPercentage >= (requiredPassPercent / 100.0);
}
