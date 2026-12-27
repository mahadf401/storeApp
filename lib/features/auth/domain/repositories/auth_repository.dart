import '../entities/user_entity.dart';

abstract class AuthRepository {
  // Rule 1: Must be able to login and return a UserEntity
  Future<UserEntity> login(String email, String password);

  // Rule 2: Must be able to register and return a UserEntity
  Future<UserEntity> register(String name, String email, String password);
}