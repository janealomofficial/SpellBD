abstract class ConfigRepository {
  int get freeAttemptsPerWord;
  int get retryCost;
  int get hardWordReward;
  int get streakLength;
  int get streakReward;
  int get activeDayMinWords;
  int get maxBalance;
  int get startingCredits;
  double get levelPassPercent;
  List<int> get certificateMilestones;
  bool get countPaidRetryTowardCertificate;
}
