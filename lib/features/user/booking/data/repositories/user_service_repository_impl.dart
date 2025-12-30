import 'package:dartz/dartz.dart';
import '../../../../../core/network/api_error_handler.dart';
import '../../domain/entities/user_service_entity.dart';
import '../../domain/repositories/user_service_repository.dart';
import '../datasources/user_service_datasource.dart';
import '../models/user_service_model.dart';

class UserServiceRepositoryImpl implements UserServiceRepository {
  final UserServiceDataSource _remoteDataSource;

  UserServiceRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<String, List<UserServiceEntity>>> getUserServices() async {
    try {
      final services = await _remoteDataSource.getUserServices();
      return Right(services.map((model) => _modelToEntity(model)).toList());
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  UserServiceEntity _modelToEntity(UserServiceModel model) {
    return UserServiceEntity(
      id: model.id,
      name: model.name,
    );
  }
}

