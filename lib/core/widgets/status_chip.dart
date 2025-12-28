import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/app_colors.dart';
import 'package:booking_app/features/admin/domain/entities/admin_booking_entity.dart';

class StatusChip extends StatelessWidget {
  final AdminBookingStatus status;

  const StatusChip({
    super.key,
    required this.status,
  });

  Color get _statusColor {
    switch (status) {
      case AdminBookingStatus.pending:
        return AppColors.pending;
      case AdminBookingStatus.approved:
        return AppColors.approved;
      case AdminBookingStatus.rejected:
        return AppColors.rejected;
    }
  }

  String get _statusText {
    switch (status) {
      case AdminBookingStatus.pending:
        return 'قيد الانتظار';
      case AdminBookingStatus.approved:
        return 'مقبول';
      case AdminBookingStatus.rejected:
        return 'مرفوض';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: _statusColor.withValues(alpha:  0.1),
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: _statusColor, width: 1),
      ),
      child: Text(
        _statusText,
        style: TextStyle(
          color: _statusColor,
          fontSize: 12.sp,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

