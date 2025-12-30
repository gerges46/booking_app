import 'package:dartz/dartz.dart';

import '../../../../../core/error/failure.dart';
import '../entities/notification_entity.dart';
import '../repositories/notification_repository.dart';

class MarkNotificationReadUseCase {
  final NotificationRepository _repository;

  MarkNotificationReadUseCase(this._repository);

  Future<Either<Failure, NotificationEntity>> call(int id) {
    return _repository.markAsRead(id);
  }
}


