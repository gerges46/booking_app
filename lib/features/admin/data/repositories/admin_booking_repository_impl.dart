import 'package:booking_app/core/network/api_error_handler.dart';
import 'package:booking_app/features/admin/data/dataresourse/admin_booking_datasource.dart';
import 'package:booking_app/features/admin/domain/entities/admin_booking_entity.dart';
import 'package:booking_app/features/admin/domain/repositories/admin_booking_repository.dart';
import 'package:dartz/dartz.dart';

class AdminBookingRepositoryImpl implements AdminBookingRepository {
  final AdminBookingDataSource _dataSource;

  AdminBookingRepositoryImpl(this._dataSource);

  @override
  Future<Either<String, List<AdminBookingEntity>>> getAllBookings() async {
    try {
      final bookings = await _dataSource.getAllBookings();
      return Right(bookings);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, List<AdminBookingEntity>>> getFilteredBookings({
    DateTime? fromDate,
    DateTime? toDate,
    String? userName,
    String? status,
    String? search,
  }) async {
    try {
      final bookings = await _dataSource.getFilteredBookings(
        fromDate: fromDate,
        toDate: toDate,
        userName: userName,
        status: status,
        search: search,
      );
      return Right(bookings);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, AdminBookingEntity>> updateBookingStatus(
    int id,
    String status,
  ) async {
    try {
      final booking = await _dataSource.updateBookingStatus(id, status);
      return Right(booking);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }
}

