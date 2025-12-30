import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:booking_app/features/user/notifications/domain/repositories/notification_repository.dart';
import 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final NotificationRepository _repository;

  NotificationCubit(this._repository) : super(NotificationInitial());

  Future<void> loadNotifications() async {
    emit(NotificationLoading());
    
    final result = await _repository.getNotifications();
    result.fold(
      (error) => emit(NotificationError(error)),
      (notifications) {
        if (notifications.isEmpty) {
          emit(NotificationEmpty());
        } else {
          final unreadCount = notifications.where((n) => !n.isRead).length;
          emit(NotificationLoaded(
            notifications: notifications,
            unreadCount: unreadCount,
          ));
        }
      },
    );
  }

  Future<void> markAsRead(int id) async {
    final result = await _repository.markAsRead(id);
    result.fold(
      (error) => emit(NotificationError(error)),
      (notification) {
        emit(NotificationMarkedAsRead(notification));
        // Reload notifications to update the list
        loadNotifications();
      },
    );
  }

  Future<void> markAllAsRead() async {
    final result = await _repository.markAllAsRead();
    result.fold(
      (error) => emit(NotificationError(error)),
      (_) {
        emit(AllNotificationsMarkedAsRead());
        // Reload notifications to update the list
        loadNotifications();
      },
    );
  }

  Future<void> deleteNotification(int id) async {
    final result = await _repository.deleteNotification(id);
    result.fold(
      (error) => emit(NotificationError(error)),
      (_) {
        emit(NotificationDeleted(id));
        // Reload notifications to update the list
        loadNotifications();
      },
    );
  }

  Future<void> deleteAllNotifications() async {
    final result = await _repository.deleteAllNotifications();
    result.fold(
      (error) => emit(NotificationError(error)),
      (_) {
        emit(AllNotificationsDeleted());
        // Reload notifications to update the list
        loadNotifications();
      },
    );
  }

  Future<void> refreshUnreadCount() async {
    final result = await _repository.getUnreadCount();
    result.fold(
      (error) => null, // Silently fail for count updates
      (count) {
        // Update unread count in current state if loaded
        if (state is NotificationLoaded) {
          final currentState = state as NotificationLoaded;
          emit(NotificationLoaded(
            notifications: currentState.notifications,
            unreadCount: count,
          ));
        }
      },
    );
  }
}

