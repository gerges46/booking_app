import 'package:booking_app/core/network/api_error_handler.dart';
import 'package:booking_app/features/admin/data/dataresourse/admin_user_datasource.dart';
import 'package:booking_app/features/admin/domain/entities/admin_user_entity.dart';
import 'package:booking_app/features/admin/domain/repositories/admin_user_repository.dart';
import 'package:dartz/dartz.dart';
import '../model/admin_user_model.dart';

class AdminUserRepositoryImpl implements AdminUserRepository {
  final AdminUserDataSource _dataSource;

  AdminUserRepositoryImpl(this._dataSource);

  @override
  Future<Either<String, List<AdminUserEntity>>> getAllUsers() async {
    try {
      final users = await _dataSource.getAllUsers();
      return Right(users);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, AdminUserEntity>> getUserById(int id) async {
    try {
      final user = await _dataSource.getUserById(id);
      return Right(user);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, AdminUserEntity>> createUser(
    AdminUserEntity user,
  ) async {
    try {
      final createdUser = await _dataSource.createUser(
        user as AdminUserModel,
      );
      return Right(createdUser);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, AdminUserEntity>> updateUser(
    int id,
    AdminUserEntity user,
  ) async {
    try {
      final updatedUser = await _dataSource.updateUser(
        id,
        user as AdminUserModel,
      );
      return Right(updatedUser);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, void>> deleteUser(int id) async {
    try {
      await _dataSource.deleteUser(id);
      return const Right(null);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }
}

