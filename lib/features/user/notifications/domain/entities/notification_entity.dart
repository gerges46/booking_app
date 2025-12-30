import 'package:equatable/equatable.dart';

class NotificationEntity extends Equatable {
  final int id;
  final String title;
  final String message;
  final bool isRead;
  final DateTime createdAt;
  final String? type; // e.g., 'booking_approved', 'booking_rejected', etc.

  const NotificationEntity({
    required this.id,
    required this.title,
    required this.message,
    required this.isRead,
    required this.createdAt,
    this.type,
  });

  @override
  List<Object?> get props => [id, title, message, isRead, createdAt, type];
}

