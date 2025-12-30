import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:booking_app/features/user/notifications/domain/usecases/delete_all_notifications_use_case.dart';
import 'package:booking_app/features/user/notifications/domain/usecases/delete_notification_use_case.dart';
import 'package:booking_app/features/user/notifications/domain/usecases/get_notifications_use_case.dart';
import 'package:booking_app/features/user/notifications/domain/usecases/mark_all_notifications_read_use_case.dart';
import 'package:booking_app/features/user/notifications/domain/usecases/mark_notification_read_use_case.dart';

import 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  final GetNotificationsUseCase _getNotificationsUseCase;
  final MarkNotificationReadUseCase _markNotificationReadUseCase;
  final MarkAllNotificationsReadUseCase _markAllNotificationsReadUseCase;
  final DeleteNotificationUseCase _deleteNotificationUseCase;
  final DeleteAllNotificationsUseCase _deleteAllNotificationsUseCase;

  NotificationCubit({
    required GetNotificationsUseCase getNotificationsUseCase,
    required MarkNotificationReadUseCase markNotificationReadUseCase,
    required MarkAllNotificationsReadUseCase markAllNotificationsReadUseCase,
    required DeleteNotificationUseCase deleteNotificationUseCase,
    required DeleteAllNotificationsUseCase deleteAllNotificationsUseCase,
  })  : _getNotificationsUseCase = getNotificationsUseCase,
        _markNotificationReadUseCase = markNotificationReadUseCase,
        _markAllNotificationsReadUseCase = markAllNotificationsReadUseCase,
        _deleteNotificationUseCase = deleteNotificationUseCase,
        _deleteAllNotificationsUseCase = deleteAllNotificationsUseCase,
        super(NotificationInitial());

  Future<void> loadNotifications() async {
    emit(NotificationLoading());

    final result = await _getNotificationsUseCase();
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
    final result = await _markNotificationReadUseCase(id);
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
    final result = await _markAllNotificationsReadUseCase();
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
    final result = await _deleteNotificationUseCase(id);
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
    final result = await _deleteAllNotificationsUseCase();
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
    // NOTE: Unread count is still obtained via repository in the data layer.
    // If a dedicated use case is added later, this method can be updated
    // to depend on it instead.
    if (state is! NotificationLoaded) return;

    final currentState = state as NotificationLoaded;
    final unreadCount =
        currentState.notifications.where((n) => !n.isRead).length;

    emit(NotificationLoaded(
      notifications: currentState.notifications,
      unreadCount: unreadCount,
    ));
  }
}

