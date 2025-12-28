// import 'package:booking_app/features/booking/domain/repositories/booking_repo.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';

// import 'booking_state.dart';

// class BookingCubit extends Cubit<BookingState> {
//   final BookingRepository _repository;

//   BookingCubit(this._repository) : super(BookingInitial());

//   Future<void> createBooking({
//     required int serviceId,
//     required DateTime bookingDate,
//   }) async {
//     emit(BookingLoading());
//     final result = await _repository.createBooking(
//       serviceId: serviceId,
//       bookingDate: bookingDate,
//     );
//     result.fold(
//       (error) => emit(BookingError(error)),
//       (booking) => emit(BookingCreateSuccess(booking)),
//     );
//   }

//   Future<void> getUserBookings({bool isRefresh = false}) async {
//     if (!isRefresh) {
//       emit(BookingLoading());
//     } else if (state is BookingListLoaded) {
//       emit(BookingListLoaded(
//         (state as BookingListLoaded).bookings,
//         isRefreshing: true,
//       ));
//     }

//     final result = await _repository.getUserBookings();
//     result.fold(
//       (error) => emit(BookingError(error)),
//       (bookings) {
//         if (bookings.isEmpty) {
//           emit(BookingEmpty());
//         } else {
//           emit(BookingListLoaded(bookings));
//         }
//       },
//     );
//   }

//   Future<void> updateBooking({
//     required int id,
//     required int serviceId,
//     required DateTime bookingDate,
//   }) async {
//     emit(BookingLoading());
//     final result = await _repository.updateBooking(
//       id: id,
//       serviceId: serviceId,
//       bookingDate: bookingDate,
//     );
//     result.fold(
//       (error) => emit(BookingError(error)),
//       (booking) => emit(BookingUpdateSuccess(booking)),
//     );
//   }
// }
import 'package:booking_app/features/user/booking/domain/repositories/booking_repo.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final BookingRepository _repository;
  final int _pageSize = 10;

  BookingCubit(this._repository) : super(BookingInitial());

  Future<void> createBooking({
    required int serviceId,
    required DateTime bookingDate,
  }) async {
    emit(BookingLoading());
    final result = await _repository.createBooking(
      serviceId: serviceId,
      bookingDate: bookingDate,
    );
    result.fold(
      (error) => emit(BookingError(error)),
      (booking) => emit(BookingCreateSuccess(booking)),
    );
  }

  Future<void> getUserBookings({bool isRefresh = false}) async {
    if (!isRefresh) {
      emit(BookingLoading());
    } else if (state is BookingListLoaded) {
      emit((state as BookingListLoaded).copyWith(isRefreshing: true));
    }

    final result = await _repository.getUserBookings();
    result.fold(
      (error) => emit(BookingError(error)),
      (bookings) {
        if (bookings.isEmpty) {
          emit(BookingEmpty());
        } else {
          // Simulate pagination (in real API you'd use page/limit parameters)
          final hasMore = bookings.length >= _pageSize;
          emit(BookingListLoaded(
            bookings,
            hasMoreData: hasMore,
            currentPage: 1,
          ));
        }
      },
    );
  }

  Future<void> loadMoreBookings() async {
    if (state is! BookingListLoaded) return;
    
    final currentState = state as BookingListLoaded;
    if (!currentState.hasMoreData) return;

    // In real implementation, you'd fetch page 2, 3, etc.
    // For now, we'll just mark as no more data
    emit(currentState.copyWith(hasMoreData: false));
  }

  Future<void> updateBooking({
    required int id,
    required int serviceId,
    required DateTime bookingDate,
  }) async {
    emit(BookingLoading());
    final result = await _repository.updateBooking(
      id: id,
      serviceId: serviceId,
      bookingDate: bookingDate,
    );
    result.fold(
      (error) => emit(BookingError(error)),
      (booking) => emit(BookingUpdateSuccess(booking)),
    );
  }
  
  Future<void> deleteBooking(int id) async {
    final result = await _repository.deleteBooking(id);
    result.fold(
      (error) => emit(BookingError(error)),
      (message) => emit(BookingDeleteSuccess(message)),
    );
  }
}