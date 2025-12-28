// import '../../../../core/constants/api_constants.dart';
// import '../../../../core/network/dio_client.dart';
// import '../models/booking_model.dart';

// abstract class BookingRemoteDataSource {
//   Future<BookingModel> createBooking({
//     required int serviceId,
//     required DateTime bookingDate,
//   });

//   Future<List<BookingModel>> getUserBookings();

//   Future<BookingModel> updateBooking({
//     required int id,
//     required int serviceId,
//     required DateTime bookingDate,
//   });
// }

// class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
//   final DioClient _dioClient;

//   BookingRemoteDataSourceImpl(this._dioClient);

//   @override
//   Future<BookingModel> createBooking({
//     required int serviceId,
//     required DateTime bookingDate,
//   }) async {
//     final response = await _dioClient.post(
//       ApiConstants.userBookings,
//       data: {
//         'serviceId': serviceId,
//         'bookingDate': bookingDate.toIso8601String(),
//       },
//     );

//     return BookingModel.fromJson(response.data);
//   }

//   @override
//   Future<List<BookingModel>> getUserBookings() async {
//     final response = await _dioClient.get(ApiConstants.userBookings);

//     return (response.data as List)
//         .map((json) => BookingModel.fromJson(json))
//         .toList();
//   }

//   @override
//   Future<BookingModel> updateBooking({
//     required int id,
//     required int serviceId,
//     required DateTime bookingDate,
//   }) async {
//     final response = await _dioClient.put(
//       ApiConstants.userBookingById(id),
//       data: {
//         'serviceId': serviceId,
//         'bookingDate': bookingDate.toIso8601String(),
//       },
//     );

//     return BookingModel.fromJson(response.data);
//   }
// }

import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/network/dio_client.dart';
import '../models/booking_model.dart';
abstract class BookingRemoteDataSource {
  Future<BookingModel> createBooking({
    required int serviceId,
    required DateTime bookingDate,
  });
  Future<List<BookingModel>> getUserBookings();
  Future<BookingModel> updateBooking({
    required int id,
    required int serviceId,
    required DateTime bookingDate,
  });
  
  Future<String> deleteBooking(int id);
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final DioClient _dioClient;

  BookingRemoteDataSourceImpl(this._dioClient);

  @override
  Future<BookingModel> createBooking({
    required int serviceId,
    required DateTime bookingDate,
  }) async {
    final response = await _dioClient.post(
      ApiConstants.userBookings,
      data: {
        'serviceId': serviceId,
        'bookingDate': bookingDate.toIso8601String(),
      },
    );

    return BookingModel.fromJson(response.data);
  }

  @override
  Future<List<BookingModel>> getUserBookings() async {
    final response = await _dioClient.get(ApiConstants.userBookings);

    return (response.data as List)
        .map((json) => BookingModel.fromJson(json))
        .toList();
  }

  @override
  Future<BookingModel> updateBooking({
    required int id,
    required int serviceId,
    required DateTime bookingDate,
  }) async {
    final response = await _dioClient.put(
      ApiConstants.userBookingById(id),
      data: {
        'serviceId': serviceId,
        'bookingDate': bookingDate.toIso8601String(),
      },
    );

    return BookingModel.fromJson(response.data);
  }
  
  @override
  Future<String> deleteBooking(int id) async {
    final response = await _dioClient.delete(
      ApiConstants.userBookingById(id),
    );
    
    return response.data['message'] ?? 'Booking deleted successfully';
  }
}