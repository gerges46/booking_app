import 'package:booking_app/core/network/api_error_handler.dart';
import 'package:booking_app/features/user/notifications/data/datasources/notification_remote_datasource.dart';
import 'package:booking_app/features/user/notifications/domain/entities/notification_entity.dart';
import 'package:booking_app/features/user/notifications/domain/repositories/notification_repository.dart';
import 'package:dartz/dartz.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final NotificationRemoteDataSource _dataSource;

  NotificationRepositoryImpl(this._dataSource);

  @override
  Future<Either<String, List<NotificationEntity>>> getNotifications() async {
    try {
      final notifications = await _dataSource.getNotifications();
      return Right(notifications);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, NotificationEntity>> markAsRead(int id) async {
    try {
      final notification = await _dataSource.markAsRead(id);
      return Right(notification);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, void>> markAllAsRead() async {
    try {
      await _dataSource.markAllAsRead();
      return const Right(null);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, void>> deleteNotification(int id) async {
    try {
      await _dataSource.deleteNotification(id);
      return const Right(null);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, void>> deleteAllNotifications() async {
    try {
      await _dataSource.deleteAllNotifications();
      return const Right(null);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, int>> getUnreadCount() async {
    try {
      final count = await _dataSource.getUnreadCount();
      return Right(count);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }
}

