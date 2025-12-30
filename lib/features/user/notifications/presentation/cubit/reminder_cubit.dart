import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:booking_app/features/user/notifications/domain/repositories/booking_reminder_repository.dart';
import 'reminder_state.dart';

class ReminderCubit extends Cubit<ReminderState> {
  final BookingReminderRepository _repository;

  ReminderCubit(this._repository) : super(ReminderInitial());

  Future<void> loadReminders() async {
    emit(ReminderLoading());
    
    final result = await _repository.getUpcomingReminders();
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

