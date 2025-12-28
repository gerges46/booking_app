// import 'package:equatable/equatable.dart';

// enum AdminBookingStatus { pending, approved, rejected }

// extension AdminBookingStatusExtension on AdminBookingStatus {
//   String get name {
//     switch (this) {
//       case AdminBookingStatus.pending:
//         return 'Pending';
//       case AdminBookingStatus.approved:
//         return 'Approved';
//       case AdminBookingStatus.rejected:
//         return 'Rejected';
//     }
//   }
// }

// class AdminBookingEntity extends Equatable {
//   final int id;
//   final String userName;
//   final String userPhone;
//   final String serviceName;
//   final DateTime bookingDate;
//   final AdminBookingStatus status;

//   const AdminBookingEntity({
//     required this.id,
//     required this.userName,
//     required this.userPhone,
//     required this.serviceName,
//     required this.bookingDate,
//     required this.status,
//   });

//   @override
//   List<Object?> get props => [id, userName, userPhone, serviceName, bookingDate, status];
// }
import 'package:equatable/equatable.dart';

enum AdminBookingStatus { pending, approved, rejected }

extension AdminBookingStatusExtension on AdminBookingStatus {
  String get name {
    switch (this) {
      case AdminBookingStatus.pending:
        return 'Pending';
      case AdminBookingStatus.approved:
        return 'Approved';
      case AdminBookingStatus.rejected:
        return 'Rejected';
    }
  }
}

class AdminBookingEntity extends Equatable {
  final int id;
  final String userName;
  final String userPhone;
  final String serviceName;
  final DateTime bookingDate;
  final AdminBookingStatus status;

  const AdminBookingEntity({
    required this.id,
    required this.userName,
    required this.userPhone,
    required this.serviceName,
    required this.bookingDate,
    required this.status,
  });

  @override
  List<Object?> get props => [id, userName, userPhone, serviceName, bookingDate, status];
}