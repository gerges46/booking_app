import 'package:booking_app/features/auth/domain/entities/user_entities.dart';
import 'package:dartz/dartz.dart';


abstract class AuthRepository {
  Future<Either<String, UserEntity>> login({
    required String email,
    required String password,
  });

  Future<Either<String, UserEntity>> register({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
  });

  Future<void> saveUserData(UserEntity user);
  
  Future<UserEntity?> getCachedUser();
  
  Future<void> logout();
}