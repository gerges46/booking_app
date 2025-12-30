import 'dart:convert';

import 'package:booking_app/features/user/booking/data/datasources/booking_remote_datasource.dart';
import 'package:booking_app/features/user/booking/data/models/booking_model.dart';
import 'package:booking_app/features/user/booking/data/models/paginated_response.dart';
import 'package:booking_app/core/network/dio_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _ThrowingDioClient extends DioClient {
  _ThrowingDioClient(super.prefs);

  @override
  Future<Response<dynamic>> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    throw Exception('network error');
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('BookingRemoteDataSourceImpl offline fallback', () {
    test('returns cached paginated bookings when network fails', () async {
      // Arrange cached value
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();

      const cacheKey = 'user_bookings_cache_v1';
      final cachedJson = <String, dynamic>{
        'pageNumber': 1,
        'pageSize': 10,
        'totalCount': 1,
        'totalPages': 1,
        'data': [
          {
            'id': 1,
            'serviceId': 1,
            'serviceName': 'Test Service',
            'bookingDate': DateTime(2024, 1, 1).toIso8601String(),
            'status': 'confirmed',
          },
        ],
      };

      await prefs.setString(cacheKey, jsonEncode(cachedJson));

      final dioClient = _ThrowingDioClient(prefs);
      final dataSource = BookingRemoteDataSourceImpl(dioClient, prefs);

      // Act
      final PaginatedResponse<BookingModel> result =
          await dataSource.getUserBookingsPaginated(
        pageNumber: 1,
        pageSize: 10,
      );

      // Assert
      expect(result.pageNumber, 1);
      expect(result.totalCount, 1);
      expect(result.data, isNotEmpty);
      expect(result.data.first.id, 1);
    });
  });
}


