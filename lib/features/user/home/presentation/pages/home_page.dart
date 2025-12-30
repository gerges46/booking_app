import 'package:booking_app/features/user/profile/presentation/pages/profile_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/routes/app_routes.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/notification_badge.dart';
import '../../../booking/presentation/pages/my_bookings_page.dart';
import '../../../notifications/presentation/cubit/notification_cubit.dart';
import '../../../notifications/presentation/cubit/notification_state.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    MyBookingsPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    // Load notifications when home page is initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<NotificationCubit>().loadNotifications();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, AppRoutes.notifications);
          // Refresh notifications when returning from notifications page
          if (mounted) {
            context.read<NotificationCubit>().loadNotifications();
          }
        },
        child: BlocBuilder<NotificationCubit, NotificationState>(
          builder: (context, state) {
            int unreadCount = 0;
            if (state is NotificationLoaded) {
              unreadCount = state.unreadCount;
            }
            return NotificationBadge(
              count: unreadCount,
              child: const Icon(Icons.notifications_outlined),
            );
          },
        ),
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : AppColors.surface,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withOpacity(0.3)
                  : AppColors.shadowMedium,
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(24.r),
            topRight: Radius.circular(24.r),
          ),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: Colors.transparent,
            elevation: 0,
            selectedItemColor: AppColors.primary,
            unselectedItemColor: isDark
                ? AppColors.textMutedDark
                : AppColors.textMuted,
            selectedFontSize: 12.sp,
            unselectedFontSize: 12.sp,
            selectedLabelStyle: TextStyle(
              fontWeight: FontWeight.w600,
              fontFamily: 'Cairo',
            ),
            unselectedLabelStyle: TextStyle(
              fontWeight: FontWeight.w500,
              fontFamily: 'Cairo',
            ),
            items: [
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  Icons.event_note_outlined,
                  isSelected: _currentIndex == 0,
                  isDark: isDark,
                ),
                activeIcon: _buildNavIcon(
                  Icons.event_note_rounded,
                  isSelected: true,
                  isDark: isDark,
                ),
                label: AppStrings.myBookings,
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(
                  Icons.person_outline,
                  isSelected: _currentIndex == 1,
                  isDark: isDark,
                ),
                activeIcon: _buildNavIcon(
                  Icons.person_rounded,
                  isSelected: true,
                  isDark: isDark,
                ),
                label: AppStrings.profile,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavIcon(
    IconData icon, {
    required bool isSelected,
    required bool isDark,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: EdgeInsets.symmetric(
        horizontal: isSelected ? 16.w : 8.w,
        vertical: 8.h,
      ),
      decoration: BoxDecoration(
        color: isSelected
            ? AppColors.primarySoft.withOpacity(isDark ? 0.3 : 1)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Icon(
        icon,
        size: 24.sp,
        color: isSelected
            ? AppColors.primary
            : (isDark ? AppColors.textMutedDark : AppColors.textMuted),
      ),
    );
  }
}
