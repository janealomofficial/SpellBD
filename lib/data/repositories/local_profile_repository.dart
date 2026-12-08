import '../../domain/models/user_profile.dart';
import '../../domain/repositories/profile_repository.dart';
import '../database/app_database.dart';

class LocalProfileRepository implements ProfileRepository {
  final AppDatabase db;

  LocalProfileRepository({required this.db});

  @override
  Future<UserProfile> getProfile() async {
    return db.getUserProfile();
  }

  @override
  Future<void> updateProfile(UserProfile profile) async {
    await db.updateUserProfile(profile);
  }

  @override
  Future<void> lockName() async {
    await db.lockUserName();
  }
}
