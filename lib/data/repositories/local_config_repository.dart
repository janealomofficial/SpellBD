import '../../core/config/app_config.dart';
import '../../domain/repositories/config_repository.dart';

class LocalConfigRepository implements ConfigRepository {
  @override
  int get freeAttemptsPerWord => AppConfig.freeAttemptsPerWord;

  @override
  int get retryCost => AppConfig.retryCost;

  @override
  int get hardWordReward => AppConfig.hardWordReward;

  @override
  int get streakLength => AppConfig.streakLength;

  @override
  int get streakReward => AppConfig.streakReward;

  @override
  int get activeDayMinWords => AppConfig.activeDayMinWords;

  @override
  int get maxBalance => AppConfig.maxBalance;

  @override
  int get startingCredits => AppConfig.startingCredits;

  @override
  double get levelPassPercent => AppConfig.levelPassPercent;

  @override
  List<int> get certificateMilestones => AppConfig.certificateMilestones;

  @override
  bool get countPaidRetryTowardCertificate => AppConfig.countPaidRetryTowardCertificate;
}
