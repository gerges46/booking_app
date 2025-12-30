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

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<NotificationCubit>().loadNotifications();
      }
    });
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
      appBar: AppBar(
        title: Text(AppStrings.notifications),
        actions: [
          IconButton(
            icon: Icon(Icons.event_available_outlined),
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.reminders);
            },
            tooltip: AppStrings.reminders,
          ),
          BlocBuilder<NotificationCubit, NotificationState>(
            builder: (context, state) {
              if (state is NotificationLoaded && state.notifications.isNotEmpty) {
                return Row(
                  children: [
                    if (state.unreadCount > 0)
                      TextButton.icon(
                        onPressed: () {
                          context.read<NotificationCubit>().markAllAsRead();
                        },
                        icon: Icon(Icons.done_all, size: 18.sp),
                        label: Text(AppStrings.markAllAsRead),
                      ),
                    IconButton(
                      icon: Icon(Icons.delete_outline),
                      onPressed: _showDeleteAllDialog,
                      tooltip: AppStrings.deleteAll,
                    ),
                  ],
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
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
              child: CustomScrollView(
                slivers: [
                  // Unread section
                  if (unreadNotifications.isNotEmpty) ...[
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
                        child: Text(
                          AppStrings.unreadNotifications,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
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
                        childCount: unreadNotifications.length,
                      ),
                    ),
                  ],

                  // Read section
                  if (readNotifications.isNotEmpty) ...[
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 8.h),
                        child: Text(
                          AppStrings.readNotifications,
                          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: isDark
                                ? AppColors.textMutedDark
                                : AppColors.textMuted,
                          ),
                        ),
                      ),
                    ),
                    SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final notification = readNotifications[index];
                          return NotificationCard(
                            notification: notification,
                            onDelete: () {
                              context.read<NotificationCubit>().deleteNotification(notification.id);
                            },
                          );
                        },
                        childCount: readNotifications.length,
                      ),
                    ),
                  ],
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

