import 'package:dartz/dartz.dart';

import '../../../../../core/error/failure.dart';
import '../entities/upcoming_booking_entity.dart';
import '../repositories/booking_reminder_repository.dart';

class GetUpcomingRemindersUseCase {
  final BookingReminderRepository _repository;

  GetUpcomingRemindersUseCase(this._repository);

  Future<Either<Failure, List<UpcomingBookingEntity>>> call() {
    return _repository.getUpcomingReminders();
  }
}


