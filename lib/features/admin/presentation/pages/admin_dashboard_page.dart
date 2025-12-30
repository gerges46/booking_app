
import 'package:booking_app/features/admin/presentation/pages/admin_profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/error_state_widget.dart';
import '../../../../core/widgets/skeleton_loader.dart';
import '../cubit/admin_booking_cubit.dart';
import '../cubit/admin_booking_state.dart';
import 'admin_bookings_page.dart';
import 'admin_services_page.dart';
import 'admin_users_page.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    AdminDashboardContent(),
    AdminProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _pages),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
          child: BottomNavigationBar(
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            items: [
              BottomNavigationBarItem(
                icon: _buildNavIcon(Icons.dashboard_outlined, 0),
                activeIcon: _buildNavIcon(
                  Icons.dashboard_rounded,
                  0,
                  isActive: true,
                ),
                label: AppStrings.dashboard,
              ),
              BottomNavigationBarItem(
                icon: _buildNavIcon(Icons.person_outline_rounded, 1),
                activeIcon: _buildNavIcon(
                  Icons.person_rounded,
                  1,
                  isActive: true,
                ),
                label: AppStrings.profile,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavIcon(IconData icon, int index, {bool isActive = false}) {
    final color = isActive ? AppColors.primary : AppColors.textSecondary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: EdgeInsets.all(isActive ? 12.w : 0),
      decoration: isActive
          ? BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            )
          : null,
      child: Icon(icon, color: color, size: isActive ? 28.sp : 24.sp),
    );
  }
}

class AdminDashboardContent extends StatefulWidget {
  const AdminDashboardContent({super.key});

  @override
  State<AdminDashboardContent> createState() => _AdminDashboardContentState();
}

class _AdminDashboardContentState extends State<AdminDashboardContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late List<Animation<double>> _cardAnimations;
  bool _hasLoadedData = false; // ⭐ علشان نتأكد إن الـ data اتحملت مرة واحدة بس

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _cardAnimations = List.generate(
      4,
      (index) => Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(
            index * 0.15,
            (0.4 + (index * 0.15)).clamp(0.0, 1.0), // ⭐ تأكد أن end <= 1.0
            curve: Curves.easeOut,
          ),
        ),
      ),
    );

    // ⭐ استخدم addPostFrameCallback بدل context.read في initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !_hasLoadedData) {
        _hasLoadedData = true;
        context.read<AdminBookingCubit>().loadAllBookings();
        _animationController.forward();
      }
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _refreshData() {
    if (mounted) {
      context.read<AdminBookingCubit>().loadAllBookings();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.dashboard),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh_rounded),
            onPressed: _refreshData,
          ),
        ],
      ),
      body: BlocBuilder<AdminBookingCubit, AdminBookingState>(
        // ⭐ أضف buildWhen علشان متعملش rebuild زيادة
        buildWhen: (previous, current) {
          // لو الـ state type نفسه، متعملش rebuild
          if (previous.runtimeType == current.runtimeType) {
            // بس لو كان loaded وفي data جديدة، اعمل rebuild
            if (current is AdminBookingLoaded && previous is AdminBookingLoaded) {
              return current.totalBookings != previous.totalBookings ||
                     current.pendingBookings != previous.pendingBookings;
            }
            return false;
          }
          return true;
        },
        builder: (context, state) {
          print('📊 Dashboard State: ${state.runtimeType}');

          if (state is AdminBookingLoading) {
            return _buildSkeletonLoading();
          }

          if (state is AdminBookingError) {
            return ErrorStateWidget(
              message: state.message,
              onRetry: _refreshData,
            );
          }

          if (state is AdminBookingLoaded) {
            return _buildDashboardContent(context, state);
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildSkeletonLoading() {
    return ListView(
      padding: EdgeInsets.all(16.w),
      children: [
        SkeletonLoader(width: double.infinity, height: 120.h),
        SizedBox(height: 16.h),
        SkeletonLoader(width: double.infinity, height: 120.h),
        SizedBox(height: 16.h),
        SkeletonLoader(width: double.infinity, height: 120.h),
        SizedBox(height: 16.h),
        SkeletonLoader(width: double.infinity, height: 120.h),
      ],
    );
  }

  Widget _buildDashboardContent(
    BuildContext context,
    AdminBookingLoaded state,
  ) {
    return RefreshIndicator(
      onRefresh: () async {
        _refreshData();
        // انتظر شوية علشان الـ animation
        await Future.delayed(const Duration(milliseconds: 500));
      },
      child: ListView(
        padding: EdgeInsets.all(16.w),
        shrinkWrap: true,
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          _buildStatCard(
            context,
            title: AppStrings.totalBookings,
            value: state.totalBookings,
            icon: Icons.book_rounded,
            color: AppColors.primary,
            animation: _cardAnimations[0],
          ),
          SizedBox(height: 16.h),
          _buildStatCard(
            context,
            title: AppStrings.pendingBookings,
            value: state.pendingBookings,
            icon: Icons.pending_actions_rounded,
            color: AppColors.pending,
            animation: _cardAnimations[1],
          ),
          SizedBox(height: 16.h),
          _buildStatCard(
            context,
            title: AppStrings.approvedBookings,
            value: state.approvedBookings,
            icon: Icons.check_circle_rounded,
            color: AppColors.approved,
            animation: _cardAnimations[2],
          ),
          SizedBox(height: 16.h),
          _buildStatCard(
            context,
            title: AppStrings.rejectedBookings,
            value: state.rejectedBookings,
            icon: Icons.cancel_rounded,
            color: AppColors.rejected,
            animation: _cardAnimations[3],
          ),
          SizedBox(height: 24.h),
          _buildQuickActions(context),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context, {
    required String title,
    required int value,
    required IconData icon,
    required Color color,
    required Animation<double> animation,
  }) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.3),
          end: Offset.zero,
        ).animate(animation),
        child: Card(
          elevation: 2,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Container(
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16.r),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  color.withValues(alpha: 0.1),
                  color.withValues(alpha: 0.05)
                ],
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 60.w,
                  height: 60.h,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, color: color, size: 30.sp),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      SizedBox(height: 4.h),
                      TweenAnimationBuilder<int>(
                        tween: IntTween(begin: 0, end: value),
                        duration: const Duration(milliseconds: 1000),
                        curve: Curves.easeOut,
                        builder: (context, animatedValue, child) {
                          return Text(
                            NumberFormat('#,###').format(animatedValue),
                            style:
                                Theme.of(context).textTheme.headlineMedium?.copyWith(
                                      color: color,
                                      fontWeight: FontWeight.bold,
                                    ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'إجراءات سريعة',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            SizedBox(height: 16.h),
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    context,
                    icon: Icons.book_rounded,
                    label: AppStrings.bookings,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          // ⭐ استخدم BlocProvider.value علشان تشارك الـ Cubit
                          builder: (_) => BlocProvider.value(
                            value: context.read<AdminBookingCubit>(),
                            child: const AdminBookingsPage(),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildActionButton(
                    context,
                    icon: Icons.people_rounded,
                    label: AppStrings.users,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AdminUsersPage(),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: _buildActionButton(
                    context,
                    icon: Icons.business_rounded,
                    label: AppStrings.services,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const AdminServicesPage(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
    BuildContext context, {
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  })
   {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12.r),
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 12.w),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(12.r),
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary, size: 28.sp),
            SizedBox(height: 8.h),
            Text(
              label,
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}