import 'package:booking_app/features/admin/domain/entities/admin_service_entites.dart';
import 'package:dartz/dartz.dart';

abstract class AdminServiceRepository {
  Future<Either<String, List<ServiceEntity>>> getAllServices();
  Future<Either<String, ServiceEntity>> getServiceById(int id);
  Future<Either<String, ServiceEntity>> createService(ServiceEntity service);
  Future<Either<String, ServiceEntity>> updateService(
    int id,
    ServiceEntity service,
  );
  Future<Either<String, void>> deleteService(int id);
}

