import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:booking_app/features/user/notifications/domain/usecases/get_upcoming_reminders_use_case.dart';

import 'reminder_state.dart';

class ReminderCubit extends Cubit<ReminderState> {
  final GetUpcomingRemindersUseCase _getUpcomingRemindersUseCase;

  ReminderCubit(this._getUpcomingRemindersUseCase) : super(ReminderInitial());

  Future<void> loadReminders() async {
    emit(ReminderLoading());

    final result = await _getUpcomingRemindersUseCase();
    result.fold(
      (error) => emit(ReminderError(error)),
      (reminders) {
        if (reminders.isEmpty) {
          emit(ReminderEmpty());
        } else {
          emit(ReminderLoaded(reminders));
        }
      },
    );
  }
}

