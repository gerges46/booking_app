import 'package:equatable/equatable.dart';

class AdminUserEntity extends Equatable {
  final int id;
  final String fullName;
  final String email;
  final String phoneNumber;
  final String role;
  final DateTime createdAt;

  const AdminUserEntity({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phoneNumber,
    required this.role,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, fullName, email, phoneNumber, role, createdAt];
}

