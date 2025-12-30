import 'package:booking_app/features/user/notifications/domain/entities/notification_entity.dart';
import 'package:equatable/equatable.dart';

abstract class NotificationState extends Equatable {
  const NotificationState();

  @override
  List<Object?> get props => [];
}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {}

class NotificationLoaded extends NotificationState {
  final List<NotificationEntity> notifications;
  final int unreadCount;

  const NotificationLoaded({
    required this.notifications,
    required this.unreadCount,
  });

  @override
  List<Object?> get props => [notifications, unreadCount];
}

class NotificationEmpty extends NotificationState {}

class NotificationError extends NotificationState {
  final String message;

  const NotificationError(this.message);

  @override
  List<Object?> get props => [message];
}

class NotificationMarkedAsRead extends NotificationState {
  final NotificationEntity notification;

  const NotificationMarkedAsRead(this.notification);

  @override
  List<Object?> get props => [notification];
}

class AllNotificationsMarkedAsRead extends NotificationState {}

class NotificationDeleted extends NotificationState {
  final int deletedId;

  const NotificationDeleted(this.deletedId);

  @override
  List<Object?> get props => [deletedId];
}

class AllNotificationsDeleted extends NotificationState {}

