import 'package:booking_app/core/network/api_error_handler.dart';
import 'package:booking_app/features/user/notifications/data/datasources/booking_reminder_remote_datasource.dart';
import 'package:booking_app/features/user/notifications/domain/entities/upcoming_booking_entity.dart';
import 'package:booking_app/features/user/notifications/domain/repositories/booking_reminder_repository.dart';
import 'package:dartz/dartz.dart';

class BookingReminderRepositoryImpl implements BookingReminderRepository {
  final BookingReminderRemoteDataSource _dataSource;

  BookingReminderRepositoryImpl(this._dataSource);

  @override
  Future<Either<String, List<UpcomingBookingEntity>>> getUpcomingReminders() async {
    try {
      final reminders = await _dataSource.getUpcomingReminders();
      return Right(reminders);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }
}

