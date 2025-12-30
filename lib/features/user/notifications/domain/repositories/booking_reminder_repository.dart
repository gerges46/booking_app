import 'package:booking_app/features/user/notifications/domain/entities/upcoming_booking_entity.dart';
import 'package:dartz/dartz.dart';

abstract class BookingReminderRepository {
  Future<Either<String, List<UpcomingBookingEntity>>> getUpcomingReminders();
}

