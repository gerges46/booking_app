// import 'package:equatable/equatable.dart';

// enum BookingStatus { pending, approved, rejected }

// class BookingEntity extends Equatable {
//   final int id;
//   final String serviceName;
//   final DateTime bookingDate;
//   final BookingStatus status;

//   const BookingEntity({
//     required this.id,
//     required this.serviceName,
//     required this.bookingDate,
//     required this.status,
//   });

//   @override
//   List<Object?> get props => [id, serviceName, bookingDate, status];
// }
import 'package:equatable/equatable.dart';

enum BookingStatus { pending, approved, rejected }

class BookingEntity extends Equatable {
  final int id;
  final String serviceName;
  final double? servicePrice; // ⭐ أضف الـ servicePrice
  final DateTime bookingDate;
  final BookingStatus status;

  const BookingEntity({
    required this.id,
    required this.serviceName,
    this.servicePrice, // ⭐ خليه optional
    required this.bookingDate,
    required this.status,
  });

  @override
  List<Object?> get props => [id, serviceName, servicePrice, bookingDate, status];
}