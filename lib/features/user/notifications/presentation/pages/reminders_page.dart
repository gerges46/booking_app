import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:booking_app/core/constants/app_strings.dart';
import 'package:booking_app/core/widgets/empty_state_widget.dart';
import 'package:booking_app/core/widgets/error_state_widget.dart';
import 'package:booking_app/core/widgets/loading_widget.dart';
import 'package:booking_app/features/user/notifications/presentation/cubit/reminder_cubit.dart';
import 'package:booking_app/features/user/notifications/presentation/cubit/reminder_state.dart';
import 'package:booking_app/features/user/notifications/presentation/widgets/reminder_card.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RemindersPage extends StatefulWidget {
  const RemindersPage({super.key});

  @override
  State<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends State<RemindersPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<ReminderCubit>().loadReminders();
      }
    });
  }

  Future<void> _refreshReminders() async {
    await context.read<ReminderCubit>().loadReminders();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.upcomingReminders),
      ),
      body: BlocBuilder<ReminderCubit, ReminderState>(
        builder: (context, state) {
          if (state is ReminderLoading) {
            return const LoadingWidget();
          }

          if (state is ReminderError) {
            return ErrorStateWidget(
              message: state.message,
              onRetry: _refreshReminders,
            );
          }

          if (state is ReminderEmpty) {
            return RefreshIndicator(
              onRefresh: _refreshReminders,
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: EmptyStateWidget(
                  icon: Icons.event_available_outlined,
                  title: AppStrings.noRemindersYet,
                  description: AppStrings.noRemindersDescription,
                ),
              ),
            );
          }

          if (state is ReminderLoaded) {
            return RefreshIndicator(
              onRefresh: _refreshReminders,
              child: ListView.builder(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                itemCount: state.reminders.length,
                itemBuilder: (context, index) {
                  return ReminderCard(reminder: state.reminders[index]);
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}

