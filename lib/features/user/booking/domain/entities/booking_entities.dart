import 'package:equatable/equatable.dart';

enum BookingStatus { pending, approved, rejected }

class BookingEntity extends Equatable {
  final int id;
  final String serviceName;
  final DateTime bookingDate;
  final BookingStatus status;

  const BookingEntity({
    required this.id,
    required this.serviceName,
    required this.bookingDate,
    required this.status,
  });

  @override
  List<Object?> get props => [id, serviceName, bookingDate, status];
}