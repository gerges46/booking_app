import 'package:booking_app/core/constants/api_constants.dart';
import 'package:booking_app/core/network/dio_client.dart';
import 'package:booking_app/features/user/notifications/data/models/notification_model.dart';

abstract class NotificationRemoteDataSource {
  Future<List<NotificationModel>> getNotifications();
  Future<NotificationModel> markAsRead(int id);
  Future<void> markAllAsRead();
  Future<void> deleteNotification(int id);
  Future<void> deleteAllNotifications();
  Future<int> getUnreadCount();
}

class NotificationRemoteDataSourceImpl implements NotificationRemoteDataSource {
  final DioClient _dioClient;

  NotificationRemoteDataSourceImpl(this._dioClient);

  @override
  Future<List<NotificationModel>> getNotifications() async {
    try {
      final response = await _dioClient.get(ApiConstants.userNotifications);

      if (response.statusCode == 200) {
        final data = response.data;
        
        if (data is List) {
          return data
              .map((json) => NotificationModel.fromJson(json))
              .toList();
        }
        
        if (data is Map<String, dynamic> && data.containsKey('data')) {
          final notificationsData = data['data'] as List<dynamic>?;
          if (notificationsData != null) {
            return notificationsData
                .map((json) => NotificationModel.fromJson(json))
                .toList();
          }
        }
        
        return [];
      } else {
        throw Exception('فشل تحميل الإشعارات: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ getNotifications Error: $e');
      rethrow;
    }
  }

  @override
  Future<NotificationModel> markAsRead(int id) async {
    try {
      final response = await _dioClient.put(
        ApiConstants.markNotificationRead(id),
      );

      if (response.statusCode == 200) {
        return NotificationModel.fromJson(response.data);
      } else {
        throw Exception('فشل تحديث حالة الإشعار: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ markAsRead Error: $e');
      rethrow;
    }
  }

  @override
  Future<void> markAllAsRead() async {
    try {
      final response = await _dioClient.put(
        ApiConstants.markAllNotificationsRead,
      );

      if (response.statusCode != 200) {
        throw Exception('فشل تحديث جميع الإشعارات: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ markAllAsRead Error: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteNotification(int id) async {
    try {
      final response = await _dioClient.delete(
        ApiConstants.deleteNotification(id),
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('فشل حذف الإشعار: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ deleteNotification Error: $e');
      rethrow;
    }
  }

  @override
  Future<void> deleteAllNotifications() async {
    try {
      final response = await _dioClient.delete(
        ApiConstants.deleteAllNotifications,
      );

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw Exception('فشل حذف جميع الإشعارات: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ deleteAllNotifications Error: $e');
      rethrow;
    }
  }

  @override
  Future<int> getUnreadCount() async {
    try {
      final notifications = await getNotifications();
      return notifications.where((n) => !n.isRead).length;
    } catch (e) {
      print('❌ getUnreadCount Error: $e');
      rethrow;
    }
  }
}

