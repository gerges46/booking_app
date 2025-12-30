import '../../../../../core/constants/api_constants.dart';
import '../../../../../core/network/dio_client.dart';
import '../models/user_service_model.dart';

abstract class UserServiceDataSource {
  Future<List<UserServiceModel>> getUserServices();
}

class UserServiceDataSourceImpl implements UserServiceDataSource {
  final DioClient _dioClient;

  UserServiceDataSourceImpl(this._dioClient);

  @override
  Future<List<UserServiceModel>> getUserServices() async {
    final response = await _dioClient.get(ApiConstants.userBookingServices);
    return (response.data as List)
        .map((json) => UserServiceModel.fromJson(json))
        .toList();
  }
}

