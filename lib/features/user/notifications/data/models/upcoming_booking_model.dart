import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
import 'package:booking_app/features/user/notifications/domain/entities/upcoming_booking_entity.dart';

class UpcomingBookingModel extends UpcomingBookingEntity {
  const UpcomingBookingModel({
    required super.id,
    required super.serviceName,
    required super.bookingDate,
    required super.status,
    required super.daysUntil,
  });

  factory UpcomingBookingModel.fromJson(Map<String, dynamic> json) {
    return UpcomingBookingModel(
      id: json['id'] ?? 0,
      serviceName: json['serviceName'] ?? '',
      bookingDate: DateTime.parse(json['bookingDate']),
      status: _parseStatus(json['status']),
      daysUntil: json['daysUntil'] ?? 0,
    );
  }

  static BookingStatus _parseStatus(dynamic status) {
    if (status is int) {
      switch (status) {
        case 0:
          return BookingStatus.pending;
        case 1:
          return BookingStatus.approved;
        case 2:
          return BookingStatus.rejected;
        default:
          return BookingStatus.pending;
      }
    } else if (status is String) {
      switch (status.toLowerCase()) {
        case 'pending':
          return BookingStatus.pending;
        case 'approved':
          return BookingStatus.approved;
        case 'rejected':
          return BookingStatus.rejected;
        default:
          return BookingStatus.pending;
      }
    }
    return BookingStatus.pending;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceName': serviceName,
      'bookingDate': bookingDate.toIso8601String(),
      'status': _statusToString(status),
      'daysUntil': daysUntil,
    };
  }

  static String _statusToString(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return 'Pending';
      case BookingStatus.approved:
        return 'Approved';
      case BookingStatus.rejected:
        return 'Rejected';
    }
  }
}

