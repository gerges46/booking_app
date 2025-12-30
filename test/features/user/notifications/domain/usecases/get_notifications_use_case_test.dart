import 'package:booking_app/features/user/notifications/domain/entities/notification_entity.dart';
import 'package:booking_app/features/user/notifications/domain/repositories/notification_repository.dart';
import 'package:booking_app/features/user/notifications/domain/usecases/get_notifications_use_case.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';

class _FakeNotificationRepositorySuccess implements NotificationRepository {
  @override
  Future<Either<String, List<NotificationEntity>>> getNotifications() async {
    return Right([
      NotificationEntity(
        id: 1,
        title: 'Test',
        message: 'Message',
        isRead: false,
        createdAt: DateTime(2024, 1, 1),
      ),
    ]);
  }

  @override
  Future<Either<String, NotificationEntity>> markAsRead(int id) {
    throw UnimplementedError();
  }

  @override
  Future<Either<String, void>> markAllAsRead() {
    throw UnimplementedError();
  }

  @override
  Future<Either<String, void>> deleteNotification(int id) {
    throw UnimplementedError();
  }

  @override
  Future<Either<String, void>> deleteAllNotifications() {
    throw UnimplementedError();
  }

  @override
  Future<Either<String, int>> getUnreadCount() {
    throw UnimplementedError();
  }
}

class _FakeNotificationRepositoryFailure implements NotificationRepository {
  @override
  Future<Either<String, List<NotificationEntity>>> getNotifications() async {
    return const Left('error');
  }

  @override
  Future<Either<String, NotificationEntity>> markAsRead(int id) {
    throw UnimplementedError();
  }

  @override
  Future<Either<String, void>> markAllAsRead() {
    throw UnimplementedError();
  }

  @override
  Future<Either<String, void>> deleteNotification(int id) {
    throw UnimplementedError();
  }

  @override
  Future<Either<String, void>> deleteAllNotifications() {
    throw UnimplementedError();
  }

  @override
  Future<Either<String, int>> getUnreadCount() {
    throw UnimplementedError();
  }
}

void main() {
  group('GetNotificationsUseCase', () {
    test('returns notifications on success', () async {
      final useCase =
          GetNotificationsUseCase(_FakeNotificationRepositorySuccess());

      final result = await useCase();

      expect(result.isRight(), true);
      result.fold(
        (_) => fail('Expected Right'),
        (notifications) {
          expect(notifications, isNotEmpty);
          expect(notifications.first.id, 1);
        },
      );
    });

    test('returns failure message on error', () async {
      final useCase =
          GetNotificationsUseCase(_FakeNotificationRepositoryFailure());

      final result = await useCase();

      expect(result.isLeft(), true);
      result.fold(
        (failure) => expect(failure, 'error'),
        (_) => fail('Expected Left'),
      );
    });
  });
}


