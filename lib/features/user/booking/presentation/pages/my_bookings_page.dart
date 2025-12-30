
// import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import '../../../../../core/constants/app_strings.dart';
// import '../../../../../core/theme/app_colors.dart';
// import '../../../../../core/widgets/empty_state_widget.dart';
// import '../../../../../core/widgets/loading_widget.dart';

// import '../cubit/booking_cubit.dart';
// import '../cubit/booking_state.dart';
// import 'create_booking_page.dart';
// import 'edit_booking_page.dart';

// class MyBookingsPage extends StatefulWidget {
//   const MyBookingsPage({super.key});

//   @override
//   State<MyBookingsPage> createState() => _MyBookingsPageState();
// }

// class _MyBookingsPageState extends State<MyBookingsPage> {
//   final ScrollController _scrollController = ScrollController();
//   bool _showScrollToTop = false;

//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (mounted) {
//         _loadBookings();
//       }
//     });

//     _scrollController.addListener(_onScroll);
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     super.dispose();
//   }

//   void _onScroll() {
//     // Show scroll to top button
//     if (_scrollController.offset > 400 && !_showScrollToTop) {
//       setState(() => _showScrollToTop = true);
//     } else if (_scrollController.offset <= 400 && _showScrollToTop) {
//       setState(() => _showScrollToTop = false);
//     }

//     // Load more when reaching 85% of scroll
//     if (_scrollController.position.pixels >=
//         _scrollController.position.maxScrollExtent * 0.85) {
//       final state = context.read<BookingCubit>().state;
//       if (state is BookingListLoaded &&
//           state.hasMoreData &&
//           !state.isLoadingMore) {
//         context.read<BookingCubit>().loadMoreBookings();
//       }
//     }
//   }

//   void _scrollToTop() {
//     _scrollController.animateTo(
//       0,
//       duration: const Duration(milliseconds: 500),
//       curve: Curves.easeOutCubic,
//     );
//   }

//   void _loadBookings() {
//     context.read<BookingCubit>().getUserBookings();
//   }

//   Future<void> _refreshBookings() async {
//     await context.read<BookingCubit>().getUserBookings(isRefresh: true);
//   }

//   void _navigateToCreateBooking() async {
//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => BlocProvider.value(
//           value: context.read<BookingCubit>(),
//           child: const CreateBookingPage(),
//         ),
//       ),
//     );

//     if (result == true && mounted) {
//       _loadBookings();
//     }
//   }

//   void _navigateToEditBooking(BookingEntity booking) async {
//     if (booking.status != BookingStatus.pending) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: const Text(AppStrings.cannotEditBooking),
//           backgroundColor: AppColors.errorDark,
//           behavior: SnackBarBehavior.floating,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(12.r),
//           ),
//         ),
//       );
//       return;
//     }

//     final result = await Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => BlocProvider.value(
//           value: context.read<BookingCubit>(),
//           child: EditBookingPage(booking: booking),
//         ),
//       ),
//     );

//     if (result == true && mounted) {
//       _loadBookings();
//     }
//   }

//   Color _getStatusColor(BookingStatus status) {
//     switch (status) {
//       case BookingStatus.pending:
//         return AppColors.pending;
//       case BookingStatus.approved:
//         return AppColors.approved;
//       case BookingStatus.rejected:
//         return AppColors.rejected;
//     }
//   }

//   Color _getStatusBackgroundColor(BookingStatus status) {
//     switch (status) {
//       case BookingStatus.pending:
//         return AppColors.pendingLight;
//       case BookingStatus.approved:
//         return AppColors.approvedLight;
//       case BookingStatus.rejected:
//         return AppColors.rejectedLight;
//     }
//   }

//   String _getStatusText(BookingStatus status) {
//     switch (status) {
//       case BookingStatus.pending:
//         return AppStrings.pending;
//       case BookingStatus.approved:
//         return AppStrings.approved;
//       case BookingStatus.rejected:
//         return AppStrings.rejected;
//     }
//   }

//   IconData _getStatusIcon(BookingStatus status) {
//     switch (status) {
//       case BookingStatus.pending:
//         return Icons.schedule_rounded;
//       case BookingStatus.approved:
//         return Icons.check_circle_rounded;
//       case BookingStatus.rejected:
//         return Icons.cancel_rounded;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Scaffold(
//       appBar: AppBar(
//         title: Row(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             Container(
//               padding: EdgeInsets.all(8.w),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(colors: AppColors.primaryGradient),
//                 borderRadius: BorderRadius.circular(10.r),
//               ),
//               child: Icon(
//                 Icons.event_note_rounded,
//                 color: AppColors.white,
//                 size: 20.sp,
//               ),
//             ),
//             SizedBox(width: 10.w),
//             const Text(AppStrings.myBookings),
//           ],
//         ),
//         automaticallyImplyLeading: false,
//         actions: [
//           Container(
//             margin: EdgeInsets.only(left: 8.w),
//             decoration: BoxDecoration(
//               color: isDark ? AppColors.cardDark : AppColors.primarySoft,
//               borderRadius: BorderRadius.circular(12.r),
//             ),
//             child: IconButton(
//               icon: Icon(Icons.refresh_rounded, color: AppColors.primary),
//               onPressed: _refreshBookings,
//             ),
//           ),
//           SizedBox(width: 16.w),
//         ],
//       ),
//       body: BlocConsumer<BookingCubit, BookingState>(
//         listenWhen: (previous, current) {
//           if (current is BookingError && previous is BookingListLoaded) {
//             return false;
//           }
//           return true;
//         },
//         listener: (context, state) {
//           if (!mounted) return;

//           if (state is BookingError) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: Text(state.message),
//                 backgroundColor: AppColors.errorDark,
//                 behavior: SnackBarBehavior.floating,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12.r),
//                 ),
//               ),
//             );
//           } else if (state is BookingDeleteSuccess) {
//             ScaffoldMessenger.of(context).showSnackBar(
//               SnackBar(
//                 content: const Text(AppStrings.bookingDeletedSuccess),
//                 backgroundColor: AppColors.success,
//                 behavior: SnackBarBehavior.floating,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12.r),
//                 ),
//               ),
//             );
//             _loadBookings();
//           }
//         },
//         buildWhen: (previous, current) {
//           if (current is BookingError && previous is BookingListLoaded) {
//             return false;
//           }
//           return true;
//         },
//         builder: (context, state) {
//           if (state is BookingLoading) {
//             return const LoadingWidget();
//           }

//           if (state is BookingEmpty) {
//             return EmptyStateWidget(
//               icon: Icons.event_busy_rounded,
//               title: AppStrings.noBookingsYet,
//               description: AppStrings.noBookingsDescription,
//               actionText: AppStrings.createBooking,
//               onAction: _navigateToCreateBooking,
//             );
//           }

//           if (state is BookingListLoaded) {
//             return Stack(
//               children: [
//                 RefreshIndicator(
//                   onRefresh: _refreshBookings,
//                   color: AppColors.primary,
//                   backgroundColor: Theme.of(context).scaffoldBackgroundColor,
//                   child: CustomScrollView(
//                     controller: _scrollController,
//                     physics: const AlwaysScrollableScrollPhysics(),
//                     slivers: [
//                       // Bookings List
//                       SliverPadding(
//                         padding: EdgeInsets.all(16.w),
//                         sliver: SliverList(
//                           delegate: SliverChildBuilderDelegate(
//                             (context, index) {
//                               final booking = state.bookings[index];
//                               return Padding(
//                                 padding: EdgeInsets.only(bottom: 16.h),
//                                 child: _BookingCard(
//                                   booking: booking,
//                                   statusColor: _getStatusColor(booking.status),
//                                   statusBackgroundColor:
//                                       _getStatusBackgroundColor(booking.status),
//                                   statusText: _getStatusText(booking.status),
//                                   statusIcon: _getStatusIcon(booking.status),
//                                   onEdit: () => _navigateToEditBooking(booking),
//                                 ),
//                               );
//                             },
//                             childCount: state.bookings.length,
//                           ),
//                         ),
//                       ),

//                       // Loading More Indicator
//                       if (state.isLoadingMore)
//                         SliverToBoxAdapter(
//                           child: Padding(
//                             padding: EdgeInsets.symmetric(vertical: 20.h),
//                             child: Center(
//                               child: SizedBox(
//                                 width: 28.w,
//                                 height: 28.h,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 3,
//                                   valueColor: AlwaysStoppedAnimation<Color>(
//                                     AppColors.primary,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),

//                       // Footer
//                       if (!state.isLoadingMore)
//                         SliverToBoxAdapter(
//                           child: _PaginationFooter(
//                             hasMoreData: state.hasMoreData,
//                             currentPage: state.currentPage,
//                             totalPages: state.totalPages,
//                             totalCount: state.totalCount,
//                             loadedCount: state.bookings.length,
//                           ),
//                         ),

//                       // Bottom Padding
//                       SliverPadding(padding: EdgeInsets.only(bottom: 80.h)),
//                     ],
//                   ),
//                 ),

//                 // Scroll to Top Button
//                 if (_showScrollToTop)
//                   Positioned(
//                     left: 16.w,
//                     bottom: 90.h,
//                     child: _ScrollToTopButton(onTap: _scrollToTop),
//                   ),
//               ],
//             );
//           }

//           return const Center(child: Text('لا توجد بيانات'));
//         },
//       ),
//       floatingActionButton: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(colors: AppColors.primaryGradient),
//           borderRadius: BorderRadius.circular(16.r),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.primary.withValues(alpha: 0.3),
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: FloatingActionButton.extended(
//           onPressed: _navigateToCreateBooking,
//           backgroundColor: Colors.transparent,
//           elevation: 0,
//           icon: const Icon(Icons.add_rounded, color: AppColors.white),
//           label: Text(
//             'حجز جديد',
//             style: TextStyle(
//               color: AppColors.white,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════════════════════
// // 🎨 ENHANCED BOOKING CARD
// // ═══════════════════════════════════════════════════════════════════════════
// class _BookingCard extends StatelessWidget {
//   final BookingEntity booking;
//   final Color statusColor;
//   final Color statusBackgroundColor;
//   final String statusText;
//   final IconData statusIcon;
//   final VoidCallback onEdit;

//   const _BookingCard({
//     required this.booking,
//     required this.statusColor,
//     required this.statusBackgroundColor,
//     required this.statusText,
//     required this.statusIcon,
//     required this.onEdit,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Container(
//       decoration: BoxDecoration(
//         color: isDark ? AppColors.cardDark : AppColors.white,
//         borderRadius: BorderRadius.circular(20.r),
//         border: Border.all(
//           color: isDark
//               ? AppColors.borderDark.withValues(alpha: 0.3)
//               : AppColors.border.withValues(alpha: 0.5),
//           width: 1.5,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: isDark
//                 ? Colors.black.withValues(alpha: 0.4)
//                 : AppColors.shadow.withValues(alpha: 0.08),
//             blurRadius: isDark ? 8 : 20,
//             offset: Offset(0, isDark ? 3 : 8),
//             spreadRadius: isDark ? 0 : -2,
//           ),
//         ],
//       ),
//       child: Column(
//         children: [
//           // ═══════════════════════════════════════════════════════════════
//           // 🎯 STATUS HEADER - With Gradient Background
//           // ═══════════════════════════════════════════════════════════════
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   statusBackgroundColor.withValues(alpha: isDark ? 0.15 : 0.25),
//                   statusBackgroundColor.withValues(alpha: isDark ? 0.08 : 0.12),
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.only(
//                 topLeft: Radius.circular(18.5.r),
//                 topRight: Radius.circular(18.5.r),
//               ),
//             ),
//             child: Row(
//               children: [
//                 // Status Icon with Premium Glow
//                 Container(
//                   padding: EdgeInsets.all(12.w),
//                   decoration: BoxDecoration(
//                     color: statusColor.withValues(alpha: 0.12),
//                     borderRadius: BorderRadius.circular(14.r),
//                     border: Border.all(
//                       color: statusColor.withValues(alpha: 0.25),
//                       width: 1.5,
//                     ),
//                     boxShadow: [
//                       BoxShadow(
//                         color: statusColor.withValues(alpha: 0.25),
//                         blurRadius: 12,
//                         offset: const Offset(0, 4),
//                       ),
//                     ],
//                   ),
//                   child: Icon(statusIcon, color: statusColor, size: 24.sp),
//                 ),
//                 SizedBox(width: 16.w),
//                 // Status Info
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         statusText,
//                         style: TextStyle(
//                           color: statusColor,
//                           fontSize: 17.sp,
//                           fontWeight: FontWeight.bold,
//                           letterSpacing: 0.3,
//                           height: 1.2,
//                         ),
//                       ),
//                       SizedBox(height: 4.h),
//                       Row(
//                         children: [
//                           Icon(
//                             Icons.tag_rounded,
//                             size: 14.sp,
//                             color: isDark
//                                 ? AppColors.textSecondaryDark.withValues(alpha: 0.6)
//                                 : AppColors.textSecondary.withValues(alpha: 0.7),
//                           ),
//                           SizedBox(width: 4.w),
//                           Text(
//                             '#${booking.id}',
//                             style: TextStyle(
//                               color: isDark
//                                   ? AppColors.textSecondaryDark
//                                   : AppColors.textSecondary,
//                               fontSize: 13.sp,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//                 // Edit Button
//                 if (booking.status == BookingStatus.pending)
//                   Container(
//                     decoration: BoxDecoration(
//                       gradient: LinearGradient(
//                         colors: [
//                           AppColors.primary,
//                           AppColors.primaryDark,
//                         ],
//                       ),
//                       borderRadius: BorderRadius.circular(12.r),
//                       boxShadow: [
//                         BoxShadow(
//                           color: AppColors.primary.withValues(alpha: 0.3),
//                           blurRadius: 8,
//                           offset: const Offset(0, 3),
//                         ),
//                       ],
//                     ),
//                     child: Material(
//                       color: Colors.transparent,
//                       child: InkWell(
//                         onTap: onEdit,
//                         borderRadius: BorderRadius.circular(12.r),
//                         child: Padding(
//                           padding: EdgeInsets.all(10.w),
//                           child: Icon(
//                             Icons.edit_rounded,
//                             color: Colors.white,
//                             size: 20.sp,
//                           ),
//                         ),
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           ),

//           // ═══════════════════════════════════════════════════════════════
//           // 📋 CONTENT SECTION
//           // ═══════════════════════════════════════════════════════════════
//           Padding(
//             padding: EdgeInsets.all(20.w),
//             child: Column(
//               children: [
//                 // Service Information
//                 Container(
//                   padding: EdgeInsets.all(16.w),
//                   decoration: BoxDecoration(
//                     color: isDark
//                         ? AppColors.primarySoft.withValues(alpha: 0.05)
//                         : AppColors.primarySoft.withValues(alpha: 0.3),
//                     borderRadius: BorderRadius.circular(16.r),
//                     border: Border.all(
//                       color: isDark
//                           ? AppColors.primary.withValues(alpha: 0.1)
//                           : AppColors.primary.withValues(alpha: 0.15),
//                       width: 1,
//                     ),
//                   ),
//                   child: Row(
//                     children: [
//                       Container(
//                         padding: EdgeInsets.all(12.w),
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: AppColors.primaryGradient,
//                           ),
//                           borderRadius: BorderRadius.circular(12.r),
//                         ),
//                         child: Icon(
//                           Icons.business_center_rounded,
//                           size: 22.sp,
//                           color: Colors.white,
//                         ),
//                       ),
//                       SizedBox(width: 14.w),
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               'الخدمة',
//                               style: TextStyle(
//                                 fontSize: 12.sp,
//                                 color: isDark
//                                     ? AppColors.textSecondaryDark
//                                     : AppColors.textSecondary,
//                                 fontWeight: FontWeight.w500,
//                               ),
//                             ),
//                             SizedBox(height: 4.h),
//                             Text(
//                               booking.serviceName,
//                               style: TextStyle(
//                                 fontSize: 16.sp,
//                                 fontWeight: FontWeight.bold,
//                                 color: isDark
//                                     ? AppColors.textPrimaryDark
//                                     : AppColors.textPrimary,
//                                 height: 1.3,
//                               ),
//                               maxLines: 2,
//                               overflow: TextOverflow.ellipsis,
//                             ),
//                             if (booking.servicePrice != null) ...[
//                               SizedBox(height: 8.h),
//                               Container(
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: 12.w,
//                                   vertical: 6.h,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: AppColors.success.withValues(alpha: 0.1),
//                                   borderRadius: BorderRadius.circular(8.r),
//                                   border: Border.all(
//                                     color: AppColors.success.withValues(alpha: 0.3),
//                                     width: 1,
//                                   ),
//                                 ),
//                                 child: Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Icon(
//                                       Icons.payments_rounded,
//                                       size: 16.sp,
//                                       color: AppColors.success,
//                                     ),
//                                     SizedBox(width: 6.w),
//                                     Text(
//                                       '${booking.servicePrice!.toStringAsFixed(2)} ر.س',
//                                       style: TextStyle(
//                                         color: AppColors.success,
//                                         fontWeight: FontWeight.bold,
//                                         fontSize: 14.sp,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),

//                 SizedBox(height: 16.h),

//                 // Elegant Divider
//                 Row(
//                   children: [
//                     Expanded(
//                       child: Container(
//                         height: 1,
//                         decoration: BoxDecoration(
//                           gradient: LinearGradient(
//                             colors: [
//                               Colors.transparent,
//                               isDark
//                                   ? AppColors.borderDark
//                                   : AppColors.border.withValues(alpha: 0.5),
//                               Colors.transparent,
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),

//                 SizedBox(height: 16.h),

//                 // Date & Time Row
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _EnhancedInfoItem(
//                         icon: Icons.event_rounded,
//                         label: 'التاريخ',
//                         value: DateFormat('dd MMM yyyy', 'ar')
//                             .format(booking.bookingDate),
//                         color: AppColors.info,
//                       ),
//                     ),
//                     Container(
//                       width: 1,
//                       height: 60.h,
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [
//                             Colors.transparent,
//                             isDark ? AppColors.borderDark : AppColors.border,
//                             Colors.transparent,
//                           ],
//                           begin: Alignment.topCenter,
//                           end: Alignment.bottomCenter,
//                         ),
//                       ),
//                     ),
//                     Expanded(
//                       child: _EnhancedInfoItem(
//                         icon: Icons.schedule_rounded,
//                         label: 'الوقت',
//                         value: DateFormat('hh:mm a', 'ar')
//                             .format(booking.bookingDate),
//                         color: AppColors.secondary,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════════════════════
// // 🎯 ENHANCED INFO ITEM
// // ═══════════════════════════════════════════════════════════════════════════
// class _EnhancedInfoItem extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final String value;
//   final Color color;

//   const _EnhancedInfoItem({
//     required this.icon,
//     required this.label,
//     required this.value,
//     required this.color,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Container(
//       padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 12.w),
//       child: Column(
//         children: [
//           Container(
//             padding: EdgeInsets.all(10.w),
//             decoration: BoxDecoration(
//               color: color.withValues(alpha: 0.1),
//               borderRadius: BorderRadius.circular(12.r),
//               border: Border.all(
//                 color: color.withValues(alpha: 0.2),
//                 width: 1,
//               ),
//             ),
//             child: Icon(icon, size: 22.sp, color: color),
//           ),
//           SizedBox(height: 10.h),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 11.sp,
//               color: isDark
//                   ? AppColors.textSecondaryDark
//                   : AppColors.textSecondary,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//           SizedBox(height: 4.h),
//           Text(
//             value,
//             textAlign: TextAlign.center,
//             style: TextStyle(
//               fontSize: 14.sp,
//               color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
//               fontWeight: FontWeight.bold,
//               height: 1.3,
//             ),
//             maxLines: 2,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════════════════════
// // 📄 PAGINATION FOOTER
// // ═══════════════════════════════════════════════════════════════════════════
// class _PaginationFooter extends StatelessWidget {
//   final bool hasMoreData;
//   final int currentPage;
//   final int totalPages;
//   final int totalCount;
//   final int loadedCount;

//   const _PaginationFooter({
//     required this.hasMoreData,
//     required this.currentPage,
//     required this.totalPages,
//     required this.totalCount,
//     required this.loadedCount,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//       padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: hasMoreData
//               ? [
//                   AppColors.primary.withValues(alpha: isDark ? 0.08 : 0.05),
//                   AppColors.primaryDark.withValues(alpha: isDark ? 0.05 : 0.03),
//                 ]
//               : [
//                   AppColors.success.withValues(alpha: isDark ? 0.08 : 0.05),
//                   AppColors.success.withValues(alpha: isDark ? 0.05 : 0.03),
//                 ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(16.r),
//         border: Border.all(
//           color: hasMoreData
//               ? AppColors.primary.withValues(alpha: 0.15)
//               : AppColors.success.withValues(alpha: 0.15),
//           width: 1,
//         ),
//       ),
//       child: Column(
//         children: [
//           // Icon
//           Container(
//             padding: EdgeInsets.all(12.w),
//             decoration: BoxDecoration(
//               color: hasMoreData
//                   ? AppColors.primary.withValues(alpha: 0.1)
//                   : AppColors.success.withValues(alpha: 0.1),
//               shape: BoxShape.circle,
//               border: Border.all(
//                 color: hasMoreData
//                     ? AppColors.primary.withValues(alpha: 0.2)
//                     : AppColors.success.withValues(alpha: 0.2),
//                 width: 2,
//               ),
//             ),
//             child: Icon(
//               hasMoreData
//                   ? Icons.arrow_downward_rounded
//                   : Icons.check_circle_outline_rounded,
//               color: hasMoreData ? AppColors.primary : AppColors.success,
//               size: 24.sp,
//             ),
//           ),
//           SizedBox(height: 12.h),
//           // Text
//           Text(
//             hasMoreData
//                 ? 'اسحب لأسفل لتحميل المزيد'
//                 : 'تم عرض جميع الحجوزات',
//             style: TextStyle(
//               fontSize: 15.sp,
//               fontWeight: FontWeight.bold,
//               color: hasMoreData ? AppColors.primary : AppColors.success,
//             ),
//           ),
//           SizedBox(height: 8.h),
//           // Stats
//           Container(
//             padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
//             decoration: BoxDecoration(
//               color: isDark
//                   ? Colors.white.withValues(alpha: 0.05)
//                   : Colors.black.withValues(alpha: 0.03),
//               borderRadius: BorderRadius.circular(10.r),
//             ),
//             child: Row(
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 Text(
//                   'عرض $loadedCount من $totalCount',
//                   style: TextStyle(
//                     fontSize: 13.sp,
//                     color: isDark
//                         ? AppColors.textSecondaryDark
//                         : AppColors.textSecondary,
//                     fontWeight: FontWeight.w600,
//                   ),
//                 ),
//                 if (hasMoreData) ...[
//                   SizedBox(width: 8.w),
//                   Container(
//                     width: 4.w,
//                     height: 4.w,
//                     decoration: BoxDecoration(
//                       color: isDark
//                           ? AppColors.textSecondaryDark
//                           : AppColors.textSecondary,
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                   SizedBox(width: 8.w),
//                   Text(
//                     'صفحة $currentPage من $totalPages',
//                     style: TextStyle(
//                       fontSize: 13.sp,
//                       color: isDark
//                           ? AppColors.textSecondaryDark
//                           : AppColors.textSecondary,
//                       fontWeight: FontWeight.w600,
//                     ),
//                   ),
//                 ],
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════════════════════
// // 🚀 SCROLL TO TOP BUTTON
// // ═══════════════════════════════════════════════════════════════════════════
// class _ScrollToTopButton extends StatefulWidget {
//   final VoidCallback onTap;

//   const _ScrollToTopButton({required this.onTap});

//   @override
//   State<_ScrollToTopButton> createState() => _ScrollToTopButtonState();
// }

// class _ScrollToTopButtonState extends State<_ScrollToTopButton>
//     with SingleTickerProviderStateMixin {
//   late AnimationController _controller;
//   late Animation<double> _scaleAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _controller = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 200),
//     );
//     _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
//     );
//     _controller.forward();
//   }

//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ScaleTransition(
//       scale: _scaleAnimation,
//       child: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             colors: AppColors.primaryGradient,
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           borderRadius: BorderRadius.circular(16.r),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.primary.withValues(alpha: 0.4),
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Material(
//           color: Colors.transparent,
//           child: InkWell(
//             onTap: widget.onTap,
//             borderRadius: BorderRadius.circular(16.r),
//             child: Padding(
//               padding: EdgeInsets.all(14.w),
//               child: Icon(
//                 Icons.arrow_upward_rounded,
//                 color: Colors.white,
//                 size: 24.sp,
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
// lib/features/user/booking/presentation/pages/my_bookings_page.dart

import 'dart:async';

import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/network/network_info.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/empty_state_widget.dart';
import '../../../../../core/widgets/loading_widget.dart';
import '../../../../../core/routes/app_routes.dart';
import '../../../../../core/widgets/notification_badge.dart';
import '../../../notifications/presentation/cubit/notification_cubit.dart';
import '../../../notifications/presentation/cubit/notification_state.dart';
import '../cubit/booking_cubit.dart';
import '../cubit/booking_state.dart';
import '../widgets/pagination_widget.dart'; // الويدجت الجديد
import 'create_booking_page.dart';
import 'edit_booking_page.dart';

class MyBookingsPage extends StatefulWidget {
  const MyBookingsPage({super.key});
  @override
  State<MyBookingsPage> createState() => _MyBookingsPageState();
}
class _MyBookingsPageState extends State<MyBookingsPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool _showScrollToTop = false;
  String _searchQuery = '';
  String _sortBy = 'date'; // 'date', 'status'
  bool _sortAscending = false;
  BookingStatus? _statusFilter; // null means all statuses
  bool _isOffline = false;
  StreamSubscription<bool>? _networkSubscription;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _loadBookings();
        // Load notifications to show badge count
        context.read<NotificationCubit>().loadNotifications();
      }
    });
    _scrollController.addListener(_onScroll);
    _networkSubscription =
        NetworkInfo.instance.onStatusChange.listen((connected) {
      if (!mounted) return;
      setState(() {
        _isOffline = !connected;
      });
    });
  }
  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
     _networkSubscription?.cancel();
    super.dispose();
  }

  void _onScroll() {
    // بس نعرض زرار الصعود لفوق
    if (_scrollController.offset > 400 && !_showScrollToTop) {
      setState(() => _showScrollToTop = true);
    } else if (_scrollController.offset <= 400 && _showScrollToTop) {
      setState(() => _showScrollToTop = false);
    }
    
    // شيلنا الـ auto-load، دلوقتي المستخدم يختار الصفحة بنفسه
  }

  void _scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
    );
  }

  // تحميل الحجوزات بتاعة صفحة معينة
  void _loadPage(int page) {
    context.read<BookingCubit>().loadPage(page);
    _scrollToTop(); // نرجع فوق لما نغير الصفحة
  }

  void _loadBookings() {
    context.read<BookingCubit>().getUserBookings();
  }

  Future<void> _refreshBookings() async {
    await context.read<BookingCubit>().getUserBookings(isRefresh: true);
  }

  void _navigateToCreateBooking() async {
    if (_isOffline) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(AppStrings.checkInternet),
          backgroundColor: AppColors.errorDark,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );
      return;
    }
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<BookingCubit>(),
          child: const CreateBookingPage(),
        ),
      ),
    );

    if (result == true && mounted) {
      _loadBookings();
    }
  }

  void _navigateToEditBooking(BookingEntity booking) async {
    if (_isOffline) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(AppStrings.checkInternet),
          backgroundColor: AppColors.errorDark,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );
      return;
    }

    if (booking.status != BookingStatus.pending) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text(AppStrings.cannotEditBooking),
          backgroundColor: AppColors.errorDark,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
      );
      return;
    }

    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<BookingCubit>(),
          child: EditBookingPage(booking: booking),
        ),
      ),
    );

    if (result == true && mounted) {
      _loadBookings();
    }
  }

  Color _getStatusColor(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return AppColors.pending;
      case BookingStatus.approved:
        return AppColors.approved;
      case BookingStatus.rejected:
        return AppColors.rejected;
    }
  }

  Color _getStatusBackgroundColor(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return AppColors.pendingLight;
      case BookingStatus.approved:
        return AppColors.approvedLight;
      case BookingStatus.rejected:
        return AppColors.rejectedLight;
    }
  }

  String _getStatusText(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return AppStrings.pending;
      case BookingStatus.approved:
        return AppStrings.approved;
      case BookingStatus.rejected:
        return AppStrings.rejected;
    }
  }

  IconData _getStatusIcon(BookingStatus status) {
    switch (status) {
      case BookingStatus.pending:
        return Icons.schedule_rounded;
      case BookingStatus.approved:
        return Icons.check_circle_rounded;
      case BookingStatus.rejected:
        return Icons.cancel_rounded;
    }
  }

  List<BookingEntity> _filterAndSortBookings(List<BookingEntity> bookings) {
    // Filter by status
    List<BookingEntity> filtered = bookings.where((booking) {
      if (_statusFilter == null) return true;
      return booking.status == _statusFilter;
    }).toList();

    // Filter by search query
    filtered = filtered.where((booking) {
      if (_searchQuery.isEmpty) return true;
      final query = _searchQuery.toLowerCase();
      return booking.serviceName.toLowerCase().contains(query) ||
          booking.id.toString().contains(query);
    }).toList();

    // Sort
    filtered.sort((a, b) {
      if (_sortBy == 'date') {
        return _sortAscending
            ? a.bookingDate.compareTo(b.bookingDate)
            : b.bookingDate.compareTo(a.bookingDate);
      } else if (_sortBy == 'status') {
        final statusOrder = {
          BookingStatus.pending: 0,
          BookingStatus.approved: 1,
          BookingStatus.rejected: 2,
        };
        final comparison = statusOrder[a.status]!.compareTo(statusOrder[b.status]!);
        return _sortAscending ? comparison : -comparison;
      }
      return 0;
    });

    return filtered;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        // backgroundColor: isDark ? AppColors.cardDark : AppColors.primary,
         backgroundColor: isDark 
      ? const Color(0xFF1A1A2E)  // أزرق داكن مخملي
      : const Color(0xFFF8F9FA),  // أبيض فاتح شبه الثلج
  
    
        title: 
           
            const Text(AppStrings.myBookings),
       
        automaticallyImplyLeading: false,
        actions: [
          // Reminders Icon
          Container(
            margin: EdgeInsets.only(left: 8.w),
            decoration: BoxDecoration(
              color: isDark 
                  ? AppColors.cardDark 
                  : AppColors.primarySoft.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: IconButton(
              icon: Icon(
                Icons.event_available_outlined, 
                color: AppColors.primary,
                size: 22.sp,
              ),
              onPressed: () {
                Navigator.pushNamed(context, AppRoutes.reminders);
              },
              tooltip: AppStrings.reminders,
            ),
          ),
          SizedBox(width: 8.w),
          // Notifications Icon with Badge
          BlocBuilder<NotificationCubit, NotificationState>(
            builder: (context, state) {
              int unreadCount = 0;
              if (state is NotificationLoaded) {
                unreadCount = state.unreadCount;
              }
              return Container(
                margin: EdgeInsets.only(left: 8.w),
                decoration: BoxDecoration(
                  color: isDark 
                      ? AppColors.cardDark 
                      : AppColors.primarySoft.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.1),
                    width: 1,
                  ),
                ),
                child: IconButton(
                  icon: NotificationBadge(
                    count: unreadCount,
                    child: Icon(
                      Icons.notifications_outlined, 
                      color: AppColors.primary,
                      size: 22.sp,
                    ),
                  ),
                  onPressed: () async {
                    await Navigator.pushNamed(context, AppRoutes.notifications);
                    // Refresh notifications when returning
                    if (mounted) {
                      context.read<NotificationCubit>().loadNotifications();
                    }
                  },
                  tooltip: AppStrings.notifications,
                ),
              );
            },
          ),
          SizedBox(width: 8.w),
          // Refresh Icon
          Container(
            margin: EdgeInsets.only(left: 8.w),
            decoration: BoxDecoration(
              color: isDark 
                  ? AppColors.cardDark 
                  : AppColors.primarySoft.withValues(alpha: 0.5),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: IconButton(
              icon: Icon(
                Icons.refresh_rounded, 
                color: AppColors.primary,
                size: 22.sp,
              ),
              onPressed: _refreshBookings,
            ),
          ),
          SizedBox(width: 16.w),
        ],
      ),
      body: Column(
        children: [
          if (_isOffline)
            Container(
              width: double.infinity,
              color: Colors.red.withValues(alpha: 0.1),
              padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
              child: Row(
                children: [
                  const Icon(
                    Icons.wifi_off_rounded,
                    color: Colors.red,
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Text(
                      AppStrings.checkInternet,
                      style: TextStyle(
                        color: Colors.red,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Expanded(
            child: BlocConsumer<BookingCubit, BookingState>(
        listenWhen: (previous, current) {
          if (current is BookingError && previous is BookingListLoaded) {
            return false;
          }
          return true;
        },
        listener: (context, state) {
          if (!mounted) return;

          if (state is BookingError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.errorDark,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            );
          } else if (state is BookingDeleteSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: const Text(AppStrings.bookingDeletedSuccess),
                backgroundColor: AppColors.success,
                behavior: SnackBarBehavior.floating,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                ),
              ),
            );
            _loadBookings();
          }
        },
        buildWhen: (previous, current) {
          if (current is BookingError && previous is BookingListLoaded) {
            return false;
          }
          return true;
        },
        builder: (context, state) {
          if (state is BookingLoading) {
            return const LoadingWidget();
          }

          if (state is BookingEmpty) {
            return EmptyStateWidget(
              icon: Icons.event_busy_rounded,
              title: AppStrings.noBookingsYet,
              description: AppStrings.noBookingsDescription,
              actionText: AppStrings.createBooking,
              onAction: _navigateToCreateBooking,
            );
          }

          if (state is BookingListLoaded) {
            final filteredBookings = _filterAndSortBookings(state.bookings);
            
            return Stack(
              children: [
                RefreshIndicator(
                  onRefresh: _refreshBookings,
                  color: AppColors.primary,
                  backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                  child: CustomScrollView(
                    controller: _scrollController,
                    physics: const AlwaysScrollableScrollPhysics(),
                    slivers: [
                      // Search and Sort Bar
                      SliverToBoxAdapter(
                        child: _SearchAndSortBar(
                          searchController: _searchController,
                          searchQuery: _searchQuery,
                          sortBy: _sortBy,
                          sortAscending: _sortAscending,
                          statusFilter: _statusFilter,
                          onSearchChanged: (query) {
                            setState(() => _searchQuery = query);
                          },
                          onSortChanged: (sortBy, ascending) {
                            setState(() {
                              _sortBy = sortBy;
                              _sortAscending = ascending;
                            });
                          },
                          onStatusFilterChanged: (status) {
                            setState(() => _statusFilter = status);
                          },
                        ),
                      ),
                      
                      // قائمة الحجوزات
                      SliverPadding(
                        padding: EdgeInsets.all(16.w),
                        sliver: SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final booking = filteredBookings[index];
                              return Padding(
                                padding: EdgeInsets.only(bottom: 16.h),
                                child: _BookingCard(
                                  booking: booking,
                                  statusColor: _getStatusColor(booking.status),
                                  statusBackgroundColor:
                                      _getStatusBackgroundColor(booking.status),
                                  statusText: _getStatusText(booking.status),
                                  statusIcon: _getStatusIcon(booking.status),
                                  onEdit: () => _navigateToEditBooking(booking),
                                ),
                              );
                            },
                            childCount: filteredBookings.length,
                          ),
                        ),
                      ),

                      // الترقيم الجديد - بدل الفوتر القديم
                      if (_searchQuery.isEmpty && _statusFilter == null) // فقط لو مفيش بحث ولا فلتر
                        SliverToBoxAdapter(
                          child: PaginationFooter(
                            currentPage: state.currentPage,
                            totalPages: state.totalPages,
                            totalCount: state.totalCount,
                            loadedCount: state.bookings.length,
                            onPageChanged: _loadPage, // هنا الماجيك 🎯
                          ),
                        ),

                      // مسافة تحت
                      SliverPadding(padding: EdgeInsets.only(bottom: 80.h)),
                    ],
                  ),
                ),

                // زرار الصعود لفوق
                if (_showScrollToTop)
                  Positioned(
                    left: 16.w,
                    bottom: 90.h,
                    child: _ScrollToTopButton(onTap: _scrollToTop),
                  ),
              ],
            );
          }

          return const Center(child: Text('لا توجد بيانات'));
        },
      ),
          ),
        ],
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.primaryGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.4),
              blurRadius: 16,
              offset: const Offset(0, 6),
              spreadRadius: 0,
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: _navigateToCreateBooking,
          backgroundColor: Colors.transparent,
          elevation: 0,
          icon: const Icon(Icons.add_rounded, color: AppColors.white, size: 22),
          label: Text(
            'حجز جديد',
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15.sp,
            ),
          ),
        ),
      ),
    );
  }
}



class _BookingCard extends StatelessWidget {
  final BookingEntity booking;
  final Color statusColor;
  final Color statusBackgroundColor;
  final String statusText;
  final IconData statusIcon;
  final VoidCallback onEdit;

  const _BookingCard({
    required this.booking,
    required this.statusColor,
    required this.statusBackgroundColor,
    required this.statusText,
    required this.statusIcon,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isDark
              ? AppColors.borderDark.withValues(alpha: 0.15)
              : AppColors.borderDark.withValues(alpha: 0.16),
          width: 0.8,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.2)
                : Colors.grey.withValues(alpha: 0.08),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      margin: EdgeInsets.only(bottom: 12.h),
      child: InkWell(
        onTap: () {
          // ممكن تضيف هنا صفحة تفاصيل إذا عاوز
        },
        borderRadius: BorderRadius.circular(12.r),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // الهيدر - فيه الـ ID والحالة
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: isDark 
                          ? AppColors.primarySoft.withValues(alpha: 0.1)
                          : AppColors.primarySoft.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Text(
                      '#${booking.id}',
                      style: TextStyle(
                        color: isDark 
                            ? AppColors.primaryLight 
                            : AppColors.primary,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    decoration: BoxDecoration(
                      color: statusBackgroundColor.withValues(alpha: isDark ? 0.2 : 0.15),
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(
                        color: statusColor.withValues(alpha: 0.25),
                        width: 0.5,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          statusIcon,
                          size: 14.sp,
                          color: statusColor,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          statusText,
                          style: TextStyle(
                            color: statusColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 10.h),
              
              // اسم الخدمة
              Text(
                booking.serviceName,
                style: TextStyle(
                  fontSize: 15.sp,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              SizedBox(height: 8.h),
              
              // التاريخ والوقت
              Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(6.w),
                    decoration: BoxDecoration(
                      color: isDark 
                          ? AppColors.secondary.withValues(alpha: 0.1)
                          : AppColors.secondary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(6.r),
                    ),
                    child: Icon(
                      Icons.calendar_today_rounded,
                      size: 14.sp,
                      color: AppColors.secondary,
                    ),
                  ),
                  SizedBox(width: 8.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          DateFormat('dd MMM yyyy', 'ar').format(booking.bookingDate),
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w600,
                            color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          DateFormat('hh:mm a', 'ar').format(booking.bookingDate),
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: isDark 
                                ? AppColors.textSecondaryDark 
                                : AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  
                  // السعر إذا موجود
                  if (booking.servicePrice != null)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            AppColors.success.withValues(alpha: 0.15),
                            AppColors.success.withValues(alpha: 0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(6.r),
                      ),
                      child: Text(
                        '${booking.servicePrice!.toStringAsFixed(0)} ر.س',
                        style: TextStyle(
                          color: AppColors.success,
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
              
              SizedBox(height: 10.h),
              
              // الفوتر - فيه زرار التعديل إذا كان pending
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // التاريخ الإضافي لو عندك
                  Text(
                    'تم الحجز: ${DateFormat('dd/MM/yyyy', 'ar').format(booking.bookingDate)}',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: isDark 
                          ? AppColors.textSecondaryDark.withValues(alpha: 0.6)
                          : AppColors.textSecondary.withValues(alpha: 0.7),
                    ),
                  ),
                  
                  if (booking.status == BookingStatus.pending)
                    Container(
                      decoration: BoxDecoration(
                        color: AppColors.primary.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(8.r),
                        border: Border.all(
                          color: AppColors.primary.withValues(alpha: 0.2),
                          width: 0.8,
                        ),
                      ),
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: onEdit,
                          borderRadius: BorderRadius.circular(8.r),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12.w,
                              vertical: 6.h,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.edit_rounded,
                                  size: 14.sp,
                                  color: AppColors.primary,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  'تعديل',
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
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
}




class _EnhancedInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _EnhancedInfoItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 8.w),
      child: Column(
        children: [
          Container(
            padding: EdgeInsets.all(8.w),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10.r),
              border: Border.all(
                color: color.withValues(alpha: 0.25),
                width: 1,
              ),
            ),
            child: Icon(icon, size: 18.sp, color: color),
          ),
          SizedBox(height: 8.h),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.sp,
              color: isDark
                  ? AppColors.textSecondaryDark.withValues(alpha: 0.8)
                  : AppColors.textSecondary,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 3.h),
          Text(
            value,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.sp,
              color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
              fontWeight: FontWeight.bold,
              height: 1.2,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}

class _ScrollToTopButton extends StatefulWidget {
  final VoidCallback onTap;

  const _ScrollToTopButton({required this.onTap});

  @override
  State<_ScrollToTopButton> createState() => _ScrollToTopButtonState();
}

class _ScrollToTopButtonState extends State<_ScrollToTopButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: AppColors.primaryGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.45),
              blurRadius: 14,
              offset: const Offset(0, 5),
              spreadRadius: 0,
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(14.r),
            child: Padding(
              padding: EdgeInsets.all(12.w),
              child: Icon(
                Icons.arrow_upward_rounded,
                color: Colors.white,
                size: 22.sp,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// 🔍 Search and Sort Bar
// ═══════════════════════════════════════════════════════════════════════════
class _SearchAndSortBar extends StatelessWidget {
  final TextEditingController searchController;
  final String searchQuery;
  final String sortBy;
  final bool sortAscending;
  final BookingStatus? statusFilter;
  final Function(String) onSearchChanged;
  final Function(String, bool) onSortChanged;
  final Function(BookingStatus?) onStatusFilterChanged;

  const _SearchAndSortBar({
    required this.searchController,
    required this.searchQuery,
    required this.sortBy,
    required this.sortAscending,
    required this.statusFilter,
    required this.onSearchChanged,
    required this.onSortChanged,
    required this.onStatusFilterChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.white,
        border: Border(
          bottom: BorderSide(
            color: isDark
                ? AppColors.borderDark.withValues(alpha: 0.2)
                : AppColors.border.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
      ),
      child: Column(
        children: [
          // Search Bar
          Container(
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.backgroundDark
                  : AppColors.primarySoft.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(
                color: AppColors.primary.withValues(alpha: 0.2),
                width: 1,
              ),
            ),
            child: TextField(
              controller: searchController,
              onChanged: onSearchChanged,
              decoration: InputDecoration(
                hintText: 'ابحث عن حجز...',
                hintStyle: TextStyle(
                  color: isDark
                      ? AppColors.textSecondaryDark.withValues(alpha: 0.6)
                      : AppColors.textSecondary.withValues(alpha: 0.6),
                  fontSize: 14.sp,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: AppColors.primary,
                  size: 22.sp,
                ),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: Icon(
                          Icons.clear_rounded,
                          color: AppColors.textSecondary,
                          size: 20.sp,
                        ),
                        onPressed: () {
                          searchController.clear();
                          onSearchChanged('');
                        },
                      )
                    : null,
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                  vertical: 12.h,
                ),
              ),
              style: TextStyle(
                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
                fontSize: 14.sp,
              ),
            ),
          ),
          
          SizedBox(height: 12.h),
          
          // Status Filter Buttons
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _StatusFilterButton(
                  label: 'الكل',
                  status: null,
                  isActive: statusFilter == null,
                  onTap: () => onStatusFilterChanged(null),
                ),
                SizedBox(width: 8.w),
                _StatusFilterButton(
                  label: 'قيد الانتظار',
                  status: BookingStatus.pending,
                  isActive: statusFilter == BookingStatus.pending,
                  statusColor: AppColors.pending,
                  onTap: () => onStatusFilterChanged(BookingStatus.pending),
                ),
                SizedBox(width: 8.w),
                _StatusFilterButton(
                  label: 'معتمد',
                  status: BookingStatus.approved,
                  isActive: statusFilter == BookingStatus.approved,
                  statusColor: AppColors.approved,
                  onTap: () => onStatusFilterChanged(BookingStatus.approved),
                ),
                SizedBox(width: 8.w),
                _StatusFilterButton(
                  label: 'مرفوض',
                  status: BookingStatus.rejected,
                  isActive: statusFilter == BookingStatus.rejected,
                  statusColor: AppColors.rejected,
                  onTap: () => onStatusFilterChanged(BookingStatus.rejected),
                ),
              ],
            ),
          ),
          
          SizedBox(height: 12.h),
          
          // Sort Options
          Row(
            children: [
              Expanded(
                child: _SortButton(
                  label: 'التاريخ',
                  icon: Icons.calendar_today_rounded,
                  isActive: sortBy == 'date',
                  isAscending: sortAscending,
                  onTap: () {
                    onSortChanged(
                      'date',
                      sortBy == 'date' ? !sortAscending : false,
                    );
                  },
                ),
              ),
              SizedBox(width: 8.w),
              Expanded(
                child: _SortButton(
                  label: 'الحالة',
                  icon: Icons.filter_list_rounded,
                  isActive: sortBy == 'status',
                  isAscending: sortAscending,
                  onTap: () {
                    onSortChanged(
                      'status',
                      sortBy == 'status' ? !sortAscending : false,
                    );
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SortButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isActive;
  final bool isAscending;
  final VoidCallback onTap;

  const _SortButton({
    required this.label,
    required this.icon,
    required this.isActive,
    required this.isAscending,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isActive
            ? AppColors.primary.withValues(alpha: 0.1)
            : (isDark ? AppColors.backgroundDark : AppColors.primarySoft.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: isActive
              ? AppColors.primary.withValues(alpha: 0.3)
              : AppColors.border.withValues(alpha: 0.3),
          width: 1,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 12.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  size: 16.sp,
                  color: isActive ? AppColors.primary : AppColors.textSecondary,
                ),
                SizedBox(width: 6.w),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 13.sp,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                    color: isActive
                        ? AppColors.primary
                        : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondary),
                  ),
                ),
                if (isActive) ...[
                  SizedBox(width: 4.w),
                  Icon(
                    isAscending ? Icons.arrow_upward : Icons.arrow_downward,
                    size: 14.sp,
                    color: AppColors.primary,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// 🏷️ Status Filter Button
// ═══════════════════════════════════════════════════════════════════════════
class _StatusFilterButton extends StatelessWidget {
  final String label;
  final BookingStatus? status;
  final bool isActive;
  final Color? statusColor;
  final VoidCallback onTap;

  const _StatusFilterButton({
    required this.label,
    required this.status,
    required this.isActive,
    this.statusColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final color = statusColor ?? AppColors.primary;

    return Container(
      decoration: BoxDecoration(
        color: isActive
            ? color.withValues(alpha: 0.15)
            : (isDark ? AppColors.backgroundDark : AppColors.primarySoft.withValues(alpha: 0.2)),
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(
          color: isActive
              ? color.withValues(alpha: 0.4)
              : AppColors.border.withValues(alpha: 0.3),
          width: isActive ? 1.5 : 1,
        ),
        boxShadow: isActive
            ? [
                BoxShadow(
                  color: color.withValues(alpha: 0.2),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10.r),
          child: Padding(
            padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 14.w),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (status != null)
                  Container(
                    width: 8.w,
                    height: 8.w,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                    ),
                  ),
                if (status != null) SizedBox(width: 6.w),
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                    color: isActive
                        ? color
                        : (isDark ? AppColors.textSecondaryDark : AppColors.textSecondary),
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