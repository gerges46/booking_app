import 'package:booking_app/core/constants/api_constants.dart';
import 'package:booking_app/core/network/dio_client.dart';
import 'package:booking_app/features/admin/data/model/admin_user_model.dart';

abstract class AdminUserDataSource {
  Future<List<AdminUserModel>> getAllUsers();
  Future<AdminUserModel> getUserById(int id);
  Future<AdminUserModel> createUser(AdminUserModel user);
  Future<AdminUserModel> updateUser(int id, AdminUserModel user);
  Future<void> deleteUser(int id);
}

class AdminUserDataSourceImpl implements AdminUserDataSource {
  final DioClient _dioClient;

  AdminUserDataSourceImpl(this._dioClient);

  @override
  Future<List<AdminUserModel>> getAllUsers() async {
    final response = await _dioClient.get(ApiConstants.adminUsers);
    return (response.data as List)
        .map((json) => AdminUserModel.fromJson(json))
        .toList();
  }

  @override
  Future<AdminUserModel> getUserById(int id) async {
    final response = await _dioClient.get(ApiConstants.adminUserById(id));
    return AdminUserModel.fromJson(response.data);
  }

  @override
  Future<AdminUserModel> createUser(AdminUserModel user) async {
    final response = await _dioClient.post(
      ApiConstants.adminUsers,
      data: user.toJson(),
    );
    return AdminUserModel.fromJson(response.data);
  }

  @override
  Future<AdminUserModel> updateUser(int id, AdminUserModel user) async {
    final response = await _dioClient.put(
      ApiConstants.adminUserById(id),
      data: user.toJson(),
    );
    return AdminUserModel.fromJson(response.data);
  }

  @override
  Future<void> deleteUser(int id) async {
    await _dioClient.delete(ApiConstants.adminUserById(id));
  }
}

