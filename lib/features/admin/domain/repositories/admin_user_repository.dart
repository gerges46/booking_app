import 'package:booking_app/features/admin/domain/entities/admin_user_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AdminUserRepository {
  Future<Either<String, List<AdminUserEntity>>> getAllUsers();
  Future<Either<String, AdminUserEntity>> getUserById(int id);
  Future<Either<String, AdminUserEntity>> createUser(AdminUserEntity user);
  Future<Either<String, AdminUserEntity>> updateUser(
    int id,
    AdminUserEntity user,
  );
  Future<Either<String, void>> deleteUser(int id);
}

