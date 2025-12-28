import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import '../../../../../core/constants/app_strings.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/empty_state_widget.dart';
import '../../../../../core/widgets/loading_widget.dart';

import '../cubit/booking_cubit.dart';
import '../cubit/booking_state.dart';
import 'create_booking_page.dart';
import 'edit_booking_page.dart';

class MyBookingsPage extends StatefulWidget {
  const MyBookingsPage({super.key});

  @override
  State<MyBookingsPage> createState() => _MyBookingsPageState();
}

class _MyBookingsPageState extends State<MyBookingsPage> {
  @override
  void initState() {
    super.initState();
    _loadBookings();
  }

  void _loadBookings() {
    context.read<BookingCubit>().getUserBookings();
  }

  Future<void> _refreshBookings() async {
    await context.read<BookingCubit>().getUserBookings(isRefresh: true);
  }

  void _navigateToCreateBooking() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => BlocProvider.value(
          value: context.read<BookingCubit>(),
          child: const CreateBookingPage(),
        ),
      ),
    );

    if (result == true) {
      _loadBookings();
    }
  }

  void _navigateToEditBooking(BookingEntity booking) async {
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

    if (result == true) {
      _loadBookings();
    }
  }

  void _showDeleteDialog(BookingEntity booking) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text(AppStrings.deleteBooking),
        content: const Text(AppStrings.deleteBookingConfirm),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.r),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(AppStrings.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<BookingCubit>().deleteBooking(booking.id);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.errorDark,
            ),
            child: const Text(AppStrings.delete),
          ),
        ],
      ),
    );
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

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                gradient: LinearGradient(colors: AppColors.primaryGradient),
                borderRadius: BorderRadius.circular(10.r),
              ),
              child: Icon(
                Icons.event_note_rounded,
                color: AppColors.white,
                size: 20.sp,
              ),
            ),
            SizedBox(width: 10.w),
            const Text(AppStrings.myBookings),
          ],
        ),
        automaticallyImplyLeading: false,
        actions: [
          Container(
            margin: EdgeInsets.only(left: 8.w),
            decoration: BoxDecoration(
              color: isDark ? AppColors.cardDark : AppColors.primarySoft,
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: IconButton(
              icon: Icon(Icons.refresh_rounded, color: AppColors.primary),
              onPressed: _refreshBookings,
            ),
          ),
          SizedBox(width: 16.w),
        ],
      ),
      body: BlocConsumer<BookingCubit, BookingState>(
        listener: (context, state) {
          if (!context.mounted) return;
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
            return RefreshIndicator(
              onRefresh: _refreshBookings,
              color: AppColors.primary,
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              child: ListView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: state.bookings.length,
                itemBuilder: (context, index) {
                  final booking = state.bookings[index];
                  return Padding(
                    padding: EdgeInsets.only(bottom: 16.h),
                    child: _BookingCard(
                      booking: booking,
                      statusColor: _getStatusColor(booking.status),
                      statusBackgroundColor: _getStatusBackgroundColor(
                        booking.status,
                      ),
                      statusText: _getStatusText(booking.status),
                      statusIcon: _getStatusIcon(booking.status),
                      onEdit: () => _navigateToEditBooking(booking),
                      onDelete: () => _showDeleteDialog(booking),
                    ),
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: AppColors.primaryGradient),
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha:  0.3),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: FloatingActionButton.extended(
          onPressed: _navigateToCreateBooking,
          backgroundColor: Colors.transparent,
          elevation: 0,
          icon: const Icon(Icons.add_rounded, color: AppColors.white),
          label: Text(
            'حجز جديد',
            style: TextStyle(
              color: AppColors.white,
              fontWeight: FontWeight.w600,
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
  final VoidCallback onDelete;

  const _BookingCard({
    required this.booking,
    required this.statusColor,
    required this.statusBackgroundColor,
    required this.statusText,
    required this.statusIcon,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        color: isDark ? AppColors.cardDark : AppColors.surface,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isDark ? AppColors.borderDark : AppColors.border,
          width: 1,
        ),
        boxShadow: isDark
            ? null
            : [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        children: [
          // Header with Status - Gradient Background
          Container(
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: statusBackgroundColor.withValues(alpha:  isDark ? 0.2 : 0.7),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(19.r),
                topRight: Radius.circular(19.r),
              ),
            ),
            child: Row(
              children: [
                // Status Icon with Glow Effect
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: statusColor.withValues(alpha:  0.2),
                    borderRadius: BorderRadius.circular(12.r),
                    boxShadow: [
                      BoxShadow(
                        color: statusColor.withValues(alpha:  0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Icon(statusIcon, color: statusColor, size: 24.sp),
                ),
                SizedBox(width: 14.w),
                // Status Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        statusText,
                        style: TextStyle(
                          color: statusColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        'رقم الحجز: #${booking.id}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isDark
                              ? AppColors.textSecondaryDark
                              : AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),
                // Action Buttons
                if (booking.status == BookingStatus.pending) ...[
                  _ActionButton(
                    icon: Icons.edit_rounded,
                    color: AppColors.primary,
                    onTap: onEdit,
                  ),
                  SizedBox(width: 8.w),
                  _ActionButton(
                    icon: Icons.delete_rounded,
                    color: AppColors.errorDark,
                    onTap: onDelete,
                  ),
                ],
              ],
            ),
          ),

          // Content
          Padding(
            padding: EdgeInsets.all(18.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Service Name
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8.w),
                      decoration: BoxDecoration(
                        color: AppColors.primarySoft.withOpacity(
                          isDark ? 0.2 : 1,
                        ),
                        borderRadius: BorderRadius.circular(10.r),
                      ),
                      child: Icon(
                        Icons.room_service_rounded,
                        size: 20.sp,
                        color: AppColors.primary,
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'الخدمة',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                          SizedBox(height: 2.h),
                          Text(
                            booking.serviceName,
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16.h),

                // Divider
                Container(
                  height: 1,
                  color: isDark ? AppColors.borderDark : AppColors.border,
                ),

                SizedBox(height: 16.h),

                // Date and Time Row
                Row(
                  children: [
                    // Date
                    Expanded(
                      child: _InfoItem(
                        icon: Icons.calendar_today_rounded,
                        label: 'التاريخ',
                        value: DateFormat(
                          'dd MMM yyyy',
                          'ar',
                        ).format(booking.bookingDate),
                      ),
                    ),
                    Container(
                      width: 1,
                      height: 40.h,
                      color: isDark ? AppColors.borderDark : AppColors.border,
                    ),
                    // Time
                    Expanded(
                      child: _InfoItem(
                        icon: Icons.access_time_rounded,
                        label: 'الوقت',
                        value: DateFormat(
                          'hh:mm a',
                          'ar',
                        ).format(booking.bookingDate),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(10.r),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10.r),
        child: Padding(
          padding: EdgeInsets.all(8.w),
          child: Icon(icon, color: color, size: 20.sp),
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, size: 18.sp, color: AppColors.textMuted),
        SizedBox(width: 8.w),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: Theme.of(context).textTheme.bodySmall),
            Text(
              value,
              style: Theme.of(
                context,
              ).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
            ),
          ],
        ),
      ],
    );
  }
}
