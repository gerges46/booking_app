import 'dart:convert';
import 'package:booking_app/features/auth/domain/entities/user_entities.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/network/api_error_handler.dart';

import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _remoteDataSource;
  final SharedPreferences _prefs;

  AuthRepositoryImpl(this._remoteDataSource, this._prefs);

  @override
  Future<Either<String, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await _remoteDataSource.login(
        email: email,
        password: password,
      );
      await saveUserData(user);
      return Right(user);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<Either<String, UserEntity>> register({
    required String fullName,
    required String email,
    required String password,
    required String phoneNumber,
  }) async {
    try {
      final user = await _remoteDataSource.register(
        fullName: fullName,
        email: email,
        password: password,
        phoneNumber: phoneNumber,
      );
      await saveUserData(user);
      return Right(user);
    } catch (e) {
      return Left(ApiErrorHandler.getMessage(e));
    }
  }

  @override
  Future<void> saveUserData(UserEntity user) async {
    // Save token
    await _prefs.setString(ApiConstants.tokenKey, user.token);
    debugPrint('✅ Token saved to SharedPreferences: ${user.token.substring(0, 20)}...');
    
    // Save role
    await _prefs.setString(ApiConstants.roleKey, user.role);
    debugPrint('✅ Role saved: ${user.role}');
    
    // Save user data
    await _prefs.setString(
      ApiConstants.userKey,
      jsonEncode((user as UserModel).toJson()),
    );
    debugPrint('✅ User data saved: ${user.email}');
    
    // Verify token was saved
    final savedToken = _prefs.getString(ApiConstants.tokenKey);
    if (savedToken != null && savedToken.isNotEmpty) {
      debugPrint('✅ Token verification: Token exists in SharedPreferences');
    } else {
      debugPrint('❌ Token verification FAILED: Token not found in SharedPreferences');
    }
  }

  @override
  Future<UserEntity?> getCachedUser() async {
    final userData = _prefs.getString(ApiConstants.userKey);
    if (userData != null) {
      return UserModel.fromJson(jsonDecode(userData));
    }
    return null;
  }

  @override
  Future<void> logout() async {
    await _prefs.remove(ApiConstants.tokenKey);
    await _prefs.remove(ApiConstants.roleKey);
    await _prefs.remove(ApiConstants.userKey);
  }
}