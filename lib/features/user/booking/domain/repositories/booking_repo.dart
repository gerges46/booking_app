// import 'package:booking_app/features/booking/domain/entities/booking_entities.dart';
// import 'package:dartz/dartz.dart';


// abstract class BookingRepository {
//   Future<Either<String, BookingEntity>> createBooking({
//     required int serviceId,
//     required DateTime bookingDate,
//   });

//   Future<Either<String, List<BookingEntity>>> getUserBookings();

//   Future<Either<String, BookingEntity>> updateBooking({
//     required int id,
//     required int serviceId,
//     required DateTime bookingDate,
//   });
// }
import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
import 'package:dartz/dartz.dart';


abstract class BookingRepository {
  Future<Either<String, BookingEntity>> createBooking({
    required int serviceId,
    required DateTime bookingDate,
  });

  Future<Either<String, List<BookingEntity>>> getUserBookings();

  Future<Either<String, BookingEntity>> updateBooking({
    required int id,
    required int serviceId,
    required DateTime bookingDate,
  });
  
  Future<Either<String, String>> deleteBooking(int id);
}