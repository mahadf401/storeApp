import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/errors/auth_exception.dart';

// We use "implements" to force this class to follow the Domain rules
class AuthRepositoryImpl implements AuthRepository {
  
  @override
  Future<UserEntity> login(String email, String password) async {
    // 1. Simulate a slow internet connection (2 seconds)
    await Future.delayed(const Duration(seconds: 2));

    //wrong password check
    if (password == 'wrongpass'){
      throw AuthException('The Password You Entered is Incorrect.');
    }

    //network failure
    if(email == 'offline@test.com'){
      throw AuthException('No internet Connection, PLease check your connection');
    }

    return const UserEntity(
      id : '999', 
     email: 'test@example.com',
      name: 'Mahad',
      );
  }

  @override
  Future<UserEntity> register(String name, String email, String password) async {
    // Simulate internet delay
    await Future.delayed(const Duration(seconds: 2));

    if(email.contains('alreadyTaken')){
      throw AuthException('This email address is already taken.');
    }

    // Return the user data they typed in
    return UserEntity(
      id: '1000',
      name: name,
      email: email,
    );
  }
}