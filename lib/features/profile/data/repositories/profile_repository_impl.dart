import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  @override
  Future<ProfileEntity> getUserProfile(String userId) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 1));

    // Return fake database data
    return ProfileEntity(
      id: userId,
      fullName: 'Mahad Farooq',
      email: 'test@example.com',
      phoneNumber: '+92 317-9598040',
      bio: 'Flutter Developer & Clean Architecture Enthusiast.',
      joinDate: 'Joined July 2026',
    );
  }

  @override
  Future<ProfileEntity> updateProfile({
    required String userId,
    required String newPhoneNumber,
    required String newBio,
  }) async {
    // Simulate network delay for saving
    await Future.delayed(const Duration(seconds: 1));

    // Return the updated mock data as if the database accepted it
    return ProfileEntity(
      id: userId,
      fullName: 'Mahad Farooq',
      email: 'test@example.com',
      phoneNumber: newPhoneNumber,
      bio: newBio,
      joinDate: 'Joined July 2026',
    );
  }
}