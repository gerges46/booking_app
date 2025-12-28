import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String email;
  final String fullName;
  final String phoneNumber;
  final String token;
  final String role;

  const UserEntity({
    required this.email,
    required this.fullName,
    required this.phoneNumber,
    required this.token,
    required this.role,
  });

  @override
  List<Object?> get props => [email, fullName, phoneNumber, token, role];
}