import '../models/learner_profile.dart';
import '../models/user.dart';

abstract class AuthRepository {
  /// Returns the currently active logged-in user, or null if signed out.
  Future<User?> getCurrentUser();

  /// Stream of the current user changes.
  Stream<User?> watchCurrentUser();

  /// Registers a new learner account and creates their initial learner profile.
  Future<User> registerLearner({
    required String displayName,
    required String email,
    required String password,
  });

  /// Logs in with email and password.
  Future<User> login({
    required String email,
    required String password,
  });

  /// Logs out the current user and clears active session.
  Future<void> logout();

  /// Updates the display name of the current user.
  Future<void> updateDisplayName(String newName);

  /// Retrieves the learner profile for the specified user.
  Future<LearnerProfile?> getLearnerProfile(String userId);

  /// Updates learner profile settings (preferences, reminders, etc.).
  Future<void> updateLearnerProfile(LearnerProfile profile);

  /// Permanently locks the learner's display name after milestone 1 certificate.
  Future<void> lockLearnerName(String userId);
}
