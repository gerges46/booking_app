import 'package:dartz/dartz.dart';

import '../../../../../core/error/failure.dart';
import '../repositories/notification_repository.dart';

class DeleteAllNotificationsUseCase {
  final NotificationRepository _repository;

  DeleteAllNotificationsUseCase(this._repository);

  Future<Either<Failure, void>> call() {
    return _repository.deleteAllNotifications();
  }
}


