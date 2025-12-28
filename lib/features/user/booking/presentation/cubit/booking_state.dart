// import 'package:booking_app/features/booking/domain/entities/booking_entities.dart';
// import 'package:equatable/equatable.dart';


// abstract class BookingState extends Equatable {
//   const BookingState();

//   @override
//   List<Object?> get props => [];
// }

// class BookingInitial extends BookingState {}

// class BookingLoading extends BookingState {}

// class BookingCreateSuccess extends BookingState {
//   final BookingEntity booking;

//   const BookingCreateSuccess(this.booking);

//   @override
//   List<Object?> get props => [booking];
// }

// class BookingUpdateSuccess extends BookingState {
//   final BookingEntity booking;

//   const BookingUpdateSuccess(this.booking);

//   @override
//   List<Object?> get props => [booking];
// }

// class BookingListLoaded extends BookingState {
//   final List<BookingEntity> bookings;
//   final bool isRefreshing;

//   const BookingListLoaded(this.bookings, {this.isRefreshing = false});

//   @override
//   List<Object?> get props => [bookings, isRefreshing];
// }

// class BookingError extends BookingState {
//   final String message;

//   const BookingError(this.message);

//   @override
//   List<Object?> get props => [message];
// }

// class BookingEmpty extends BookingState {}
import 'package:booking_app/features/user/booking/domain/entities/booking_entities.dart';
import 'package:equatable/equatable.dart';


abstract class BookingState extends Equatable {
  const BookingState();

  @override
  List<Object?> get props => [];
}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingCreateSuccess extends BookingState {
  final BookingEntity booking;

  const BookingCreateSuccess(this.booking);

  @override
  List<Object?> get props => [booking];
}

class BookingUpdateSuccess extends BookingState {
  final BookingEntity booking;

  const BookingUpdateSuccess(this.booking);

  @override
  List<Object?> get props => [booking];
}

class BookingListLoaded extends BookingState {
  final List<BookingEntity> bookings;
  final bool isRefreshing;
  final bool hasMoreData;
  final int currentPage;

  const BookingListLoaded(
    this.bookings, {
    this.isRefreshing = false,
    this.hasMoreData = true,
    this.currentPage = 1,
  });

  @override
  List<Object?> get props => [bookings, isRefreshing, hasMoreData, currentPage];
  
  BookingListLoaded copyWith({
    List<BookingEntity>? bookings,
    bool? isRefreshing,
    bool? hasMoreData,
    int? currentPage,
  }) {
    return BookingListLoaded(
      bookings ?? this.bookings,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      hasMoreData: hasMoreData ?? this.hasMoreData,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

class BookingError extends BookingState {
  final String message;

  const BookingError(this.message);

  @override
  List<Object?> get props => [message];
}

class BookingEmpty extends BookingState {}

class BookingDeleteSuccess extends BookingState {
  final String message;

  const BookingDeleteSuccess(this.message);

  @override
  List<Object?> get props => [message];
}