import 'package:booking_app/features/user/notifications/domain/entities/notification_entity.dart';
import 'package:dartz/dartz.dart';

abstract class NotificationRepository {
  Future<Either<String, List<NotificationEntity>>> getNotifications();
  
  Future<Either<String, NotificationEntity>> markAsRead(int id);
  
  Future<Either<String, void>> markAllAsRead();
  
  Future<Either<String, void>> deleteNotification(int id);
  
  Future<Either<String, void>> deleteAllNotifications();
  
  Future<Either<String, int>> getUnreadCount();
}

