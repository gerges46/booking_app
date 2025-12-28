import 'package:booking_app/features/auth/domain/entities/user_entities.dart';

class UserModel extends UserEntity {
  const UserModel({
    required super.email,
    required super.fullName,
    required super.phoneNumber,
    required super.token,
    required super.role,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Check if user data is nested within a 'user' key
    final userData = json['user'] is Map<String, dynamic> ? json['user'] : json;

    return UserModel(
      email: userData['email'] ?? '',
      fullName: userData['fullName'] ?? '',
      phoneNumber: userData['phoneNumber'] ?? '',
      token: json['token'] ?? userData['token'] ?? '',
      role: userData['role'] ?? 'User',
    );
  }

  // Map<String, dynamic> toJson() {
  //   return {
  //     'email': email,
  //     'fullName': fullName,
  //     'phoneNumber': phoneNumber,
  //     'token': token,
  //     'role': role,
  //   };
  // }
  Map<String, dynamic> toJson() {
  return {
    'token': token,
    'user': {
      'email': email,
      'fullName': fullName,
      'phoneNumber': phoneNumber,
      'role': role,
    }
  };
}

}
