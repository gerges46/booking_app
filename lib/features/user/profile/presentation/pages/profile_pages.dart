

// import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../../core/constants/app_strings.dart';
// import '../../../../../core/theme/app_colors.dart';
// import '../../../../../core/theme/theme_cubit.dart';
// import '../../../../auth/presentation/cubit/auth_cubit.dart';
// import '../../../../auth/presentation/cubit/auth_state.dart';
// import '../../../../auth/presentation/pages/login_page.dart';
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
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (mounted) {
//         context.read<BookingCubit>().getUserBookings();
//       }
//     });
//   }

//   void _showLogoutDialog() {
//     showDialog(
//       context: context,
//       builder: (dialogContext) => AlertDialog(
//         title: const Text(AppStrings.logout),
//         content: const Text(AppStrings.logoutConfirm),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(16.r),
//         ),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(dialogContext),
//             child: const Text(AppStrings.no),
//           ),
//           ElevatedButton(
//             onPressed: () {
//               Navigator.pop(dialogContext);
//               context.read<AuthCubit>().logout();
//             },
//             style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
//             child: const Text(AppStrings.yes),
//           ),
//         ],
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: BlocConsumer<AuthCubit, AuthState>(
//         listener: (context, authState) {
//           if (authState is AuthUnauthenticated) {
//             // Navigate to login page after logout
//             Navigator.of(context).pushAndRemoveUntil(
//               MaterialPageRoute(builder: (_) => const LoginPage()),
//               (route) => false,
//             );
//           }
//         },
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
//                         colors: [AppColors.primary, AppColors.primaryDark],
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
//                                   color: Colors.black.withValues(alpha: 0.2),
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
//                                   color: AppColors.errorDark,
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

//                     // _SettingsTile(
//                     //   icon: Icons.info_outline,
//                     //   title: AppStrings.version,
//                     //   subtitle: '1.0.0',
//                     //   onTap: () {},
//                     // ),

//                     SizedBox(height: 24.h),

//                     // Logout Button
//                     Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 16.w),
//                       child: SizedBox(
//                         width: double.infinity,
//                         height: 60.h,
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
//         color: color.withValues(alpha: 0.1),
//         borderRadius: BorderRadius.circular(16.r),
//         border: Border.all(color: color.withValues(alpha: 0.3)),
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
//             style: TextStyle(fontSize: 12.sp, color: color),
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
//           style: Theme.of(
//             context,
//           ).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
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
//         border: Border.all(color: AppColors.border.withValues(alpha: 0.5)),
//       ),
//       child: Row(
//         children: [
//           Container(
//             padding: EdgeInsets.all(10.w),
//             decoration: BoxDecoration(
//               color: AppColors.primary.withValues(alpha: 0.1),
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
//                     color: AppColors.textSecondary,
//                   ),
//                 ),
//                 SizedBox(height: 4.h),
//                 Text(
//                   value,
//                   style: Theme.of(
//                     context,
//                   ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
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
//         border: Border.all(color: AppColors.border.withValues(alpha: 0.5)),
//       ),
//       child: ListTile(
//         onTap: onTap,
//         contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//         leading: Container(
//           padding: EdgeInsets.all(10.w),
//           decoration: BoxDecoration(
//             color: AppColors.primary.withValues(alpha: 0.1),
//             borderRadius: BorderRadius.circular(10.r),
//           ),
//           child: Icon(icon, color: AppColors.primary, size: 20.sp),
//         ),
//         title: Text(
//           title,
//           style: Theme.of(
//             context,
//           ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w600),
//         ),
//         subtitle: subtitle != null
//             ? Text(
//                 subtitle!,
//                 style: Theme.of(
//                   context,
//                 ).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
//               )
//             : null,
//         trailing: trailing,
//       ),
//     );
//   }
// }

// import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import '../../../../../core/constants/app_strings.dart';
// import '../../../../../core/theme/app_colors.dart';
// import '../../../../../core/theme/theme_cubit.dart';
// import '../../../../auth/presentation/cubit/auth_cubit.dart';
// import '../../../../auth/presentation/cubit/auth_state.dart';
// import '../../../../auth/presentation/pages/login_page.dart';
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
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (mounted) {
//         context.read<BookingCubit>().getUserBookings();
//       }
//     });
//   }

//   void _showLogoutDialog() {
//     showDialog(
//       context: context,
//       builder: (dialogContext) => Dialog(
//         backgroundColor: Colors.transparent,
//         child: Container(
//           decoration: BoxDecoration(
//             color: Theme.of(context).cardColor,
//             borderRadius: BorderRadius.circular(20.r),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.2),
//                 blurRadius: 25,
//                 spreadRadius: -5,
//               ),
//             ],
//           ),
//           padding: EdgeInsets.all(24.w),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               Container(
//                 width: 60.w,
//                 height: 60.w,
//                 decoration: BoxDecoration(
//                   shape: BoxShape.circle,
//                   gradient: LinearGradient(
//                     colors: [AppColors.error, AppColors.error.withOpacity(0.8)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.error.withOpacity(0.3),
//                       blurRadius: 15,
//                       offset: const Offset(0, 4),
//                     ),
//                   ],
//                 ),
//                 child: Icon(
//                   Icons.logout_rounded,
//                   color: Colors.white,
//                   size: 28.sp,
//                 ),
//               ),
//               SizedBox(height: 20.h),
//               Text(
//                 AppStrings.logout,
//                 style: TextStyle(
//                   fontSize: 22.sp,
//                   fontWeight: FontWeight.w800,
//                   color: Theme.of(context).textTheme.bodyLarge!.color,
//                   letterSpacing: 0.5,
//                 ),
//               ),
//               SizedBox(height: 10.h),
//               Text(
//                 AppStrings.logoutConfirm,
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   fontSize: 14.sp,
//                   color: AppColors.textSecondary,
//                   height: 1.5,
//                 ),
//               ),
//               SizedBox(height: 28.h),
//               Row(
//                 children: [
//                   Expanded(
//                     child: SizedBox(
//                       height: 52.h,
//                       child: OutlinedButton(
//                         onPressed: () => Navigator.pop(dialogContext),
//                         style: OutlinedButton.styleFrom(
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12.r),
//                           ),
//                           side: BorderSide(
//                             color: AppColors.border.withOpacity(0.4),
//                             width: 1.2,
//                           ),
//                         ),
//                         child: Text(
//                           AppStrings.no,
//                           style: TextStyle(
//                             fontWeight: FontWeight.w700,
//                             fontSize: 15.sp,
//                             color: AppColors.textPrimary,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(width: 12.w),
//                   Expanded(
//                     child: Container(
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [
//                             AppColors.error,
//                             AppColors.error.withOpacity(0.8),
//                           ],
//                           begin: Alignment.topLeft,
//                           end: Alignment.bottomRight,
//                         ),
//                         borderRadius: BorderRadius.circular(12.r),
//                         boxShadow: [
//                           BoxShadow(
//                             color: AppColors.error.withOpacity(0.3),
//                             blurRadius: 10,
//                             offset: const Offset(0, 4),
//                           ),
//                         ],
//                       ),
//                       child: ElevatedButton(
//                         onPressed: () {
//                           Navigator.pop(dialogContext);
//                           context.read<AuthCubit>().logout();
//                         },
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: Colors.transparent,
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(12.r),
//                           ),
//                           elevation: 0,
//                           shadowColor: Colors.transparent,
//                           padding: EdgeInsets.zero,
//                         ),
//                         child: SizedBox(
//                           height: 52.h,
//                           child: Center(
//                             child: Text(
//                               AppStrings.yes,
//                               style: TextStyle(
//                                 fontWeight: FontWeight.w700,
//                                 fontSize: 15.sp,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
    
//     return Scaffold(
//       body: BlocConsumer<AuthCubit, AuthState>(
//         listener: (context, authState) {
//           if (authState is AuthUnauthenticated) {
//             Navigator.of(context).pushAndRemoveUntil(
//               MaterialPageRoute(builder: (_) => const LoginPage()),
//               (route) => false,
//             );
//           }
//         },
//         builder: (context, authState) {
//           if (authState is! AuthAuthenticated) {
//             return Center(
//               child: CircularProgressIndicator(
//                 strokeWidth: 2.5,
//                 color: AppColors.primary,
//               ),
//             );
//           }

//           final user = authState.user;

//           return CustomScrollView(
//             physics: const BouncingScrollPhysics(),
//             slivers: [
//               // Fixed Height App Bar - أصغر حجم
//               SliverAppBar(
//                 expandedHeight: 180.h, // خففت من 220 لـ 180
//                 floating: false,
//                 pinned: true,
//                 backgroundColor: Colors.transparent,
//                 elevation: 0,
//                 flexibleSpace: LayoutBuilder(
//                   builder: (context, constraints) {
//                     final height = constraints.maxHeight;
//                     final percent = height / 180.h;
                    
//                     return Container(
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                           colors: [
//                             AppColors.primary,
//                             AppColors.primaryDark,
//                           ],
//                         ),
//                       ),
//                       child: SafeArea(
//                         bottom: false,
//                         child: Stack(
//                           children: [
//                             // Background Patterns - أحجام أصغر
//                             Positioned(
//                               top: 20.h,
//                               right: 20.w,
//                               child: Container(
//                                 width: 80.w,
//                                 height: 80.w,
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   color: Colors.white.withOpacity(0.08 * percent),
//                                 ),
//                               ),
//                             ),
//                             Positioned(
//                               bottom: 20.h,
//                               left: 20.w,
//                               child: Container(
//                                 width: 60.w,
//                                 height: 60.w,
//                                 decoration: BoxDecoration(
//                                   shape: BoxShape.circle,
//                                   color: Colors.white.withOpacity(0.05 * percent),
//                                 ),
//                               ),
//                             ),
                            
//                             // Content Center
//                             Center(
//                               child: Transform.translate(
//                                 offset: Offset(0, height * 0.1), // تعديل المركز
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     // Avatar - أصغر
//                                     Container(
//                                       width: 70.w * percent.clamp(0.8, 1.0),
//                                       height: 70.w * percent.clamp(0.8, 1.0),
//                                       padding: EdgeInsets.all(3.w),
//                                       decoration: BoxDecoration(
//                                         shape: BoxShape.circle,
//                                         color: Colors.white,
//                                         boxShadow: [
//                                           BoxShadow(
//                                             color: Colors.black.withOpacity(0.2 * percent),
//                                             blurRadius: 15,
//                                             offset: const Offset(0, 5),
//                                           ),
//                                         ],
//                                       ),
//                                       child: Container(
//                                         decoration: BoxDecoration(
//                                           shape: BoxShape.circle,
//                                           gradient: LinearGradient(
//                                             colors: AppColors.primaryGradient,
//                                             begin: Alignment.topLeft,
//                                             end: Alignment.bottomRight,
//                                           ),
//                                         ),
//                                         child: Center(
//                                           child: Text(
//                                             user.fullName.isNotEmpty
//                                                 ? user.fullName[0].toUpperCase()
//                                                 : 'U',
//                                             style: TextStyle(
//                                               fontSize: 30.sp * percent.clamp(0.8, 1.0),
//                                               fontWeight: FontWeight.w800,
//                                               color: Colors.white,
//                                             ),
//                                           ),
//                                         ),
//                                       ),
//                                     ),
                                    
//                                     SizedBox(height: 12.h * percent),
                                    
//                                     // Name - يتلاشى مع السكرول
//                                     Opacity(
//                                       opacity: percent.clamp(0.0, 1.0),
//                                       child: Column(
//                                         children: [
//                                           Text(
//                                             user.fullName,
//                                             style: TextStyle(
//                                               fontSize: 20.sp,
//                                               fontWeight: FontWeight.w700,
//                                               color: Colors.white,
//                                             ),
//                                           ),
//                                           SizedBox(height: 6.h),
//                                           Container(
//                                             padding: EdgeInsets.symmetric(
//                                               horizontal: 12.w,
//                                               vertical: 4.h,
//                                             ),
//                                             decoration: BoxDecoration(
//                                               color: Colors.white.withOpacity(0.15),
//                                               borderRadius: BorderRadius.circular(16.r),
//                                             ),
//                                             child: Text(
//                                               user.email,
//                                               style: TextStyle(
//                                                 fontSize: 12.sp,
//                                                 color: Colors.white.withOpacity(0.9),
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     );
//                   },
//                 ),
//               ),

//               // Content
//               SliverToBoxAdapter(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: isDark 
//                         ? AppColors.backgroundDark
//                         : Colors.white,
//                     borderRadius: BorderRadius.only(
//                       topLeft: Radius.circular(20.r),
//                       topRight: Radius.circular(20.r),
//                     ),
//                   ),
//                   child: Column(
//                     children: [
//                       SizedBox(height: 20.h),

//                       // Stats Cards - أحجام أصغر
//                       BlocBuilder<BookingCubit, BookingState>(
//                         builder: (context, bookingState) {
//                           List<BookingEntity> bookings = [];
//                           if (bookingState is BookingListLoaded) {
//                             bookings = bookingState.bookings;
//                           }

//                           final pendingCount = bookings
//                               .where((b) => b.status == BookingStatus.pending)
//                               .length;
//                           final approvedCount = bookings
//                               .where((b) => b.status == BookingStatus.approved)
//                               .length;
//                           final rejectedCount = bookings
//                               .where((b) => b.status == BookingStatus.rejected)
//                               .length;

//                           return Padding(
//                             padding: EdgeInsets.symmetric(horizontal: 16.w),
//                             child: Column(
//                               children: [
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: _StatCard(
//                                         icon: Icons.event_note_rounded,
//                                         title: AppStrings.totalBookings,
//                                         value: '${bookings.length}',
//                                         color: AppColors.primary,
//                                       ),
//                                     ),
//                                     SizedBox(width: 12.w),
//                                     Expanded(
//                                       child: _StatCard(
//                                         icon: Icons.pending_actions_rounded,
//                                         title: AppStrings.pending,
//                                         value: '$pendingCount',
//                                         color: AppColors.pending,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                                 SizedBox(height: 12.h),
//                                 Row(
//                                   children: [
//                                     Expanded(
//                                       child: _StatCard(
//                                         icon: Icons.check_circle_rounded,
//                                         title: AppStrings.approved,
//                                         value: '$approvedCount',
//                                         color: AppColors.approved,
//                                       ),
//                                     ),
//                                     SizedBox(width: 12.w),
//                                     Expanded(
//                                       child: _StatCard(
//                                         icon: Icons.cancel_rounded,
//                                         title: AppStrings.rejected,
//                                         value: '$rejectedCount',
//                                         color: AppColors.error,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           );
//                         },
//                       ),

//                       SizedBox(height: 24.h),

//                       // Account Info Section - أبسط
//                       Container(
//                         margin: EdgeInsets.symmetric(horizontal: 16.w),
//                         decoration: BoxDecoration(
//                           color: Theme.of(context).cardColor,
//                           borderRadius: BorderRadius.circular(16.r),
//                           border: Border.all(
//                             color: AppColors.border.withOpacity(0.2),
//                             width: 1,
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: EdgeInsets.all(16.w),
//                               child: Row(
//                                 children: [
//                                   Icon(
//                                     Icons.person_outline,
//                                     color: AppColors.primary,
//                                     size: 20.sp,
//                                   ),
//                                   SizedBox(width: 8.w),
//                                   Text(
//                                     AppStrings.accountInfo,
//                                     style: TextStyle(
//                                       fontSize: 16.sp,
//                                       fontWeight: FontWeight.w700,
//                                       color: Theme.of(context).textTheme.bodyLarge!.color,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Divider(height: 0, thickness: 0.5, color: AppColors.border.withOpacity(0.2)),
//                             _InfoTile(
//                               icon: Icons.person_outline,
//                               title: AppStrings.fullName,
//                               value: user.fullName,
//                             ),
//                             Divider(height: 0, thickness: 0.5, color: AppColors.border.withOpacity(0.2)),
//                             _InfoTile(
//                               icon: Icons.email_outlined,
//                               title: AppStrings.email,
//                               value: user.email,
//                             ),
//                             Divider(height: 0, thickness: 0.5, color: AppColors.border.withOpacity(0.2)),
//                             _InfoTile(
//                               icon: Icons.phone_outlined,
//                               title: AppStrings.phoneNumber,
//                               value: user.phoneNumber,
//                             ),
//                           ],
//                         ),
//                       ),

//                       SizedBox(height: 20.h),

//                       // Settings Section - أبسط
//                       Container(
//                         margin: EdgeInsets.symmetric(horizontal: 16.w),
//                         decoration: BoxDecoration(
//                           color: Theme.of(context).cardColor,
//                           borderRadius: BorderRadius.circular(16.r),
//                           border: Border.all(
//                             color: AppColors.border.withOpacity(0.2),
//                             width: 1,
//                           ),
//                         ),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Padding(
//                               padding: EdgeInsets.all(16.w),
//                               child: Row(
//                                 children: [
//                                   Icon(
//                                     Icons.settings_outlined,
//                                     color: AppColors.primary,
//                                     size: 20.sp,
//                                   ),
//                                   SizedBox(width: 8.w),
//                                   Text(
//                                     AppStrings.settings,
//                                     style: TextStyle(
//                                       fontSize: 16.sp,
//                                       fontWeight: FontWeight.w700,
//                                       color: Theme.of(context).textTheme.bodyLarge!.color,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                             Divider(height: 0, thickness: 0.5, color: AppColors.border.withOpacity(0.2)),
//                             BlocBuilder<ThemeCubit, ThemeMode>(
//                               builder: (context, themeMode) {
//                                 return _SettingsTile(
//                                   icon: themeMode == ThemeMode.dark
//                                       ? Icons.dark_mode_rounded
//                                       : Icons.light_mode_rounded,
//                                   title: AppStrings.theme,
//                                   subtitle: themeMode == ThemeMode.dark
//                                       ? AppStrings.darkMode
//                                       : AppStrings.lightMode,
//                                   trailing: Switch(
//                                     value: themeMode == ThemeMode.dark,
//                                     onChanged: (_) {
//                                       context.read<ThemeCubit>().toggleTheme();
//                                     },
//                                     activeColor: AppColors.primary,
//                                   ),
//                                 );
//                               },
//                             ),
//                             Divider(height: 0, thickness: 0.5, color: AppColors.border.withOpacity(0.2)),
//                             _SettingsTile(
//                               icon: Icons.info_outline,
//                               title: 'الإصدار',
//                               subtitle: '1.0.0',
//                             ),
//                           ],
//                         ),
//                       ),

//                       SizedBox(height: 24.h),

//                       // Logout Button - أبسط
//                       Padding(
//                         padding: EdgeInsets.symmetric(horizontal: 16.w),
//                         child: SizedBox(
//                           width: double.infinity,
//                           height: 60.h,
//                           child: ElevatedButton.icon(
//                             onPressed: _showLogoutDialog,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: AppColors.error.withOpacity(0.1),
//                               foregroundColor: AppColors.error,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(12.r),
//                               ),
//                               side: BorderSide(
//                                 color: AppColors.error.withOpacity(0.2),
//                                 width: 1,
//                               ),
//                             ),
//                             icon: Icon(Icons.logout_rounded, size: 20.sp),
//                             label: Text(
//                               AppStrings.logout,
//                               style: TextStyle(
//                                 fontSize: 15.sp,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ),

//                       SizedBox(height: 30.h),
//                     ],
//                   ),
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
//       padding: EdgeInsets.all(12.w),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(12.r),
//         border: Border.all(
//           color: color.withOpacity(0.2),
//           width: 1,
//         ),
//       ),
//       child: Column(
//         children: [
//           Container(
//             width: 36.w,
//             height: 36.w,
//             decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: color.withOpacity(0.15),
//             ),
//             child: Icon(
//               icon,
//               color: color,
//               size: 18.sp,
//             ),
//           ),
//           SizedBox(height: 8.h),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 20.sp,
//               fontWeight: FontWeight.w700,
//               color: color,
//             ),
//           ),
//           SizedBox(height: 2.h),
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 11.sp,
//               color: color.withOpacity(0.9),
//               fontWeight: FontWeight.w500,
//             ),
//             textAlign: TextAlign.center,
//           ),
//         ],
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
//     return ListTile(
//       contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//       leading: Container(
//         width: 36.w,
//         height: 36.w,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: AppColors.primary.withOpacity(0.1),
//         ),
//         child: Icon(
//           icon,
//           color: AppColors.primary,
//           size: 18.sp,
//         ),
//       ),
//       title: Text(
//         value,
//         style: TextStyle(
//           fontSize: 14.sp,
//           fontWeight: FontWeight.w600,
//           color: Theme.of(context).textTheme.bodyLarge!.color,
//         ),
//       ),
//       subtitle: Padding(
//         padding: EdgeInsets.only(top: 2.h),
//         child: Text(
//           title,
//           style: TextStyle(
//             fontSize: 11.sp,
//             color: AppColors.textSecondary,
//           ),
//         ),
//       ),
//       trailing: Icon(
//         Icons.chevron_left_rounded,
//         color: AppColors.textSecondary.withOpacity(0.4),
//         size: 20.sp,
//       ),
//     );
//   }
// }

// class _SettingsTile extends StatelessWidget {
//   final IconData icon;
//   final String title;
//   final String? subtitle;
//   final Widget? trailing;

//   const _SettingsTile({
//     required this.icon,
//     required this.title,
//     this.subtitle,
//     this.trailing,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ListTile(
//       contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//       leading: Container(
//         width: 36.w,
//         height: 36.w,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: AppColors.primary.withOpacity(0.1),
//         ),
//         child: Icon(
//           icon,
//           color: AppColors.primary,
//           size: 18.sp,
//         ),
//       ),
//       title: Text(
//         title,
//         style: TextStyle(
//           fontSize: 14.sp,
//           fontWeight: FontWeight.w600,
//           color: Theme.of(context).textTheme.bodyLarge!.color,
//         ),
//       ),
//       subtitle: subtitle != null
//           ? Padding(
//               padding: EdgeInsets.only(top: 2.h),
//               child: Text(
//                 subtitle!,
//                 style: TextStyle(
//                   fontSize: 11.sp,
//                   color: AppColors.textSecondary,
//                 ),
//               ),
//             )
//           : null,
//       trailing: trailing,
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
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<BookingCubit>().getUserBookings();
      }
    });
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            borderRadius: BorderRadius.circular(20.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 25,
                spreadRadius: -5,
              ),
            ],
          ),
          padding: EdgeInsets.all(24.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 60.w,
                height: 60.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: LinearGradient(
                    colors: [AppColors.error, AppColors.error.withValues(alpha: 0.8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.error.withValues(alpha: 0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.logout_rounded,
                  color: Colors.white,
                  size: 28.sp,
                ),
              ),
              SizedBox(height: 20.h),
              Text(
                AppStrings.logout,
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w800,
                  color: Theme.of(context).textTheme.bodyLarge!.color,
                  letterSpacing: 0.5,
                ),
              ),
              SizedBox(height: 10.h),
              Text(
                AppStrings.logoutConfirm,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
              ),
              SizedBox(height: 28.h),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 52.h,
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(dialogContext),
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          side: BorderSide(
                            color: AppColors.border.withValues(alpha: 0.4),
                            width: 1.2,
                          ),
                        ),
                        child: Text(
                          AppStrings.no,
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            fontSize: 15.sp,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.error,
                            AppColors.error.withValues(alpha: 0.8),
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.error.withValues(alpha: 0.3),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(dialogContext);
                          context.read<AuthCubit>().logout();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.transparent,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          elevation: 0,
                          shadowColor: Colors.transparent,
                          padding: EdgeInsets.zero,
                        ),
                        child: SizedBox(
                          height: 52.h,
                          child: const Center(
                            child: Text(
                              AppStrings.yes, // ← was missing const
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                fontSize: 15, // removed .sp → better consistency
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, authState) {
          if (authState is AuthUnauthenticated) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginPage()),
              (route) => false,
            );
          }
        },
        builder: (context, authState) {
          if (authState is! AuthAuthenticated) {
            return const Center(
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: AppColors.primary,
              ),
            );
          }

          final user = authState.user;

          return CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              // ─── Modern SliverAppBar ───────────────────────────────────────
              SliverAppBar(
                expandedHeight: 160.h, // ← smaller than before
                floating: false,
                pinned: true,
                backgroundColor: Colors.transparent,
                elevation: 0,
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          AppColors.primary,
                          AppColors.primaryDark,
                        ],
                      ),
                    ),
                    child: SafeArea(
                      child: Stack(
                        children: [
                          // Decorative circles
                          Positioned(
                            top: 16.h,
                            right: 24.w,
                            child: _decorativeCircle(80.w, 0.12),
                          ),
                          Positioned(
                            bottom: 40.h,
                            left: 32.w,
                            child: _decorativeCircle(60.w, 0.08),
                          ),

                          // Center content
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Flexible(
                                  child: Container(
                                    width: 88.w,
                                    height: 88.w,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white,
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha:  0.25),
                                          blurRadius: 16,
                                          offset: const Offset(0, 6),
                                        ),
                                      ],
                                    ),
                                    child: ClipOval(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: AppColors.primaryGradient,
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            user.fullName.isNotEmpty
                                                ? user.fullName[0].toUpperCase()
                                                : 'U',
                                            style: TextStyle(
                                              fontSize: 38.sp,
                                              fontWeight: FontWeight.w900,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(height: 12.h),
                                Flexible(
                                  child: Text(
                                    user.fullName,
                                    style: TextStyle(
                                      fontSize: 20.sp,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Flexible(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 14.w,
                                      vertical: 4.h,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white.withValues(alpha:  0.18),
                                      borderRadius: BorderRadius.circular(20.r),
                                    ),
                                    child: Text(
                                      user.email,
                                      style: TextStyle(
                                        fontSize: 13.sp,
                                        color: Colors.white.withValues(alpha: 0.9),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),

              // ─── Main Content ──────────────────────────────────────────────
              SliverToBoxAdapter(
                child: Container(
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.backgroundDark : Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(height: 24.h),

                      // ─── Statistics ─── (smaller + no overflow)
                      BlocBuilder<BookingCubit, BookingState>(
                        builder: (context, bookingState) {
                          List<BookingEntity> bookings = [];
                          if (bookingState is BookingListLoaded) {
                            bookings = bookingState.bookings;
                          }

                          final pending = bookings.where((b) => b.status == BookingStatus.pending).length;
                          final approved = bookings.where((b) => b.status == BookingStatus.approved).length;
                          final rejected = bookings.where((b) => b.status == BookingStatus.rejected).length;

                          return Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Row(
                                  children: [
                                    Expanded(child: _StatCard(
                                      icon: Icons.calendar_today_rounded,
                                      title: AppStrings.totalBookings,
                                      value: '${bookings.length}',
                                      color: AppColors.primary,
                                    )),
                                    SizedBox(width: 10.w),
                                    Expanded(child: _StatCard(
                                      icon: Icons.pending_actions_rounded,
                                      title: AppStrings.pending,
                                      value: '$pending',
                                      color: AppColors.pending,
                                    )),
                                  ],
                                ),
                                SizedBox(height: 10.h),
                                Row(
                                  children: [
                                    Expanded(child: _StatCard(
                                      icon: Icons.check_circle_rounded,
                                      title: AppStrings.approved,
                                      value: '$approved',
                                      color: AppColors.approved,
                                    )),
                                    SizedBox(width: 10.w),
                                    Expanded(child: _StatCard(
                                      icon: Icons.cancel_rounded,
                                      title: AppStrings.rejected,
                                      value: '$rejected',
                                      color: AppColors.error,
                                    )),
                                  ],
                                ),
                              ],
                            ),
                          );
                        },
                      ),

                      SizedBox(height: 28.h),

                      _buildSectionCard(
                        title: AppStrings.accountInfo,
                        icon: Icons.person_outline,
                        children: [
                          _InfoTile(icon: Icons.person_outline, title: AppStrings.fullName, value: user.fullName),
                          const Divider(height: 1, indent: 60),
                          _InfoTile(icon: Icons.email_outlined, title: AppStrings.email, value: user.email),
                          const Divider(height: 1, indent: 60),
                          _InfoTile(icon: Icons.phone_outlined, title: AppStrings.phoneNumber, value: user.phoneNumber),
                        ],
                      ),

                      SizedBox(height: 20.h),

                      
                      _buildSectionCard(
                        title: AppStrings.settings,
                        icon: Icons.settings_outlined,
                        children: [
                          BlocBuilder<ThemeCubit, ThemeMode>(
                            builder: (context, themeMode) {
                              return _SettingsTile(
                                icon: themeMode == ThemeMode.dark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                                title: AppStrings.theme,
                                subtitle: themeMode == ThemeMode.dark ? AppStrings.darkMode : AppStrings.lightMode,
                                trailing: Switch(
                                  value: themeMode == ThemeMode.dark,
                                  onChanged: (_) => context.read<ThemeCubit>().toggleTheme(),
                                  activeThumbColor: AppColors.primary,
                                ),
                              );
                            },
                          ),
                          const Divider(height: 1, indent: 60),
                       
                        ],
                      ),

                      SizedBox(height: 32.h),

                      // Logout button
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: SizedBox(
                          width: double.infinity,
                          height: 60.h,
                          child: ElevatedButton.icon(
                            onPressed: _showLogoutDialog,
                            icon: const Icon(Icons.logout_rounded, size: 20),
                            label: Text(
                              AppStrings.logout,
                              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: AppColors.error.withValues( alpha: .12),
                              foregroundColor: AppColors.error,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.r)),
                            ),
                          ),
                        ),
                      ),

                      SizedBox(height: 40.h),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _decorativeCircle(double size, double opacity) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white.withOpacity(opacity),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.border.withValues(alpha: 0.15), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha:  0.04),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
            child: Row(
              children: [
                Icon(icon, color: AppColors.primary, size: 20.sp),
                SizedBox(width: 10.w),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16.5.sp,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
              ],
            ),
          ),
          ...children,
        ],
      ),
    );
  }
}

// ─── Smaller & Cleaner Stat Card ────────────────────────────────────────────────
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
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha:  0.09),
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: color.withValues(alpha: 0.22), width: 1),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha:  0.18),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20.sp),
          ),
          SizedBox(height: 8.h),
          Text(
            value,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
          SizedBox(height: 2.h),
          Text(
            title,
            style: TextStyle(
              fontSize: 11.5.sp,
              color: color.withValues(alpha: 0.85),
              fontWeight: FontWeight.w600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

// InfoTile & SettingsTile stay almost the same — just minor spacing tweaks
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
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.primary, size: 20.sp),
      ),
      title: Text(
        value,
        style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600),
      ),
      subtitle: Text(
        title,
        style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
      ),
      trailing: Icon(
        Icons.chevron_left_rounded,
        size: 20.sp,
        color: AppColors.textSecondary.withValues(alpha: 0.5),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
      leading: Container(
        padding: EdgeInsets.all(8.w),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha:  0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: AppColors.primary, size: 20.sp),
      ),
      title: Text(title, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.w600)),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
            )
          : null,
      trailing: trailing,
    );
  }
}