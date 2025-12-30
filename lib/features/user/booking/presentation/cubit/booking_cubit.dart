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
  static const int _pageSize = 10;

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
    if (isRefresh) {
      // Reset to first page on refresh
      if (state is BookingListLoaded) {
        emit((state as BookingListLoaded).copyWith(isRefreshing: true));
      } else {
        emit(BookingLoading());
      }
    } else {
      emit(BookingLoading());
    }

    final result = await _repository.getUserBookingsPaginated(
      pageNumber: 1,
      pageSize: _pageSize,
    );

    result.fold(
      (error) => emit(BookingError(error)),
      (paginatedResult) {
        if (paginatedResult.bookings.isEmpty) {
          emit(BookingEmpty());
        } else {
          final hasMore = paginatedResult.pageNumber < paginatedResult.totalPages;
          emit(BookingListLoaded(
            bookings: paginatedResult.bookings,
            isRefreshing: false,
            isLoadingMore: false,
            hasMoreData: hasMore,
            currentPage: paginatedResult.pageNumber,
            totalPages: paginatedResult.totalPages,
            totalCount: paginatedResult.totalCount,
          ));
        }
      },
    );
  }

  Future<void> loadMoreBookings() async {
    if (state is! BookingListLoaded) return;
    
    final currentState = state as BookingListLoaded;
    
    // Prevent loading if:
    // 1. Already loading more
    // 2. No more pages available
    if (currentState.isLoadingMore || !currentState.hasMoreData) {
      return;
    }

    // Emit loading more state
    emit(currentState.copyWith(isLoadingMore: true));

    final nextPage = currentState.currentPage + 1;
    
    final result = await _repository.getUserBookingsPaginated(
      pageNumber: nextPage,
      pageSize: _pageSize,
    );

    result.fold(
      (error) {
        // On error, revert to previous state without isLoadingMore
        emit(currentState.copyWith(isLoadingMore: false));
        emit(BookingError(error));
      },
      (paginatedResult) {
        // Merge old bookings with new ones
        final allBookings = [
          ...currentState.bookings,
          ...paginatedResult.bookings,
        ];
        
        final hasMore = paginatedResult.pageNumber < paginatedResult.totalPages;
        
        emit(BookingListLoaded(
          bookings: allBookings,
          isRefreshing: false,
          isLoadingMore: false,
          hasMoreData: hasMore,
          currentPage: paginatedResult.pageNumber,
          totalPages: paginatedResult.totalPages,
          totalCount: paginatedResult.totalCount,
        ));
      },
    );
  }

  Future<void> loadPage(int pageNumber) async {
    if (pageNumber < 1) return;
    
    emit(BookingLoading());
    
    final result = await _repository.getUserBookingsPaginated(
      pageNumber: pageNumber,
      pageSize: _pageSize,
    );

    result.fold(
      (error) => emit(BookingError(error)),
      (paginatedResult) {
        if (paginatedResult.bookings.isEmpty) {
          emit(BookingEmpty());
        } else {
          final hasMore = paginatedResult.pageNumber < paginatedResult.totalPages;
          emit(BookingListLoaded(
            bookings: paginatedResult.bookings,
            isRefreshing: false,
            isLoadingMore: false,
            hasMoreData: hasMore,
            currentPage: paginatedResult.pageNumber,
            totalPages: paginatedResult.totalPages,
            totalCount: paginatedResult.totalCount,
          ));
        }
      },
    );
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