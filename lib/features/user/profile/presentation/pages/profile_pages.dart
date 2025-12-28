// import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../../core/constants/app_strings.dart';
// import '../../../../../core/theme/app_colors.dart';
// import '../../../../../core/theme/cubit/theme_cubit.dart';
// import '../../../../auth/presentation/cubit/auth_cubit.dart';
// import '../../../../auth/presentation/cubit/auth_state.dart';

// import '../../../booking/presentation/cubit/booking_cubit.dart';
// import '../../../booking/presentation/cubit/booking_state.dart';

// class ProfilePage extends StatefulWidget {
//   const ProfilePage({super.key});

//   @override
//   State<ProfilePage> createState() => _ProfilePageState();
// }

// class _ProfilePageState extends State<ProfilePage> {
//   @override
//   void initState() {
//     super.initState();
//     context.read<BookingCubit>().getUserBookings();
//   }

//   void _showLogoutDialog() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: const Text(AppStrings.logout),
//         content: const Text(AppStrings.logoutConfirm),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16.r),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(context),
//             child: const Text(AppStrings.no),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(context);
//               context.read<AuthCubit>().logout();
//             },
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.error,
//             ),
//             child: const Text(AppStrings.yes),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: BlocBuilder<AuthCubit, AuthState>(
//         builder: (context, authState) {
//           if (authState is! AuthAuthenticated) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           final user = authState.user;

//           return CustomScrollView(
//             slivers: [
//               // App Bar with Profile Header
//               SliverAppBar(
//                 expandedHeight: 200.h,
//                 floating: false,
//                 pinned: true,
//                 backgroundColor: AppColors.primary,
//                 flexibleSpace: FlexibleSpaceBar(
//                   background: Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                         colors: [
//                           AppColors.primary,
//                           AppColors.primaryDark,
//                         ],
//                       ),
//                     ),
//                     child: SafeArea(
//                       child: Column(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           SizedBox(height: 40.h),
//                           // Avatar
//                           Container(
//                             width: 80.w,
//                             height: 80.h,
//                             decoration: BoxDecoration(
//                               color: AppColors.white,
//                               shape: BoxShape.circle,
//                               boxShadow: [
//                                 BoxShadow(
//                                   color: Colors.black.withValues(alpha:  0.2),
//                                   blurRadius: 10,
//                                   offset: const Offset(0, 5),
//                                 ),
//                               ],
//                             ),
//                             child: Center(
//                               child: Text(
//                                 user.fullName.isNotEmpty
//                                     ? user.fullName[0].toUpperCase()
//                                     : 'U',
//                                 style: TextStyle(
//                                   fontSize: 36.sp,
//                                   fontWeight: FontWeight.bold,
//                                   color: AppColors.primary,
//                                 ),
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: 12.h),
//                           // Name
//                           Text(
//                             user.fullName,
//                             style: TextStyle(
//                               fontSize: 20.sp,
//                               fontWeight: FontWeight.bold,
//                               color: AppColors.white,
//                             ),
//                           ),
//                           SizedBox(height: 4.h),
//                           // Email
//                           Text(
//                             user.email,
//                             style: TextStyle(
//                               fontSize: 14.sp,
//                               color: AppColors.white.withValues(alpha: 0.9),
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ),

//               // Content
//               SliverToBoxAdapter(
//                 child: Column(
//                   children: [
//                     SizedBox(height: 16.h),

//                     // Stats Cards
//                     BlocBuilder<BookingCubit, BookingState>(
//                       builder: (context, bookingState) {
//                         List<BookingEntity> bookings = [];
//                         if (bookingState is BookingListLoaded) {
//                           bookings = bookingState.bookings;
//                         }

//                         final pendingCount = bookings
//                             .where((b) => b.status == BookingStatus.pending)
//                             .length;
//                         final approvedCount = bookings
//                             .where((b) => b.status == BookingStatus.approved)
//                             .length;
//                         final rejectedCount = bookings
//                             .where((b) => b.status == BookingStatus.rejected)
//                             .length;

//                         return Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 16.w),
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 child: _StatCard(
//                                   icon: Icons.event_note_rounded,
//                                   title: AppStrings.totalBookings,
//                                   value: '${bookings.length}',
//                                   color: AppColors.primary,
//                                 ),
//                               ),
//                               SizedBox(width: 12.w),
//                               Expanded(
//                                 child: _StatCard(
//                                   icon: Icons.pending_rounded,
//                                   title: AppStrings.pending,
//                                   value: '$pendingCount',
//                                   color: AppColors.pending,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),

//                     SizedBox(height: 12.h),

//                     BlocBuilder<BookingCubit, BookingState>(
//                       builder: (context, bookingState) {
//                         List<BookingEntity> bookings = [];
//                         if (bookingState is BookingListLoaded) {
//                           bookings = bookingState.bookings;
//                         }

//                         final approvedCount = bookings
//                             .where((b) => b.status == BookingStatus.approved)
//                             .length;
//                         final rejectedCount = bookings
//                             .where((b) => b.status == BookingStatus.rejected)
//                             .length;

//                         return Padding(
//                           padding: EdgeInsets.symmetric(horizontal: 16.w),
//                           child: Row(
//                             children: [
//                               Expanded(
//                                 child: _StatCard(
//                                   icon: Icons.check_circle_rounded,
//                                   title: AppStrings.approved,
//                                   value: '$approvedCount',
//                                   color: AppColors.approved,
//                                 ),
//                               ),
//                               SizedBox(width: 12.w),
//                               Expanded(
//                                 child: _StatCard(
//                                   icon: Icons.cancel_rounded,
//                                   title: AppStrings.rejected,
//                                   value: '$rejectedCount',
//                                   color: AppColors.rejected,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         );
//                       },
//                     ),

//                     SizedBox(height: 24.h),

//                     // Account Info Section
//                     _SectionTitle(title: AppStrings.accountInfo),

//                     _InfoTile(
//                       icon: Icons.person_outline,
//                       title: AppStrings.fullName,
//                       value: user.fullName,
//                     ),

//                     _InfoTile(
//                       icon: Icons.email_outlined,
//                       title: AppStrings.email,
//                       value: user.email,
//                     ),

//                     _InfoTile(
//                       icon: Icons.phone_outlined,
//                       title: AppStrings.phoneNumber,
//                       value: user.phoneNumber,
//                     ),

//                     SizedBox(height: 24.h),

//                     // Settings Section
//                     _SectionTitle(title: AppStrings.settings),

//                     BlocBuilder<ThemeCubit, ThemeMode>(
//                       builder: (context, themeMode) {
//                         return _SettingsTile(
//                           icon: themeMode == ThemeMode.dark
//                               ? Icons.dark_mode_rounded
//                               : Icons.light_mode_rounded,
//                           title: AppStrings.theme,
//                           subtitle: themeMode == ThemeMode.dark
//                               ? AppStrings.darkMode
//                               : AppStrings.lightMode,
//                           trailing: Switch(
//                             value: themeMode == ThemeMode.dark,
//                             onChanged: (_) {
//                               context.read<ThemeCubit>().toggleTheme();
//                             },
//                             activeThumbColor: AppColors.primary,
//                           ),
//                         );
//                       },
//                     ),

//                     _SettingsTile(
//                       icon: Icons.info_outline,
//                       title: AppStrings.version,
//                       subtitle: '1.0.0',
//                       onTap: () {},
//                     ),

//                     SizedBox(height: 24.h),

//                     // Logout Button
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 16.w),
//                       child: SizedBox(
//                         width: double.infinity,
//                         height: 56.h,
//                         child: ElevatedButton.icon(
//                           onPressed: _showLogoutDialog,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: AppColors.error,
//                             foregroundColor: AppColors.white,
//                           ),
//                           icon: Icon(Icons.logout_rounded, size: 20.sp),
//                           label: const Text(AppStrings.logout),
//                         ),
//                       ),
//                     ),

//                     SizedBox(height: 32.h),
//                   ],
//                 ),
//               ),
//             ],
//           );
//         },
//       ),
//     );
//   }
// }

// class _StatCard extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String value;
//   final Color color;

//   const _StatCard({
//     required this.icon,
//     required this.title,
//     required this.value,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: EdgeInsets.all(16.w),
//       decoration: BoxDecoration(
//         color: color.withValues(alpha:  0.1),
//         borderRadius: BorderRadius.circular(16.r),
//         border: Border.all(color: color.withValues(alpha:  0.3)),
//       ),
//       child: Column(
//         children: [
//           Icon(icon, color: color, size: 32.sp),
//           SizedBox(height: 8.h),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 24.sp,
//               fontWeight: FontWeight.bold,
//               color: color,
//             ),
//           ),
//           SizedBox(height: 4.h),
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 12.sp,
//               color: color,
//             ),
//             textAlign: TextAlign.center,
//             maxLines: 2,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _SectionTitle extends StatelessWidget {
//   final String title;

//   const _SectionTitle({required this.title});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//       child: Align(
//         alignment: Alignment.centerRight,
//         child: Text(
//           title,
//           style: Theme.of(context).textTheme.headlineSmall?.copyWith(
//                 fontWeight: FontWeight.bold,
//               ),
//         ),
//       ),
//     );
//   }
// }

// class _InfoTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String value;

//   const _InfoTile({
//     required this.icon,
//     required this.title,
//     required this.value,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
//       padding: EdgeInsets.all(16.w),
//       decoration: BoxDecoration(
//         color: Theme.of(context).cardColor,
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: AppColors.border.withValues(alpha:  0.5)),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: EdgeInsets.all(10.w),
//             decoration: BoxDecoration(
//               color: AppColors.primary.withValues(alpha:  0.1),
//               borderRadius: BorderRadius.circular(10.r),
//             ),
//             child: Icon(icon, color: AppColors.primary, size: 20.sp),
//           ),
//           SizedBox(width: 12.w),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                         color: AppColors.textSecondary,
//                       ),
//                 ),
//                 SizedBox(height: 4.h),
//                 Text(
//                   value,
//                   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                         fontWeight: FontWeight.w600,
//                       ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// class _SettingsTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String? subtitle;
//   final Widget? trailing;
//   final VoidCallback? onTap;

//   const _SettingsTile({
//     required this.icon,
//     required this.title,
//     this.subtitle,
//     this.trailing,
//     this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
//       decoration: BoxDecoration(
//         color: Theme.of(context).cardColor,
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(color: AppColors.border.withValues(alpha:  0.5)),
//       ),
//       child: ListTile(
//         onTap: onTap,
//         contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//         leading: Container(
//           padding: EdgeInsets.all(10.w),
//           decoration: BoxDecoration(
//             color: AppColors.primary.withValues(alpha:  0.1),
//             borderRadius: BorderRadius.circular(10.r),
//           ),
//           child: Icon(icon, color: AppColors.primary, size: 20.sp),
//         ),
//         title: Text(
//           title,
//           style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                 fontWeight: FontWeight.w600,
//               ),
//         ),
//         subtitle: subtitle != null
//             ? Text(
//                 subtitle!,
//                 style: Theme.of(context).textTheme.bodySmall?.copyWith(
//                       color: AppColors.textSecondary,
//                     ),
//               )
//             : null,
//         trailing: trailing,
//       ),
//     );
//   }
// }
import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/theme_cubit.dart';
import '../../../../auth/presentation/cubit/auth_cubit.dart';
import '../../../../auth/presentation/cubit/auth_state.dart';
import '../../../../auth/presentation/pages/login_page.dart';
import '../../../booking/presentation/cubit/booking_cubit.dart';
import '../../../booking/presentation/cubit/booking_state.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    // ⭐ تأكد من تحميل البيانات بشكل آمن
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<BookingCubit>().getUserBookings();
      }
    });
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text(AppStrings.logout),
        content: const Text(AppStrings.logoutConfirm),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16.r),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text(AppStrings.no),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              // ⭐ استخدم context الأصلي مش dialogContext
              context.read<AuthCubit>().logout();
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text(AppStrings.yes),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, authState) {
          if (authState is AuthUnauthenticated) {
            // Navigate to login page after logout
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginPage()),
              (route) => false,
            );
          }
        },
        builder: (context, authState) {
          if (authState is! AuthAuthenticated) {
            return const Center(child: CircularProgressIndicator());
          }

          final user = authState.user;

          return CustomScrollView(
            slivers: [
              // App Bar with Profile Header
              SliverAppBar(
                expandedHeight: 200.h,
                floating: false,
                pinned: true,
                backgroundColor: AppColors.primary,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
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
                          SizedBox(height: 40.h),
                          // Avatar
                          Container(
                            width: 80.w,
                            height: 80.h,
                            decoration: BoxDecoration(
                              color: AppColors.white,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.2),
                                  blurRadius: 10,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Center(
                              child: Text(
                                user.fullName.isNotEmpty
                                    ? user.fullName[0].toUpperCase()
                                    : 'U',
                                style: TextStyle(
                                  fontSize: 36.sp,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 12.h),
                          // Name
                          Text(
                            user.fullName,
                            style: TextStyle(
                              fontSize: 20.sp,
                              fontWeight: FontWeight.bold,
                              color: AppColors.white,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          // Email
                          Text(
                            user.email,
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: AppColors.white.withValues(alpha: 0.9),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // Content
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    SizedBox(height: 16.h),

                    // Stats Cards
                    BlocBuilder<BookingCubit, BookingState>(
                      builder: (context, bookingState) {
                        List<BookingEntity> bookings = [];
                        if (bookingState is BookingListLoaded) {
                          bookings = bookingState.bookings;
                        }

                        final pendingCount = bookings
                            .where((b) => b.status == BookingStatus.pending)
                            .length;
                        final approvedCount = bookings
                            .where((b) => b.status == BookingStatus.approved)
                            .length;

                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            children: [
                              Expanded(
                                child: _StatCard(
                                  icon: Icons.event_note_rounded,
                                  title: AppStrings.totalBookings,
                                  value: '${bookings.length}',
                                  color: AppColors.primary,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: _StatCard(
                                  icon: Icons.pending_rounded,
                                  title: AppStrings.pending,
                                  value: '$pendingCount',
                                  color: AppColors.pending,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 12.h),

                    BlocBuilder<BookingCubit, BookingState>(
                      builder: (context, bookingState) {
                        List<BookingEntity> bookings = [];
                        if (bookingState is BookingListLoaded) {
                          bookings = bookingState.bookings;
                        }

                        final approvedCount = bookings
                            .where((b) => b.status == BookingStatus.approved)
                            .length;
                        final rejectedCount = bookings
                            .where((b) => b.status == BookingStatus.rejected)
                            .length;

                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            children: [
                              Expanded(
                                child: _StatCard(
                                  icon: Icons.check_circle_rounded,
                                  title: AppStrings.approved,
                                  value: '$approvedCount',
                                  color: AppColors.approved,
                                ),
                              ),
                              SizedBox(width: 12.w),
                              Expanded(
                                child: _StatCard(
                                  icon: Icons.cancel_rounded,
                                  title: AppStrings.rejected,
                                  value: '$rejectedCount',
                                  color: AppColors.rejected,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),

                    SizedBox(height: 24.h),

                    // Account Info Section
                    _SectionTitle(title: AppStrings.accountInfo),

                    _InfoTile(
                      icon: Icons.person_outline,
                      title: AppStrings.fullName,
                      value: user.fullName,
                    ),

                    _InfoTile(
                      icon: Icons.email_outlined,
                      title: AppStrings.email,
                      value: user.email,
                    ),

                    _InfoTile(
                      icon: Icons.phone_outlined,
                      title: AppStrings.phoneNumber,
                      value: user.phoneNumber,
                    ),

                    SizedBox(height: 24.h),

                    // Settings Section
                    _SectionTitle(title: AppStrings.settings),

                    // ⭐ Theme Toggle - استخدم BlocBuilder بشكل صحيح
                    BlocBuilder<ThemeCubit, ThemeMode>(
                      builder: (context, themeMode) {
                        return _SettingsTile(
                          icon: themeMode == ThemeMode.dark
                              ? Icons.dark_mode_rounded
                              : Icons.light_mode_rounded,
                          title: AppStrings.theme,
                          subtitle: themeMode == ThemeMode.dark
                              ? AppStrings.darkMode
                              : AppStrings.lightMode,
                          trailing: Switch(
                            value: themeMode == ThemeMode.dark,
                            onChanged: (_) {
                              // ⭐ استخدم context.read بشكل صحيح
                              context.read<ThemeCubit>().toggleTheme();
                            },
                            activeThumbColor: AppColors.primary,
                          ),
                        );
                      },
                    ),

                    _SettingsTile(
                      icon: Icons.info_outline,
                      title: AppStrings.version,
                      subtitle: '1.0.0',
                      onTap: () {},
                    ),

                    SizedBox(height: 24.h),

                    // Logout Button
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: SizedBox(
                        width: double.infinity,
                        height: 56.h,
                        child: ElevatedButton.icon(
                          onPressed: _showLogoutDialog,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.error,
                            foregroundColor: AppColors.white,
                          ),
                          icon: Icon(Icons.logout_rounded, size: 20.sp),
                          label: const Text(AppStrings.logout),
                        ),
                      ),
                    ),

                    SizedBox(height: 32.h),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.title,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 32.sp),
          SizedBox(height: 8.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            title,
            style: TextStyle(fontSize: 12.sp, color: color),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      child: Align(
        alignment: Alignment.centerRight,
        child: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.5)),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(10.w),
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10.r),
            ),
            child: Icon(icon, color: AppColors.primary, size: 20.sp),
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                SizedBox(height: 4.h),
                Text(
                  value,
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.border.withValues(alpha: 0.5)),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
        leading: Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10.r),
          ),
          child: Icon(icon, color: AppColors.primary, size: 20.sp),
        ),
        title: Text(
          title,
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
        ),
        subtitle: subtitle != null
            ? Text(
                subtitle!,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
              )
            : null,
        trailing: trailing,
      ),
    );
  }
}
