import 'package:booking_app/features/admin/domain/entities/admin_booking_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:booking_app/features/admin/domain/repositories/admin_booking_repository.dart';
import 'admin_booking_state.dart';

class AdminBookingCubit extends Cubit<AdminBookingState> {
  final AdminBookingRepository _repository;

  AdminBookingCubit(this._repository) : super(const AdminBookingInitial());

  Future<void> loadAllBookings() async {
    emit(const AdminBookingLoading());
    final result = await _repository.getAllBookings();
    result.fold(
      (error) => emit(AdminBookingError(error)),
      (bookings) {
        final total = bookings.length;
        final pending = bookings
            .where((b) => b.status == AdminBookingStatus.pending)
            .length;
        final approved = bookings
            .where((b) => b.status == AdminBookingStatus.approved)
            .length;
        final rejected = bookings
            .where((b) => b.status == AdminBookingStatus.rejected)
            .length;
        emit(AdminBookingLoaded(
          bookings: bookings,
          totalBookings: total,
          pendingBookings: pending,
          approvedBookings: approved,
          rejectedBookings: rejected,
        ));
      },
    );
  }

  Future<void> loadFilteredBookings({
    DateTime? fromDate,
    DateTime? toDate,
    String? userName,
    String? status,
    String? search,
  }) async {
    emit(const AdminBookingLoading());
    final result = await _repository.getFilteredBookings(
      fromDate: fromDate,
      toDate: toDate,
      userName: userName,
      status: status,
      search: search,
    );
    result.fold(
      (error) => emit(AdminBookingError(error)),
      (bookings) {
        final total = bookings.length;
        final pending = bookings
            .where((b) => b.status == AdminBookingStatus.pending)
            .length;
        final approved = bookings
            .where((b) => b.status == AdminBookingStatus.approved)
            .length;
        final rejected = bookings
            .where((b) => b.status == AdminBookingStatus.rejected)
            .length;
        emit(AdminBookingLoaded(
          bookings: bookings,
          totalBookings: total,
          pendingBookings: pending,
          approvedBookings: approved,
          rejectedBookings: rejected,
        ));
      },
    );
  }

  Future<void> updateBookingStatus(int id, String status) async {
    if (state is AdminBookingLoaded) {
      final currentState = state as AdminBookingLoaded;
      // Optimistic update
      final updatedBookings = currentState.bookings.map((booking) {
        if (booking.id == id) {
          return AdminBookingEntity(
            id: booking.id,
            userName: booking.userName,
            userPhone: booking.userPhone,
            serviceName: booking.serviceName,
            bookingDate: booking.bookingDate,
            status: status == 'Approved'
                ? AdminBookingStatus.approved
                : AdminBookingStatus.rejected,
          );
        }
        return booking;
      }).toList();

      final newTotal = updatedBookings.length;
      final newPending = updatedBookings
          .where((b) => b.status == AdminBookingStatus.pending)
          .length;
      final newApproved = updatedBookings
          .where((b) => b.status == AdminBookingStatus.approved)
          .length;
      final newRejected = updatedBookings
          .where((b) => b.status == AdminBookingStatus.rejected)
          .length;

      emit(AdminBookingLoaded(
        bookings: updatedBookings,
        totalBookings: newTotal,
        pendingBookings: newPending,
        approvedBookings: newApproved,
        rejectedBookings: newRejected,
      ));
    }

    final result = await _repository.updateBookingStatus(id, status);
    result.fold(
      (error) {
        // Revert on error
        loadAllBookings();
        emit(AdminBookingError(error));
      },
      (updatedBooking) {
        emit(AdminBookingStatusUpdated(updatedBooking));
        // Reload to get fresh data
        loadAllBookings();
      },
    );
  }
}

