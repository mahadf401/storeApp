import '../entities/profile_entity.dart';

abstract class ProfileRepository {
  // Fetch the user's detailed profile
  Future<ProfileEntity> getUserProfile(String userId);

  // Update the user's bio and phone number
  Future<ProfileEntity> updateProfile({
    required String userId,
    required String newPhoneNumber,
    required String newBio,
  });
}