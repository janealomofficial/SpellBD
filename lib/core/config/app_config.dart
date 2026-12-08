class AppConfig {
  static const int freeAttemptsPerWord = 3;
  static const int retryCost = 1;
  static const int hardWordReward = 2;
  static const int streakLength = 7;
  static const int streakReward = 10;
  static const int activeDayMinWords = 10;
  static const int maxBalance = 100;
  static const int startingCredits = 3;
  static const double levelPassPercent = 70.0;
  static const List<int> certificateMilestones = [500, 1000];
  static const bool countPaidRetryTowardCertificate = true;
}
