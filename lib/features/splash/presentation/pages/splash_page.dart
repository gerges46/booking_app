// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// import '../../../../core/theme/app_colors.dart';
// import '../../../auth/presentation/cubit/auth_cubit.dart';
// import '../../../auth/presentation/cubit/auth_state.dart';
// import '../../../onboarding/presentation/pages/onboarding_page.dart';
// import '../../../auth/presentation/pages/login_page.dart';
// import '../../../admin/presentation/pages/admin_home_page.dart';
// import '../../../user/home/presentation/pages/home_page.dart';

// class SplashPage extends StatefulWidget {
//   const SplashPage({super.key});

//   @override
//   State<SplashPage> createState() => _SplashPageState();
// }

// class _SplashPageState extends State<SplashPage>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _fadeAnimation;
//   late Animation<double> _scaleAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 1500),
//     );

//     _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
//       ),
//     );

//     _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
//       ),
//     );

//     _controller.forward();
//     _checkOnboardingAndNavigate();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   Future<void> _checkOnboardingAndNavigate() async {
//     await Future.delayed(const Duration(seconds: 2));

//     if (!mounted) return;

//     final prefs = await SharedPreferences.getInstance();
//     final onboardingCompleted = prefs.getBool('onboarding_completed') ?? false;

//     if (!onboardingCompleted) {
//       if (mounted) {
//         Navigator.pushReplacement(
//           context,
//           MaterialPageRoute(builder: (_) => const OnboardingPage()),
//         );
//       }
//       return;
//     }

//     // Check auth status
//     context.read<AuthCubit>().checkAuthStatus();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocListener<AuthCubit, AuthState>(
//       listener: (context, state) {
//         if (state is AuthAuthenticated) {
//           Future.delayed(const Duration(milliseconds: 500), () {
//             if (mounted) {
//               if (state.user.role.toLowerCase() == 'admin') {
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (_) => const AdminHomePage()),
//                 );
//               } else {
//                 Navigator.pushReplacement(
//                   context,
//                   MaterialPageRoute(builder: (_) => const HomePage()),
//                 );
//               }
//             }
//           });
//         } else if (state is AuthUnauthenticated) {
//           Future.delayed(const Duration(milliseconds: 500), () {
//             if (mounted) {
//               Navigator.pushReplacement(
//                 context,
//                 MaterialPageRoute(builder: (_) => const LoginPage()),
//               );
//             }
//           });
//         }
//       },
//       child: Scaffold(
//         body: Container(
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.topLeft,
//               end: Alignment.bottomRight,
//               colors: [
//                 AppColors.primary,
//                 AppColors.primaryDark,
//               ],
//             ),
//           ),
//           child: Center(
//             child: FadeTransition(
//               opacity: _fadeAnimation,
//               child: ScaleTransition(
//                 scale: _scaleAnimation,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Container(
//                       width: 120.w,
//                       height: 120.h,
//                       decoration: BoxDecoration(
//                         color: AppColors.white,
//                         shape: BoxShape.circle,
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.2),
//                             blurRadius: 20,
//                             spreadRadius: 5,
//                           ),
//                         ],
//                       ),
//                       child: Icon(
//                         Icons.event_note_rounded,
//                         size: 60.sp,
//                         color: AppColors.primary,
//                       ),
//                     ),
//                     SizedBox(height: 24.h),
//                     Text(
//                       'نظام الحجوزات',
//                       style: TextStyle(
//                         color: AppColors.white,
//                         fontSize: 28.sp,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     SizedBox(height: 32.h),
//                     SizedBox(
//                       width: 40.w,
//                       height: 40.h,
//                       child: CircularProgressIndicator(
//                         valueColor: AlwaysStoppedAnimation<Color>(
//                           AppColors.white,
//                         ),
//                         strokeWidth: 3,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:booking_app/features/user/home/presentation/pages/home_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../auth/presentation/cubit/auth_state.dart';
import '../../../auth/presentation/pages/login_page.dart';
import '../../../admin/presentation/pages/admin_dashboard_page.dart';
import '../../../onboarding/presentation/pages/onboarding_page.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    // Setup animations
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeIn),
      ),
    );

    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack),
      ),
    );

    _animationController.forward();

    // Navigate after delay using postFrameCallback
    _navigateAfterDelay();
  }

  void _navigateAfterDelay() {
    // ⭐ استخدم postFrameCallback عشان تتأكد إن الـ widget tree خلص بناء
    SchedulerBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 3), () async {
        // ⭐ تأكد إن الـ widget لسه موجود قبل الـ navigation
        if (!mounted) return;

        await _navigateBasedOnAuthState();
      });
    });
  }

  Future<void> _navigateBasedOnAuthState() async {
    // Check if onboarding was completed
    final prefs = await SharedPreferences.getInstance();
    final onboardingCompleted = prefs.getBool('onboarding_completed') ?? false;

    if (!mounted) return;

    Widget destination;

    // If onboarding not completed, show onboarding first
    if (!onboardingCompleted) {
      destination = const OnboardingPage();
    } else {
      final authState = context.read<AuthCubit>().state;

      if (authState is AuthAuthenticated) {
        // Check user role
        if (authState.user.role == 'Admin') {
          destination = const AdminDashboardPage();
        } else {
          destination = const HomePage();
        }
      } else {
        destination = const LoginPage();
      }
    }

    // Navigate with fade transition
    Navigator.pushReplacement(
      context,
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) => destination,
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(opacity: animation, child: child);
        },
        transitionDuration: const Duration(milliseconds: 500),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, AppColors.primaryDark],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // Animated Logo
              AnimatedBuilder(
                animation: _animationController,
                builder: (context, child) {
                  return FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: Container(
                        width: 120.w,
                        height: 120.h,
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 20,
                              offset: const Offset(0, 10),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.event_available_rounded,
                          size: 60.sp,
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  );
                },
              ),

              SizedBox(height: 24.h),

              // App Title
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'نظام الحجوزات',
                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
              ),

              SizedBox(height: 8.h),

              // Subtitle
              FadeTransition(
                opacity: _fadeAnimation,
                child: Text(
                  'احجز خدماتك بسهولة',
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: AppColors.white.withValues(alpha: 0.9),
                  ),
                ),
              ),

              const Spacer(),

              // Loading Indicator
              FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 40.h),
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(AppColors.white),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
