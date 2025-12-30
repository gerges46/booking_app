import 'package:flutter/material.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/admin/presentation/pages/admin_home_page.dart';
import '../../features/user/booking/presentation/pages/my_bookings_page.dart';
import '../../features/user/home/presentation/pages/home_page.dart';
import '../../features/user/notifications/presentation/pages/notifications_page.dart';
import '../../features/user/notifications/presentation/pages/reminders_page.dart';

class AppRoutes {
  // Auth Routes
  static const String splash = '/';
  static const String login = '/login';
  static const String register = '/register';
  static const String onboarding = '/onboarding';

  // User Routes
  static const String userHome = '/user-home';
  static const String myBookings = '/my-bookings';
  static const String createBooking = '/create-booking';
  static const String editBooking = '/edit-booking';
  static const String profile = '/profile';
  static const String notifications = '/notifications';
  static const String reminders = '/reminders';

  // Admin Routes
  static const String adminHome = '/admin-home';
  static const String adminDashboard = '/admin-dashboard';
  static const String adminBookings = '/admin-bookings';
  static const String adminServices = '/admin-services';
  static const String adminUsers = '/admin-users';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case login:
        return MaterialPageRoute(builder: (_) => const LoginPage());

      case userHome:
        return MaterialPageRoute(builder: (_) => const HomePage());

      case myBookings:
        return MaterialPageRoute(builder: (_) => const MyBookingsPage());

      case adminHome:
        return MaterialPageRoute(builder: (_) => const AdminHomePage());

      case notifications:
        return MaterialPageRoute(builder: (_) => const NotificationsPage());

      case reminders:
        return MaterialPageRoute(builder: (_) => const RemindersPage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('Route not found: ${settings.name}'),
            ),
          ),
        );
    }
  }
}

// Splash Screen Widget
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}

