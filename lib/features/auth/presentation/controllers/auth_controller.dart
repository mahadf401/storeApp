import 'package:flutter/material.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/errors/auth_exception.dart';

// ChangeNotifier allows this controller to talk back to the UI screens
class AuthController extends ChangeNotifier {
  final AuthRepository authRepository;

  // Dependency Injection: We pass the repository into the controller
  AuthController({required this.authRepository});

  // 1. The States (The variables the UI cares about)
  bool _isLoading = false;
  bool get isLoading => _isLoading;

  UserEntity? _currentUser;
  UserEntity? get currentUser => _currentUser;

  //error message
  String? _errorMessage;
  String? get errorMessage => _errorMessage;

  //helper to clear message
  void clearError(){
    _errorMessage = null;
  }

  // Helper to clear session on logout
  void clearUserSession() {
    _currentUser = null;
    notifyListeners();
  }

  // 2. The Login Action
  Future<void> login(String email, String password) async {
    _isLoading = true;
    _errorMessage = null; //clear previous errors
    notifyListeners(); // This is the MVVM equivalent of setState()! It tells the UI to rebuild.

    try {
      _currentUser = await authRepository.login(email, password);
    } on AuthException catch (e) {
      //catch the custom domain error and save the message
      _errorMessage = e.message;
      
    } catch (e){
      //catch other unecpected error
      _errorMessage = 'An Unexpected error occured, Please try again.';
    }
    finally {
      _isLoading = false;
      notifyListeners(); // Stop loading and update the screen
    }
  }

  // 3. The Register Action
  Future<void> register(String name, String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _currentUser = await authRepository.register(name, email, password);
    } on AuthException catch (e) {
      _errorMessage = e.message;
      
    } catch (e){
      _errorMessage = "An Unexpected error occured, Please try again";
    }
     finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}