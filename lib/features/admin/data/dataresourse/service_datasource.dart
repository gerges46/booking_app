import 'package:booking_app/core/constants/api_constants.dart';
import 'package:booking_app/core/network/dio_client.dart';
import 'package:booking_app/features/admin/data/model/service_model.dart';

abstract class ServiceDataSource {
  Future<List<ServiceModel>> getAllServices();
  Future<ServiceModel> getServiceById(int id);
  Future<ServiceModel> createService(ServiceModel service);
  Future<ServiceModel> updateService(int id, ServiceModel service);
  Future<void> deleteService(int id);
}

class ServiceDataSourceImpl implements ServiceDataSource {
  final DioClient _dioClient;

  ServiceDataSourceImpl(this._dioClient);

  @override
  Future<List<ServiceModel>> getAllServices() async {
    final response = await _dioClient.get(ApiConstants.adminServices);
    return (response.data as List)
        .map((json) => ServiceModel.fromJson(json))
        .toList();
  }

  @override
  Future<ServiceModel> getServiceById(int id) async {
    final response = await _dioClient.get(ApiConstants.adminServiceById(id));
    return ServiceModel.fromJson(response.data);
  }

  @override
  Future<ServiceModel> createService(ServiceModel service) async {
    final response = await _dioClient.post(
      ApiConstants.adminServices,
      data: service.toJson(),
    );
    return ServiceModel.fromJson(response.data);
  }

  @override
  Future<ServiceModel> updateService(int id, ServiceModel service) async {
    final response = await _dioClient.put(
      ApiConstants.adminServiceById(id),
      data: service.toJson(),
    );
    return ServiceModel.fromJson(response.data);
  }

  @override
  Future<void> deleteService(int id) async {
    await _dioClient.delete(ApiConstants.adminServiceById(id));
  }
}

