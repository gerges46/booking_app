import 'package:booking_app/core/network/api_error_handler.dart';
import 'package:booking_app/features/admin/data/dataresourse/service_datasource.dart';
import 'package:booking_app/features/admin/data/model/service_model.dart';
import 'package:booking_app/features/admin/domain/entities/admin_service_entites.dart';
import 'package:booking_app/features/admin/domain/repositories/admin_service_repository.dart';
import 'package:dartz/dartz.dart';

class ServiceRepositoryImpl implements AdminServiceRepository {
  final ServiceDataSource _dataSource;

  ServiceRepositoryImpl(this._dataSource);

  @override
  Future<Either<String, List<ServiceEntity>>> getAllServices() async {
    try {
      final services = await _dataSource.getAllServices();
      return Right(services);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, ServiceEntity>> getServiceById(int id) async {
    try {
      final service = await _dataSource.getServiceById(id);
      return Right(service);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, ServiceEntity>> createService(
    ServiceEntity service,
  ) async {
    try {
      final createdService = await _dataSource.createService(
        service as ServiceModel,
      );
      return Right(createdService);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, ServiceEntity>> updateService(
    int id,
    ServiceEntity service,
  ) async {
    try {
      final updatedService = await _dataSource.updateService(
        id,
        service as ServiceModel,
      );
      return Right(updatedService);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, void>> deleteService(int id) async {
    try {
      await _dataSource.deleteService(id);
      return const Right(null);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }
}
