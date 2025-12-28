// admin_booking_repository.dart

import 'package:booking_app/features/admin/domain/entities/admin_booking_entity.dart';
import 'package:dartz/dartz.dart';

abstract class AdminBookingRepository {
  Future<Either<String, List<AdminBookingEntity>>> getAllBookings();
  Future<Either<String, List<AdminBookingEntity>>> getFilteredBookings({
    DateTime? fromDate,
    DateTime? toDate,
    String? userName,
    String? status,
    String? search,
  });
  Future<Either<String, AdminBookingEntity>> updateBookingStatus(
    int id,
    String status,
  );
}
