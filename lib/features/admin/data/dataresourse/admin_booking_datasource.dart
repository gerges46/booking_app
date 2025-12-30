// import 'package:booking_app/core/constants/api_constants.dart';
// import 'package:booking_app/core/network/dio_client.dart';
// import 'package:booking_app/features/admin/data/model/admin_booking_model.dart';

// abstract class AdminBookingDataSource {
//   Future<List<AdminBookingModel>> getAllBookings();
//   Future<List<AdminBookingModel>> getFilteredBookings({
//     DateTime? fromDate,
//     DateTime? toDate,
//     String? userName,
//     String? status,
//     String? search,
//   });
//   Future<AdminBookingModel> updateBookingStatus(int id, String status);
// }

// class AdminBookingDataSourceImpl implements AdminBookingDataSource {
//   final DioClient _dioClient;

//   AdminBookingDataSourceImpl(this._dioClient);

//   @override
//   Future<List<AdminBookingModel>> getAllBookings() async {
//     final response = await _dioClient.get(ApiConstants.adminBookings);
//     return (response.data as List)
//         .map((json) => AdminBookingModel.fromJson(json))
//         .toList();
//   }

//   @override
//   Future<List<AdminBookingModel>> getFilteredBookings({
//     DateTime? fromDate,
//     DateTime? toDate,
//     String? userName,
//     String? status,
//     String? search,
//   }) async {
//     final queryParams = <String, dynamic>{
//       'Search': search ?? '',
//       'Status': status ?? '',
//       'UserName': userName ?? '',
//     };

//     if (fromDate != null) {
//       queryParams['FromDate'] = fromDate.toIso8601String();
//     }
//     if (toDate != null) {
//       queryParams['ToDate'] = toDate.toIso8601String();
//     }
//     final response = await _dioClient.get(
//       ApiConstants.adminDashboardBookings,
//       queryParameters: queryParams,
//     );

//     return (response.data as List)
//         .map((json) => AdminBookingModel.fromJson(json))
//         .toList();
//   }

//   @override
//   Future<AdminBookingModel> updateBookingStatus(int id, String status) async {
//     final response = await _dioClient.put(
//       ApiConstants.adminBookingById(id),
//       data: {'status': status},
//     );
//     return AdminBookingModel.fromJson(response.data);
//   }
// }
import 'package:booking_app/core/constants/api_constants.dart';
import 'package:booking_app/core/network/dio_client.dart';
import 'package:booking_app/features/admin/data/model/admin_booking_model.dart';

abstract class AdminBookingDataSource {
  Future<List<AdminBookingModel>> getAllBookings();
  Future<List<AdminBookingModel>> getFilteredBookings({
    DateTime? fromDate,
    DateTime? toDate,
    String? userName,
    String? status,
    String? search,
  });
  Future<AdminBookingModel> updateBookingStatus(int id, String status);
}

class AdminBookingDataSourceImpl implements AdminBookingDataSource {
  final DioClient _dioClient;

  AdminBookingDataSourceImpl(this._dioClient);

  @override
  Future<List<AdminBookingModel>> getAllBookings() async {
    try {
      final response = await _dioClient.get(ApiConstants.adminBookings);

      print('📥 Admin Bookings Response status: ${response.statusCode}');
      print('📥 Response data type: ${response.data.runtimeType}');

      if (response.statusCode == 200) {
        final data = response.data;
        
        if (data == null) {
          print('⚠️ Response data is null');
          return [];
        }

        // ⭐ الـ response عبارة عن object فيه pagination
        if (data is Map<String, dynamic>) {
          final bookingsData = data['data'] as List<dynamic>?;
          
          if (bookingsData == null || bookingsData.isEmpty) {
            print('✅ No admin bookings found');
            return [];
          }

          print('📚 Parsing ${bookingsData.length} admin bookings...');
          
          final bookings = <AdminBookingModel>[];
          for (var i = 0; i < bookingsData.length; i++) {
            try {
              final booking = AdminBookingModel.fromJson(bookingsData[i]);
              bookings.add(booking);
              print('✅ Admin Booking $i parsed: ID=${booking.id}, User=${booking.userName}');
            } catch (e) {
              print('❌ Error parsing admin booking $i: $e');
              print('❌ Booking data: ${bookingsData[i]}');
              // استمر في parsing باقي الـ bookings
            }
          }
          
          print('✅ Total admin bookings parsed: ${bookings.length}');
          return bookings;
        }
        
        // ⭐ لو الـ response عبارة عن list مباشرة (unlikely)
        if (data is List) {
          print('📚 Parsing ${data.length} admin bookings (direct list)...');
          return data.map((json) => AdminBookingModel.fromJson(json)).toList();
        }

        print('❌ Unexpected response format: ${data.runtimeType}');
        throw Exception('تنسيق البيانات غير صحيح');
      } else {
        throw Exception('فشل تحميل الحجوزات: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ getAllBookings Error: $e');
      // ⭐ مهم: اعمل rethrow علشان الـ Cubit يمسك الـ error
      rethrow;
    }
  }

  @override
  Future<List<AdminBookingModel>> getFilteredBookings({
    DateTime? fromDate,
    DateTime? toDate,
    String? userName,
    String? status,
    String? search,
  }) async {
    try {
      // ⭐ الـ API يتطلب Search و UserName دائماً
      // استخدم empty string لضمان إرسالهم دائماً (حتى لو كانت فارغة)
      final queryParams = <String, String>{};
      
      // ⭐ دائماً أضف Search و UserName (حتى لو كانت فارغة)
      queryParams['Search'] = search?.trim() ?? '';
      queryParams['UserName'] = userName?.trim() ?? '';

      // Status و Dates اختيارية - فقط أضفهم إذا كانت موجودة
      if (status != null && status.trim().isNotEmpty) {
        queryParams['Status'] = status.trim();
      }
      if (fromDate != null) {
        queryParams['FromDate'] = fromDate.toIso8601String();
      }
      if (toDate != null) {
        queryParams['ToDate'] = toDate.toIso8601String();
      }
      
      print('📤 Filter Query Params: $queryParams');
      print('📤 Search value: "${queryParams['Search']}" (length: ${queryParams['Search']?.length})');
      print('📤 UserName value: "${queryParams['UserName']}" (length: ${queryParams['UserName']?.length})');
      
      final response = await _dioClient.get(
        ApiConstants.adminDashboardBookings,
        queryParameters: queryParams,
      );

      print('📥 Filtered Bookings Response: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = response.data;
        
        // ⭐ نفس المنطق - الـ response فيه pagination
        if (data is Map<String, dynamic>) {
          final bookingsData = data['data'] as List<dynamic>?;
          
          if (bookingsData == null || bookingsData.isEmpty) {
            return [];
          }

          return bookingsData
              .map((json) => AdminBookingModel.fromJson(json))
              .toList();
        }
        
        if (data is List) {
          return data.map((json) => AdminBookingModel.fromJson(json)).toList();
        }

        throw Exception('تنسيق البيانات غير صحيح');
      } else {
        throw Exception('فشل تحميل الحجوزات المفلترة: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ getFilteredBookings Error: $e');
      rethrow;
    }
  }

  @override
  Future<AdminBookingModel> updateBookingStatus(int id, String status) async {
    try {
      final response = await _dioClient.put(
        ApiConstants.adminBookingById(id),
        data: {'status': status},
      );

      print('✅ Booking status updated: ID=$id, Status=$status');

      if (response.statusCode == 200) {
        // ⭐ الـ API يرجع فقط {"message": "...", "id": 14, "status": 1}
        // لذلك نحتاج نجيب الحجز الكامل بعد التحديث
        try {
          final bookingResponse = await _dioClient.get(
            ApiConstants.adminBookingById(id),
          );
          
          if (bookingResponse.statusCode == 200) {
            final bookingData = bookingResponse.data;
            // ⭐ Handle different response formats
            if (bookingData is Map<String, dynamic>) {
              // لو الـ response wrapped في data object
              if (bookingData.containsKey('data')) {
                return AdminBookingModel.fromJson(bookingData['data']);
              }
              // لو الـ response مباشر
              return AdminBookingModel.fromJson(bookingData);
            }
            throw Exception('تنسيق بيانات الحجز غير صحيح');
          } else {
            throw Exception('فشل جلب بيانات الحجز المحدث: ${bookingResponse.statusCode}');
          }
        } catch (fetchError) {
          print('⚠️ Failed to fetch updated booking: $fetchError');
          // ⭐ لو فشل جلب الحجز الكامل، الـ cubit سيعمل reload تلقائياً
          // لذلك نرمي exception علشان الـ repository يمسكها ويعمل reload
          throw Exception('تم تحديث الحالة بنجاح، لكن فشل جلب البيانات الكاملة');
        }
      } else {
        throw Exception('فشل تحديث حالة الحجز: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ updateBookingStatus Error: $e');
      rethrow;
    }
  }
}