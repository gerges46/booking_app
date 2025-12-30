import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:booking_app/core/theme/app_colors.dart';
import 'package:booking_app/core/constants/app_strings.dart';
import 'package:booking_app/features/user/notifications/domain/entities/upcoming_booking_entity.dart';
import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';

class ReminderCard extends StatelessWidget {
  final UpcomingBookingEntity reminder;

  const ReminderCard({
    super.key,
    required this.reminder,
  });

  String _getTimeUntilBooking() {
    final now = DateTime.now();
    final difference = reminder.bookingDate.difference(now);
    
    if (difference.inDays > 0) {
      return '${difference.inDays} ${AppStrings.daysUntilBooking}';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${AppStrings.hoursUntilBooking}';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${AppStrings.minutesUntilBooking}';
    } else {
      return AppStrings.today;
    }
  }

  Color _getStatusColor(BookingStatus status) {
    switch (status) {
      case BookingStatus.approved:
        return AppColors.approved;
      case BookingStatus.pending:
        return AppColors.pending;
      case BookingStatus.rejected:
        return AppColors.rejected;
    }
  }

  String _getStatusText(BookingStatus status) {
    switch (status) {
      case BookingStatus.approved:
        return AppStrings.approved;
      case BookingStatus.pending:
        return AppStrings.pending;
      case BookingStatus.rejected:
        return AppStrings.rejected;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final dateFormat = DateFormat('yyyy-MM-dd', 'ar');
    final timeFormat = DateFormat('HH:mm', 'ar');
    
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.r),
      ),
      color: isDark ? AppColors.surfaceDark : AppColors.surface,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              _getStatusColor(reminder.status).withValues(alpha: 0.1),
              Colors.transparent,
            ],
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          reminder.serviceName,
                          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.textPrimaryDark
                                : AppColors.textPrimary,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          _getTimeUntilBooking(),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: _getStatusColor(reminder.status),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: _getStatusColor(reminder.status).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      _getStatusText(reminder.status),
                      style: TextStyle(
                        color: _getStatusColor(reminder.status),
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              
              SizedBox(height: 16.h),
              
              // Date and time
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_outlined,
                    size: 16.sp,
                    color: isDark
                        ? AppColors.textMutedDark
                        : AppColors.textMuted,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    dateFormat.format(reminder.bookingDate),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondary,
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Icon(
                    Icons.access_time_outlined,
                    size: 16.sp,
                    color: isDark
                        ? AppColors.textMutedDark
                        : AppColors.textMuted,
                  ),
                  SizedBox(width: 8.w),
                  Text(
                    timeFormat.format(reminder.bookingDate),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: isDark
                          ? AppColors.textSecondaryDark
                          : AppColors.textSecondary,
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

