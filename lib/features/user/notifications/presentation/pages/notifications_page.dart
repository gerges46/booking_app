import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:booking_app/core/constants/app_strings.dart';
import 'package:booking_app/core/routes/app_routes.dart';
import 'package:booking_app/core/theme/app_colors.dart';
import 'package:booking_app/core/widgets/empty_state_widget.dart';
import 'package:booking_app/core/widgets/error_state_widget.dart';
import 'package:booking_app/core/widgets/loading_widget.dart';
import 'package:booking_app/features/user/notifications/presentation/cubit/notification_cubit.dart';
import 'package:booking_app/features/user/notifications/presentation/cubit/notification_state.dart';
import 'package:booking_app/features/user/notifications/presentation/widgets/notification_card.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<NotificationCubit>().loadNotifications();
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _refreshNotifications() async {
    await context.read<NotificationCubit>().loadNotifications();
  }

  void _showDeleteAllDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.deleteAllNotificationsConfirm),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.read<NotificationCubit>().deleteAllNotifications();
            },
            child: Text(
              AppStrings.delete,
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.backgroundDark : AppColors.background,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: isDark ? AppColors.surfaceDark : Colors.white,
        title: Row(
          children: [
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.notifications_rounded,
                color: AppColors.primary,
                size: 24.sp,
              ),
            ),
            SizedBox(width: 12.w),
            Text(
              AppStrings.notifications,
              style: TextStyle(
                fontSize: 22.sp,
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.textPrimaryDark : AppColors.textPrimary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(
              Icons.event_available_outlined,
              color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
            ),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.reminders);
            },
            tooltip: AppStrings.reminders,
          ),
          BlocBuilder<NotificationCubit, NotificationState>(
            builder: (context, state) {
              if (state is NotificationLoaded && state.notifications.isNotEmpty) {
                return PopupMenuButton<String>(
                  icon: Icon(
                    Icons.more_vert,
                    color: isDark ? AppColors.textSecondaryDark : AppColors.textSecondary,
                  ),
                  onSelected: (value) {
                    if (value == 'mark_all') {
                      context.read<NotificationCubit>().markAllAsRead();
                    } else if (value == 'delete_all') {
                      _showDeleteAllDialog();
                    }
                  },
                  itemBuilder: (context) => [
                    PopupMenuItem(
                      value: 'mark_all',
                      enabled: state.unreadCount > 0,
                      child: Row(
                        children: [
                          Icon(
                            Icons.done_all, 
                            size: 20.sp, 
                            color: state.unreadCount > 0 
                                ? AppColors.primary 
                                : AppColors.textMuted,
                          ),
                          SizedBox(width: 12.w),
                          Text(
                            AppStrings.markAllAsRead,
                            style: TextStyle(
                              color: state.unreadCount > 0 
                                  ? null 
                                  : AppColors.textMuted,
                            ),
                          ),
                          if (state.unreadCount > 0) ...[
                            const Spacer(),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Text(
                                '${state.unreadCount}',
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const PopupMenuDivider(),
                    PopupMenuItem(
                      value: 'delete_all',
                      child: Row(
                        children: [
                          Icon(Icons.delete_outline, size: 20.sp, color: AppColors.errorDark),
                          SizedBox(width: 12.w),
                          Text(AppStrings.deleteAll),
                        ],
                      ),
                    ),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
          SizedBox(width: 8.w),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(kTextTabBarHeight + 8.h),
          child: BlocBuilder<NotificationCubit, NotificationState>(
            builder: (context, state) {
              if (state is NotificationLoaded) {
                final unreadCount = state.unreadCount;
                final readCount = state.notifications.length - unreadCount;
                
                return TabBar(
                  controller: _tabController,
                  indicatorColor: AppColors.primary,
                  indicatorWeight: 3,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: isDark 
                      ? AppColors.textMutedDark 
                      : AppColors.textMuted,
                  labelStyle: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w700,
                  ),
                  unselectedLabelStyle: TextStyle(
                    fontSize: 15.sp,
                    fontWeight: FontWeight.w500,
                  ),
                  tabs: [
                    Tab(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(AppStrings.unreadNotifications),
                          if (unreadCount > 0) ...[
                            SizedBox(width: 6.w),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: AppColors.primary.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Text(
                                '$unreadCount',
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.primary,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    Tab(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(AppStrings.readNotifications),
                          if (readCount > 0) ...[
                            SizedBox(width: 6.w),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                              decoration: BoxDecoration(
                                color: (isDark 
                                    ? AppColors.textMutedDark 
                                    : AppColors.textMuted).withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(10.r),
                              ),
                              child: Text(
                                '$readCount',
                                style: TextStyle(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w600,
                                  color: isDark 
                                      ? AppColors.textMutedDark 
                                      : AppColors.textMuted,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                );
              }
              return TabBar(
                controller: _tabController,
                indicatorColor: AppColors.primary,
                indicatorWeight: 3,
                labelColor: AppColors.primary,
                unselectedLabelColor: isDark 
                    ? AppColors.textMutedDark 
                    : AppColors.textMuted,
                tabs: const [
                  Tab(text: 'غير مقروءة'),
                  Tab(text: 'مقروءة'),
                ],
              );
            },
          ),
        ),
      ),
      body: BlocConsumer<NotificationCubit, NotificationState>(
        listener: (context, state) {
          if (state is NotificationMarkedAsRead) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppStrings.notificationMarkedAsRead),
                backgroundColor: AppColors.success,
              ),
            );
          } else if (state is AllNotificationsMarkedAsRead) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppStrings.allNotificationsMarkedAsRead),
                backgroundColor: AppColors.success,
              ),
            );
          } else if (state is NotificationDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppStrings.notificationDeletedSuccess),
                backgroundColor: AppColors.success,
              ),
            );
          } else if (state is AllNotificationsDeleted) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(AppStrings.allNotificationsDeletedSuccess),
                backgroundColor: AppColors.success,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is NotificationLoading) {
            return const LoadingWidget();
          }

          if (state is NotificationError) {
            return ErrorStateWidget(
              message: state.message,
              onRetry: _refreshNotifications,
            );
          }

          if (state is NotificationEmpty) {
            return RefreshIndicator(
              onRefresh: _refreshNotifications,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: EmptyStateWidget(
                  icon: Icons.notifications_none_outlined,
                  title: AppStrings.noNotificationsYet,
                  description: AppStrings.noNotificationsDescription,
                ),
              ),
            );
          }

          if (state is NotificationLoaded) {
            final notifications = state.notifications;
            final unreadNotifications = notifications.where((n) => !n.isRead).toList();
            final readNotifications = notifications.where((n) => n.isRead).toList();

            return RefreshIndicator(
              onRefresh: _refreshNotifications,
              child: TabBarView(
                controller: _tabController,
                children: [
                  // Unread Tab
                  unreadNotifications.isEmpty
                      ? SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: EmptyStateWidget(
                            icon: Icons.notifications_off_outlined,
                            title: 'لا توجد إشعارات غير مقروءة',
                            description: 'جميع الإشعارات مقروءة',
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          itemCount: unreadNotifications.length,
                          itemBuilder: (context, index) {
                            final notification = unreadNotifications[index];
                            return NotificationCard(
                              notification: notification,
                              onTap: () {
                                context.read<NotificationCubit>().markAsRead(notification.id);
                              },
                              onDelete: () {
                                context.read<NotificationCubit>().deleteNotification(notification.id);
                              },
                            );
                          },
                        ),
                  
                  // Read Tab
                  readNotifications.isEmpty
                      ? SingleChildScrollView(
                          physics: const AlwaysScrollableScrollPhysics(),
                          child: EmptyStateWidget(
                            icon: Icons.mark_email_read_outlined,
                            title: 'لا توجد إشعارات مقروءة',
                            description: 'ستظهر الإشعارات المقروءة هنا',
                          ),
                        )
                      : ListView.builder(
                          padding: EdgeInsets.symmetric(vertical: 8.h),
                          itemCount: readNotifications.length,
                          itemBuilder: (context, index) {
                            final notification = readNotifications[index];
                            return NotificationCard(
                              notification: notification,
                              onDelete: () {
                                context.read<NotificationCubit>().deleteNotification(notification.id);
                              },
                            );
                          },
                        ),
                ],
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

