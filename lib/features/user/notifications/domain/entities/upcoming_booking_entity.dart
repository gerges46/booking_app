import 'package:equatable/equatable.dart';
import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';

class UpcomingBookingEntity extends Equatable {
  final int id;
  final String serviceName;
  final DateTime bookingDate;
  final BookingStatus status;
  final int daysUntil; // Days until booking

  const UpcomingBookingEntity({
    required this.id,
    required this.serviceName,
    required this.bookingDate,
    required this.status,
    required this.daysUntil,
  });

  @override
  List<Object?> get props => [id, serviceName, bookingDate, status, daysUntil];
}

