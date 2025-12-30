

// import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';

// class BookingModel extends BookingEntity {
//   const BookingModel({
//     required super.id,
//     required super.serviceName,
//     required super.bookingDate,
//     required super.status,
//   });

//   factory BookingModel.fromJson(Map<String, dynamic> json) {
//     return BookingModel(
//       id: json['id'] ?? 0,
//       serviceName: json['serviceName'] ?? '',
//       bookingDate: DateTime.parse(json['bookingDate']),
//       status: _parseStatus(json['status']),
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'id': id,
//       'serviceName': serviceName,
//       'bookingDate': bookingDate.toIso8601String(),
//       'status': _statusToString(status),
//     };
//   }

//   static BookingStatus _parseStatus(dynamic status) {
//     if (status is int) {
//       switch (status) {
//         case 0:
//           return BookingStatus.pending;
//         case 1:
//           return BookingStatus.approved;
//         case 2:
//           return BookingStatus.rejected;
//         default:
//           return BookingStatus.pending;
//       }
//     } else if (status is String) {
//       switch (status.toLowerCase()) {
//         case 'pending':
//           return BookingStatus.pending;
//         case 'approved':
//           return BookingStatus.approved;
//         case 'rejected':
//           return BookingStatus.rejected;
//         default:
//           return BookingStatus.pending;
//       }
//     }
//     return BookingStatus.pending;
//   }

//   static String _statusToString(BookingStatus status) {
//     switch (status) {
//       case BookingStatus.pending:
//         return 'Pending';
//       case BookingStatus.approved:
//         return 'Approved';
//       case BookingStatus.rejected:
//         return 'Rejected';
//     }
//   }
// }
import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';

class BookingModel extends BookingEntity {
  const BookingModel({
    required super.id,
    required super.serviceName,
    super.servicePrice, // ⭐ أضفه هنا
    required super.bookingDate,
    required super.status,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    try {
      return BookingModel(
        id: json['id'] ?? 0,
        serviceName: json['serviceName'] ?? '',
        servicePrice: json['servicePrice']?.toDouble(), // ⭐ اقرأه من الـ JSON
        bookingDate: DateTime.parse(json['bookingDate']),
        status: _parseStatus(json['status']),
      );
    } catch (e) {
      print('❌ Error parsing BookingModel: $e');
      print('❌ JSON data: $json');
      rethrow;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'serviceName': serviceName,
      'servicePrice': servicePrice, // ⭐ أضفه في الـ JSON
      'bookingDate': bookingDate.toIso8601String(),
      'status': _statusToString(status),
    };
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