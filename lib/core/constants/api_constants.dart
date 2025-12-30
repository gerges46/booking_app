

class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://containersystem.runasp.net';
  
  // Auth Endpoints
  static const String register = '/api/auth/register';
  static const String login = '/api/auth/admin-login';
  
  // User Booking Endpoints
  static const String userBookings = '/api/user/bookings';
  static String userBookingById(int id) => '/api/user/bookings/$id';
  static const String userBookingServices = '/api/user/bookings/services';
  
  // Admin Booking Endpoints
  static const String adminBookings = '/api/admin/bookings';
  static String adminBookingById(int id) => '/api/admin/bookings/$id';
  static const String adminDashboardBookings = '/api/admin/dashboard/bookings';
  
  // Admin Service Endpoints
  static const String adminServices = '/api/admin/services';
  static String adminServiceById(int id) => '/api/admin/services/$id';
  
  // Admin User Endpoints
  static const String adminUsers = '/api/admin/users';
  static String adminUserById(int id) => '/api/admin/users/$id';
  
  // User Notification Endpoints
  static const String userNotifications = '/api/user/notifications';
  static String userNotificationById(int id) => '/api/user/notifications/$id';
  static String markNotificationRead(int id) => '/api/user/notifications/$id/read';
  static const String markAllNotificationsRead = '/api/user/notifications/read-all';
  static String deleteNotification(int id) => '/api/user/notifications/$id';
  static const String deleteAllNotifications = '/api/user/notifications/delete-all';
  
  // User Booking Reminders Endpoints
  static const String upcomingReminders = '/api/user/bookings/upcoming-reminders';
  
  // Headers
  static const String contentType = 'application/json';
  static const String accept = '*/*';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String roleKey = 'user_role';
  static const String themeKey = 'theme_mode';
  
  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}