import 'package:dartz/dartz.dart';
import '../entities/user_service_entity.dart';

abstract class UserServiceRepository {
  Future<Either<String, List<UserServiceEntity>>> getUserServices();
}

