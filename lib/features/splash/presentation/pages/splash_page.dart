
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
  bool _hasNavigated = false; // Prevent multiple navigations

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

    // Check auth status and navigate after delay
    _navigateAfterDelay();
  }

  void _navigateAfterDelay() {
    // ⭐ استخدم postFrameCallback عشان تتأكد إن الـ widget tree خلص بناء
    SchedulerBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(seconds: 2), () async {
        // ⭐ تأكد إن الـ widget لسه موجود قبل الـ navigation
        if (!mounted) return;

        // Check if onboarding was completed
        final prefs = await SharedPreferences.getInstance();
        final onboardingCompleted = prefs.getBool('onboarding_completed') ?? false;

        if (!mounted) return;

        if (!onboardingCompleted) {
          // Navigate to onboarding
          if (mounted && !_hasNavigated) {
            _hasNavigated = true;
            Navigator.pushReplacement(
              context,
              PageRouteBuilder(
                pageBuilder: (context, animation, secondaryAnimation) => const OnboardingPage(),
                transitionsBuilder: (context, animation, secondaryAnimation, child) {
                  return FadeTransition(opacity: animation, child: child);
                },
                transitionDuration: const Duration(milliseconds: 500),
              ),
            );
          }
        } else {
          context.read<AuthCubit>().checkAuthStatus();
        }
      });
    });
  }

  Future<void> _navigateBasedOnAuthState() async {
    // Prevent multiple navigations
    if (_hasNavigated || !mounted) return;
    
    // Check if onboarding was completed
    final prefs = await SharedPreferences.getInstance();
    final onboardingCompleted = prefs.getBool('onboarding_completed') ?? false;

    if (!mounted) return;

    Widget destination;

    // If onboarding not completed, show onboarding first
    if (!onboardingCompleted) {
      destination = const OnboardingPage();
    } else {
      // Get current auth state (should be updated by BlocListener)
      final authState = context.read<AuthCubit>().state;

      if (authState is AuthAuthenticated) {
        // Check user role
        final role = authState.user.role.trim().toLowerCase();
        debugPrint('🔐 Splash - User Role: "${authState.user.role}" -> Normalized: "$role"');
        
        if (role == 'admin') {
          debugPrint('✅ Splash - Navigating to Admin Dashboard');
          destination = const AdminDashboardPage();
        } else {
          debugPrint('✅ Splash - Navigating to User Home');
          destination = const HomePage();
        }
      } else {
        debugPrint('🔐 Splash - No authenticated user, navigating to Login');
        destination = const LoginPage();
      }
    }

    // Navigate with fade transition
    if (mounted && !_hasNavigated) {
      _hasNavigated = true;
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
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthCubit, AuthState>(
      listener: (context, authState) {
        // Only navigate if we've already checked onboarding
        if (authState is AuthAuthenticated || authState is AuthUnauthenticated) {
          _navigateBasedOnAuthState();
        }
      },
      child: Scaffold(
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

              // Animated dots instead of loading
              FadeTransition(
                opacity: _fadeAnimation,
                child: Padding(
                  padding: EdgeInsets.only(bottom: 40.h),
                  child: _AnimatedDots(),
                ),
              ),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

class _AnimatedDots extends StatefulWidget {
  @override
  State<_AnimatedDots> createState() => _AnimatedDotsState();
}

class _AnimatedDotsState extends State<_AnimatedDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            final delay = index * 0.2;
            final animationValue = (_controller.value - delay).clamp(0.0, 1.0);
            final opacity = (animationValue < 0.5)
                ? animationValue * 2
                : 2 - (animationValue * 2);
            final scale = 0.8 + (opacity * 0.2);

            return Container(
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              width: 12.w * scale,
              height: 12.h * scale,
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: opacity),
                shape: BoxShape.circle,
              ),
            );
          },
        );
      }),
    );
  }
}
