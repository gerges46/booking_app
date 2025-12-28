import 'package:booking_app/core/constants/api_constants.dart';
import 'package:booking_app/core/network/dio_client.dart';
import 'package:booking_app/features/admin/data/model/admin_booking_model.dart';

abstract class AdminBookingDataSource {
  Future<List<AdminBookingModel>> getAllBookings();
  Future<List<AdminBookingModel>> getFilteredBookings({
    DateTime? fromDate,
    DateTime? toDate,
    String? userName,
    String? status,
    String? search,
  });
  Future<AdminBookingModel> updateBookingStatus(int id, String status);
}

class AdminBookingDataSourceImpl implements AdminBookingDataSource {
  final DioClient _dioClient;

  AdminBookingDataSourceImpl(this._dioClient);

  @override
  Future<List<AdminBookingModel>> getAllBookings() async {
    final response = await _dioClient.get(ApiConstants.adminBookings);
    return (response.data as List)
        .map((json) => AdminBookingModel.fromJson(json))
        .toList();
  }

  @override
  Future<List<AdminBookingModel>> getFilteredBookings({
    DateTime? fromDate,
    DateTime? toDate,
    String? userName,
    String? status,
    String? search,
  }) async {
    final queryParams = <String, dynamic>{
      'Search': search ?? '',
      'Status': status ?? '',
      'UserName': userName ?? '',
    };

    if (fromDate != null) {
      queryParams['FromDate'] = fromDate.toIso8601String();
    }
    if (toDate != null) {
      queryParams['ToDate'] = toDate.toIso8601String();
    }
    final response = await _dioClient.get(
      ApiConstants.adminDashboardBookings,
      queryParameters: queryParams,
    );

    return (response.data as List)
        .map((json) => AdminBookingModel.fromJson(json))
        .toList();
  }

  @override
  Future<AdminBookingModel> updateBookingStatus(int id, String status) async {
    final response = await _dioClient.put(
      ApiConstants.adminBookingById(id),
      data: {'status': status},
    );
    return AdminBookingModel.fromJson(response.data);
  }
}
