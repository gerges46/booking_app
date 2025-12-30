import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:booking_app/core/theme/app_colors.dart';
import 'package:booking_app/features/user/notifications/domain/entities/notification_entity.dart';

class NotificationCard extends StatefulWidget {
  final NotificationEntity notification;
  final VoidCallback? onTap;
  final VoidCallback? onDelete;

  const NotificationCard({
    super.key,
    required this.notification,
    this.onTap,
    this.onDelete,
  });

  @override
  State<NotificationCard> createState() => _NotificationCardState();
}

class _NotificationCardState extends State<NotificationCard> {
  bool _isMarkingAsRead = false;
  bool _showReadIcon = false;

  Color _getNotificationColor(String? type, bool isDark) {
    switch (type) {
      case 'booking_approved':
        return AppColors.approved;
      case 'booking_rejected':
        return AppColors.rejected;
      case 'booking_pending':
        return AppColors.pending;
      default:
        return AppColors.primary;
    }
  }

  IconData _getNotificationIcon(String? type) {
    switch (type) {
      case 'booking_approved':
        return Icons.check_circle_outline;
      case 'booking_rejected':
        return Icons.cancel_outlined;
      case 'booking_pending':
        return Icons.pending_outlined;
      default:
        return Icons.notifications_outlined;
    }
  }

  String _getTimeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 7) {
      return DateFormat('MMM dd, yyyy', 'ar').format(date);
    } else if (difference.inDays > 0) {
      return '${difference.inDays} ${difference.inDays == 1 ? 'يوم' : 'أيام'}';
    } else if (difference.inHours > 0) {
      return '${difference.inHours} ${difference.inHours == 1 ? 'ساعة' : 'ساعات'}';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes} ${difference.inMinutes == 1 ? 'دقيقة' : 'دقائق'}';
    } else {
      return 'الآن';
    }
  }

  void _handleTap() {
    if (!widget.notification.isRead && widget.onTap != null) {
      setState(() {
        _isMarkingAsRead = true;
      });

      widget.onTap!();

      // Show read icon animation
      Future.delayed(const Duration(milliseconds: 300), () {
        if (mounted) {
          setState(() {
            _showReadIcon = true;
            _isMarkingAsRead = false;
          });

          // Hide icon after animation
          Future.delayed(const Duration(milliseconds: 1500), () {
            if (mounted) {
              setState(() {
                _showReadIcon = false;
              });
            }
          });
        }
      });
    } else {
      widget.onTap?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    final notification = widget.notification;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final notificationColor = _getNotificationColor(notification.type, isDark);
    final notificationIcon = _getNotificationIcon(notification.type);

    return Dismissible(
      key: Key('notification_${widget.notification.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Icon(Icons.delete_outline, color: Colors.white, size: 28.sp),
      ),
      onDismissed: (_) => widget.onDelete?.call(),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: isDark ? AppColors.surfaceDark : Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(
            color: (notification.isRead || _showReadIcon)
                ? (isDark ? AppColors.borderDark : AppColors.border)
                : notificationColor.withValues(alpha: 0.3),
            width: (notification.isRead || _showReadIcon) ? 1 : 2,
          ),
          boxShadow: [
            BoxShadow(
              color: isDark
                  ? Colors.black.withValues(alpha: 0.3)
                  : notificationColor.withValues(
                      alpha: notification.isRead ? 0.05 : 0.15,
                    ),
              blurRadius: notification.isRead ? 8 : 12,
              offset: Offset(0, notification.isRead ? 2 : 4),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: Stack(
            children: [
              InkWell(
                onTap: _handleTap,
                borderRadius: BorderRadius.circular(16.r),
                child: Padding(
                  padding: EdgeInsets.all(16.w),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Icon Container with Read Animation
                      Stack(
                        children: [
                          Container(
                            width: 48.w,
                            height: 48.w,
                            decoration: BoxDecoration(
                              color: (notification.isRead || _showReadIcon)
                                  ? AppColors.success.withValues(alpha: 0.15)
                                  : notificationColor.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                            child: Icon(
                              _showReadIcon
                                  ? Icons.check_circle_rounded
                                  : notificationIcon,
                              color: _showReadIcon
                                  ? AppColors.success
                                  : notificationColor,
                              size: 24.sp,
                            ),
                          ),
                          if (_isMarkingAsRead)
                            Positioned.fill(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: AppColors.success.withValues(
                                    alpha: 0.2,
                                  ),
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                                child: Center(
                                  child: SizedBox(
                                    width: 20.w,
                                    height: 20.w,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                        AppColors.success,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),

                      SizedBox(width: 12.w),

                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    notification.title,
                                    style: TextStyle(
                                      fontSize: 15.sp,
                                      fontWeight:
                                          (notification.isRead || _showReadIcon)
                                          ? FontWeight.w600
                                          : FontWeight.w700,
                                      color:
                                          (notification.isRead || _showReadIcon)
                                          ? (isDark
                                                ? AppColors.textSecondaryDark
                                                : AppColors.textSecondary)
                                          : (isDark
                                                ? AppColors.textPrimaryDark
                                                : AppColors.textPrimary),
                                      height: 1.3,
                                    ),
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                if (!notification.isRead && !_showReadIcon)
                                  Container(
                                    width: 8.w,
                                    height: 8.w,
                                    margin: EdgeInsets.only(
                                      top: 4.h,
                                      right: 4.w,
                                    ),
                                    decoration: BoxDecoration(
                                      color: notificationColor,
                                      shape: BoxShape.circle,
                                    ),
                                  ),
                                if (_showReadIcon)
                                  Container(
                                    margin: EdgeInsets.only(
                                      top: 4.h,
                                      right: 4.w,
                                    ),
                                    padding: EdgeInsets.all(4.w),
                                    decoration: BoxDecoration(
                                      color: AppColors.success.withValues(
                                        alpha: 0.15,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.check_rounded,
                                      size: 14.sp,
                                      color: AppColors.success,
                                    ),
                                  ),
                              ],
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              notification.message,
                              style: TextStyle(
                                fontSize: 13.sp,
                                fontWeight: FontWeight.w400,
                                color: isDark
                                    ? AppColors.textSecondaryDark
                                    : AppColors.textSecondary,
                                height: 1.4,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                Icon(
                                  Icons.access_time_rounded,
                                  size: 12.sp,
                                  color: isDark
                                      ? AppColors.textMutedDark
                                      : AppColors.textMuted,
                                ),
                                SizedBox(width: 4.w),
                                Text(
                                  _getTimeAgo(notification.createdAt),
                                  style: TextStyle(
                                    fontSize: 11.sp,
                                    fontWeight: FontWeight.w500,
                                    color: isDark
                                        ? AppColors.textMutedDark
                                        : AppColors.textMuted,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // Read badge overlay animation
              if (_showReadIcon)
                Positioned(
                  top: 8.h,
                  left: 8.w,
                  child: AnimatedOpacity(
                    opacity: _showReadIcon ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 8.w,
                        vertical: 4.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.success,
                        borderRadius: BorderRadius.circular(12.r),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.success.withValues(alpha: 0.4),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_circle_rounded,
                            size: 14.sp,
                            color: Colors.white,
                          ),
                          SizedBox(width: 4.w),
                          Text(
                            'مقروءة',
                            style: TextStyle(
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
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
