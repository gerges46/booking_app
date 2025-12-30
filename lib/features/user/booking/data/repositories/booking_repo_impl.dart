// import 'package:booking_app/features/booking/domain/entities/booking_entities.dart';
// import 'package:booking_app/features/booking/domain/repositories/booking_repo.dart' show BookingRepository;
// import 'package:dartz/dartz.dart';
// import '../../../../core/network/api_error_handler.dart';

// import '../datasources/booking_remote_datasource.dart';

// class BookingRepositoryImpl implements BookingRepository {
//   final BookingRemoteDataSource _remoteDataSource;

//   BookingRepositoryImpl(this._remoteDataSource);

//   @override
//   Future<Either<String, BookingEntity>> createBooking({
//     required int serviceId,
//     required DateTime bookingDate,
//   }) async {
//     try {
//       final booking = await _remoteDataSource.createBooking(
//         serviceId: serviceId,
//         bookingDate: bookingDate,
//       );
//       return Right(booking);
//     } catch (e) {
//       return Left(ApiErrorHandler.getMessage(e));
//     }
//   }

//   @override
//   Future<Either<String, List<BookingEntity>>> getUserBookings() async {
//     try {
//       final bookings = await _remoteDataSource.getUserBookings();
//       return Right(bookings);
//     } catch (e) {
//       return Left(ApiErrorHandler.getMessage(e));
//     }
//   }

//   @override
//   Future<Either<String, BookingEntity>> updateBooking({
//     required int id,
//     required int serviceId,
//     required DateTime bookingDate,
//   }) async {
//     try {
//       final booking = await _remoteDataSource.updateBooking(
//         id: id,
//         serviceId: serviceId,
//         bookingDate: bookingDate,
//       );
//       return Right(booking);
//     } catch (e) {
//       return Left(ApiErrorHandler.getMessage(e));
//     }
//   }
// }

import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
import 'package:booking_app/features/user/booking/domain/repositories/booking_repo.dart';
import 'package:dartz/dartz.dart';
import '../../../../../core/network/api_error_handler.dart';

import '../datasources/booking_remote_datasource.dart';
import '../models/booking_model.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingRemoteDataSource _remoteDataSource;

  BookingRepositoryImpl(this._remoteDataSource);

  @override
  Future<Either<String, BookingEntity>> createBooking({
    required int serviceId,
    required DateTime bookingDate,
  }) async {
    try {
      final booking = await _remoteDataSource.createBooking(
        serviceId: serviceId,
        bookingDate: bookingDate,
      );
      return Right(booking);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, List<BookingEntity>>> getUserBookings() async {
    try {
      final bookings = await _remoteDataSource.getUserBookings();
      return Right(bookings);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, PaginatedBookingsResult>> getUserBookingsPaginated({
    required int pageNumber,
    required int pageSize,
  }) async {
    try {
      final paginatedResponse = await _remoteDataSource.getUserBookingsPaginated(
        pageNumber: pageNumber,
        pageSize: pageSize,
      );
      
      // BookingModel extends BookingEntity, so we can use it directly
      final bookings = paginatedResponse.data.cast<BookingEntity>().toList();
      
      return Right(PaginatedBookingsResult(
        bookings: bookings,
        pageNumber: paginatedResponse.pageNumber,
        totalPages: paginatedResponse.totalPages,
        totalCount: paginatedResponse.totalCount,
      ));
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, BookingEntity>> updateBooking({
    required int id,
    required int serviceId,
    required DateTime bookingDate,
  }) async {
    try {
      final booking = await _remoteDataSource.updateBooking(
        id: id,
        serviceId: serviceId,
        bookingDate: bookingDate,
      );
      return Right(booking);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }
  
  @override
  Future<Either<String, String>> deleteBooking(int id) async {
    try {
      final message = await _remoteDataSource.deleteBooking(id);
      return Right(message);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }
}