import 'package:flutter/material.dart';
import '../../domain/entities/profile_entity.dart';
import '../../domain/repositories/profile_repository.dart';

class ProfileController extends ChangeNotifier {
  final ProfileRepository profileRepository;

  ProfileController({required this.profileRepository});

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  ProfileEntity? _profile;
  ProfileEntity? get profile => _profile;

  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  void clearError() {
    _errorMessage = null;
  }

  // Fetch the profile on screen load
  Future<void> loadProfile(String userId) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _profile = await profileRepository.getUserProfile(userId);
    } catch (e) {
      _errorMessage = 'Failed to load profile data.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Update the profile 
  Future<void> updateBio(String userId, String newPhone, String newBio) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _profile = await profileRepository.updateProfile(
        userId: userId,
        newPhoneNumber: newPhone,
        newBio: newBio,
      );
    } catch (e) {
      _errorMessage = 'Failed to update profile. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}