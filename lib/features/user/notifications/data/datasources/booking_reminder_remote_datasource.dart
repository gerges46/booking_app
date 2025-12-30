import 'package:booking_app/core/constants/api_constants.dart';
import 'package:booking_app/core/network/dio_client.dart';
import 'package:booking_app/features/user/notifications/data/models/upcoming_booking_model.dart';

abstract class BookingReminderRemoteDataSource {
  Future<List<UpcomingBookingModel>> getUpcomingReminders();
}

class BookingReminderRemoteDataSourceImpl implements BookingReminderRemoteDataSource {
  final DioClient _dioClient;

  BookingReminderRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<UpcomingBookingModel>> getUpcomingReminders() async {
    try {
      final response = await _dioClient.get(ApiConstants.upcomingReminders);

      if (response.statusCode == 200) {
        final data = response.data;
        
        if (data is List) {
          return data
              .map((json) => UpcomingBookingModel.fromJson(json))
              .toList();
        }
        
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          final remindersData = data['data'] as List<dynamic>?;
          if (remindersData != null) {
            return remindersData
                .map((json) => UpcomingBookingModel.fromJson(json))
                .toList();
          }
        }
        
        return [];
      } else {
        throw Exception('فشل تحميل التذكيرات: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ getUpcomingReminders Error: $e');
      rethrow;
    }
  }
}

