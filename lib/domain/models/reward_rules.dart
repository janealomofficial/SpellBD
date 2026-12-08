import '../../core/config/app_config.dart';

class RewardRules {
  final int freeAttemptsPerWord;
  final int retryCost;
  final int hardWordReward;
  final int streakLength;
  final int streakReward;
  final int activeDayMinWords;
  final int maxBalance;
  final int startingCredits;
  final double levelPassPercent;

  const RewardRules({
    this.freeAttemptsPerWord = AppConfig.freeAttemptsPerWord,
    this.retryCost = AppConfig.retryCost,
    this.hardWordReward = AppConfig.hardWordReward,
    this.streakLength = AppConfig.streakLength,
    this.streakReward = AppConfig.streakReward,
    this.activeDayMinWords = AppConfig.activeDayMinWords,
    this.maxBalance = AppConfig.maxBalance,
    this.startingCredits = AppConfig.startingCredits,
    this.levelPassPercent = AppConfig.levelPassPercent,
  });

  factory RewardRules.fromMap(Map<String, String> map) {
    return RewardRules(
      freeAttemptsPerWord: int.tryParse(map['freeAttemptsPerWord'] ?? '') ?? AppConfig.freeAttemptsPerWord,
      retryCost: int.tryParse(map['retryCost'] ?? '') ?? AppConfig.retryCost,
      hardWordReward: int.tryParse(map['hardWordReward'] ?? '') ?? AppConfig.hardWordReward,
      streakLength: int.tryParse(map['streakLength'] ?? '') ?? AppConfig.streakLength,
      streakReward: int.tryParse(map['streakReward'] ?? '') ?? AppConfig.streakReward,
      activeDayMinWords: int.tryParse(map['activeDayMinWords'] ?? '') ?? AppConfig.activeDayMinWords,
      maxBalance: int.tryParse(map['maxBalance'] ?? '') ?? AppConfig.maxBalance,
      startingCredits: int.tryParse(map['startingCredits'] ?? '') ?? AppConfig.startingCredits,
      levelPassPercent: double.tryParse(map['levelPassPercent'] ?? '') ?? AppConfig.levelPassPercent,
    );
  }

  Map<String, String> toMap() {
    return {
      'freeAttemptsPerWord': freeAttemptsPerWord.toString(),
      'retryCost': retryCost.toString(),
      'hardWordReward': hardWordReward.toString(),
      'streakLength': streakLength.toString(),
      'streakReward': streakReward.toString(),
      'activeDayMinWords': activeDayMinWords.toString(),
      'maxBalance': maxBalance.toString(),
      'startingCredits': startingCredits.toString(),
      'levelPassPercent': levelPassPercent.toString(),
    };
  }

  RewardRules copyWith({
    int? freeAttemptsPerWord,
    int? retryCost,
    int? hardWordReward,
    int? streakLength,
    int? streakReward,
    int? activeDayMinWords,
    int? maxBalance,
    int? startingCredits,
    double? levelPassPercent,
  }) {
    return RewardRules(
      freeAttemptsPerWord: freeAttemptsPerWord ?? this.freeAttemptsPerWord,
      retryCost: retryCost ?? this.retryCost,
      hardWordReward: hardWordReward ?? this.hardWordReward,
      streakLength: streakLength ?? this.streakLength,
      streakReward: streakReward ?? this.streakReward,
      activeDayMinWords: activeDayMinWords ?? this.activeDayMinWords,
      maxBalance: maxBalance ?? this.maxBalance,
      startingCredits: startingCredits ?? this.startingCredits,
      levelPassPercent: levelPassPercent ?? this.levelPassPercent,
    );
  }
}
