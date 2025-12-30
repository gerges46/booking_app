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

import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/network/dio_client.dart';
import '../models/booking_model.dart';
import '../models/paginated_response.dart';

abstract class BookingRemoteDataSource {
  Future<BookingModel> createBooking({
    required int serviceId,
    required DateTime bookingDate,
  });
  Future<List<BookingModel>> getUserBookings();
  Future<PaginatedResponse<BookingModel>> getUserBookingsPaginated({
    required int pageNumber,
    required int pageSize,
  });
  Future<BookingModel> updateBooking({
    required int id,
    required int serviceId,
    required DateTime bookingDate,
  });
  
  Future<String> deleteBooking(int id);
}

class BookingRemoteDataSourceImpl implements BookingRemoteDataSource {
  final DioClient _dioClient;
  final SharedPreferences _prefs;

  static const String _bookingsCacheKey = 'user_bookings_cache_v1';

  BookingRemoteDataSourceImpl(this._dioClient, this._prefs);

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

  // @override
  // Future<List<BookingModel>> getUserBookings() async {
  //   final response = await _dioClient.get(ApiConstants.userBookings);

  //   return (response.data as List)
  //       .map((json) => BookingModel.fromJson(json))
  //       .toList();
  // }

  @override
  Future<List<BookingModel>> getUserBookings() async {
    try {
      final response = await _dioClient.get(ApiConstants.userBookings);

      print('📥 Response status: ${response.statusCode}');
      print('📥 Response data type: ${response.data.runtimeType}');

      if (response.statusCode == 200) {
        final data = response.data;
        
        // تأكد إن الـ data موجودة
        if (data == null) {
          print('⚠️ Response data is null');
          return [];
        }

        // لو الـ response عبارة عن object فيه pagination
        if (data is Map<String, dynamic>) {
          final bookingsData = data['data'] as List<dynamic>?;
          
          if (bookingsData == null || bookingsData.isEmpty) {
            print('✅ No bookings found');
            return [];
          }

          print('📚 Parsing ${bookingsData.length} bookings...');
          
          final bookings = <BookingModel>[];
          for (var i = 0; i < bookingsData.length; i++) {
            try {
              final booking = BookingModel.fromJson(bookingsData[i]);
              bookings.add(booking);
              print('✅ Booking $i parsed: ID=${booking.id}');
            } catch (e) {
              print('❌ Error parsing booking $i: $e');
              print('❌ Booking data: ${bookingsData[i]}');
              // استمر في parsing باقي الـ bookings
            }
          }
          
          print('✅ Total bookings parsed successfully: ${bookings.length}');
          return bookings;
        }
        
        // لو الـ response عبارة عن list مباشرة
        if (data is List) {
          return data.map((json) => BookingModel.fromJson(json)).toList();
        }

        print('❌ Unexpected response format: ${data.runtimeType}');
        throw Exception('تنسيق البيانات غير صحيح');
      } else {
        throw Exception('فشل تحميل الحجوزات: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ getUserBookings Error: $e');
      throw Exception('حدث خطأ أثناء تحميل الحجوزات: ${e.toString()}');
    }
  }

  @override
  Future<PaginatedResponse<BookingModel>> getUserBookingsPaginated({
    required int pageNumber,
    required int pageSize,
  }) async {
    try {
      final response = await _dioClient.get(
        ApiConstants.userBookings,
        queryParameters: {
          'pageNumber': pageNumber,
          'pageSize': pageSize,
        },
      );

      if (response.statusCode == 200) {
        final data = response.data as Map<String, dynamic>;

        // Cache last successful result for offline mode
        _cachePaginatedBookings(data);

        return PaginatedResponse.fromJson(
          data,
          (json) => BookingModel.fromJson(json),
        );
      } else {
        throw Exception('فشل تحميل الحجوزات: ${response.statusCode}');
      }
    } catch (e) {
      // Try to fallback to cached data when offline or on network error
      final cached = _getCachedPaginatedBookings();
      if (cached != null) {
        return cached;
      }
      rethrow;
    }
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

  void _cachePaginatedBookings(Map<String, dynamic> json) {
    try {
      final encoded = jsonEncode(json);
      _prefs.setString(_bookingsCacheKey, encoded);
    } catch (e) {
      // Cache failure should never break the main flow
      // ignore: avoid_print
      print('⚠️ Failed to cache bookings: $e');
    }
  }

  PaginatedResponse<BookingModel>? _getCachedPaginatedBookings() {
    try {
      final raw = _prefs.getString(_bookingsCacheKey);
      if (raw == null) return null;
      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      return PaginatedResponse.fromJson(
        decoded,
        (json) => BookingModel.fromJson(json),
      );
    } catch (e) {
      // ignore: avoid_print
      print('⚠️ Failed to read cached bookings: $e');
      return null;
    }
  }
}