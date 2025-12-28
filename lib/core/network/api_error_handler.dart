import 'package:dio/dio.dart';
import '../constants/app_strings.dart';

class ApiErrorHandler {
  static String getMessage(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return 'انتهى وقت الاتصال بالخادم';
        
        case DioExceptionType.badResponse:
          return _handleStatusCode(error.response?.statusCode);
        
        case DioExceptionType.cancel:
          return 'تم إلغاء الطلب';
        
        case DioExceptionType.connectionError:
          return AppStrings.checkInternet;
        
        default:
          return AppStrings.errorOccurred;
      }
    }
    return AppStrings.errorOccurred;
  }

  static String _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'طلب غير صحيح';
      case 401:
        return 'غير مصرح لك بالوصول';
      case 403:
        return 'ممنوع الوصول';
      case 404:
        return 'العنصر غير موجود';
      case 500:
        return 'خطأ في الخادم';
      case 502:
        return 'خطأ في البوابة';
      case 503:
        return 'الخدمة غير متوفرة';
      default:
        return AppStrings.errorOccurred;
    }
  }

  static Map<String, dynamic>? getErrorData(dynamic error) {
    if (error is DioException && error.response?.data != null) {
      return error.response?.data;
    }
    return null;
  }
}