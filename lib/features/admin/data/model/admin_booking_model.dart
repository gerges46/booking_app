// admin_booking_model.dart
import 'package:booking_app/features/admin/domain/entities/admin_booking_entity.dart';
import 'package:booking_app/features/admin/domain/entities/admin_service_entites.dart';
import 'package:booking_app/features/admin/domain/entities/admin_user_entity.dart';

class AdminBookingModel extends AdminBookingEntity {
  const AdminBookingModel({
    required super.id,
    required super.userName,
    required super.userPhone,
    required super.serviceName,
    required super.bookingDate,
    required super.status,
  });

  factory AdminBookingModel.fromJson(Map<String, dynamic> json) {
    return AdminBookingModel(
      id: json['id'] ?? 0,
      userName: json['userName'] ?? '',
      userPhone: json['userPhone'] ?? '',
      serviceName: json['serviceName'] ?? '',
      bookingDate: DateTime.parse(json['bookingDate']),
      status: _parseStatus(json['status']),
    );
  }

  static AdminBookingStatus _parseStatus(dynamic status) {
    if (status is String) {
      switch (status.toLowerCase()) {
        case 'pending':
          return AdminBookingStatus.pending;
        case 'approved':
          return AdminBookingStatus.approved;
        case 'rejected':
          return AdminBookingStatus.rejected;
        default:
          return AdminBookingStatus.pending;
      }
    }
    return AdminBookingStatus.pending;
  }
}

// service_model.dart
class ServiceModel extends ServiceEntity {
  const ServiceModel({
    required super.id,
    required super.name,
    required super.description,
    required super.price,
    required super.isActive,
    required super.createdAt,
  });

  factory ServiceModel.fromJson(Map<String, dynamic> json) {
    return ServiceModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      isActive: json['isActive'] ?? true,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'price': price,
      'isActive': isActive,
    };
  }
}

// admin_user_model.dart
class AdminUserModel extends AdminUserEntity {
  const AdminUserModel({
    required super.id,
    required super.fullName,
    required super.email,
    required super.phoneNumber,
    required super.role,
    required super.createdAt,
  });

  factory AdminUserModel.fromJson(Map<String, dynamic> json) {
    return AdminUserModel(
      id: json['id'] ?? 0,
      fullName: json['fullName'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      role: json['role'] ?? 'User',
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'email': email,
      'phoneNumber': phoneNumber,
      'role': role,
    };
  }
}