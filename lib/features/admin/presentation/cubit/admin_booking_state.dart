import 'package:booking_app/features/admin/domain/entities/admin_booking_entity.dart';
import 'package:equatable/equatable.dart';

abstract class AdminBookingState extends Equatable {
  const AdminBookingState();

  @override
  List<Object?> get props => [];
}

class AdminBookingInitial extends AdminBookingState {
  const AdminBookingInitial();
}

class AdminBookingLoading extends AdminBookingState {
  const AdminBookingLoading();
}

class AdminBookingLoaded extends AdminBookingState {
  final List<AdminBookingEntity> bookings;
  final int totalBookings;
  final int pendingBookings;
  final int approvedBookings;
  final int rejectedBookings;

  const AdminBookingLoaded({
    required this.bookings,
    required this.totalBookings,
    required this.pendingBookings,
    required this.approvedBookings,
    required this.rejectedBookings,
  });

  @override
  List<Object?> get props => [
        bookings,
        totalBookings,
        pendingBookings,
        approvedBookings,
        rejectedBookings,
      ];

  AdminBookingLoaded copyWith({
    List<AdminBookingEntity>? bookings,
    int? totalBookings,
    int? pendingBookings,
    int? approvedBookings,
    int? rejectedBookings,
  }) {
    return AdminBookingLoaded(
      bookings: bookings ?? this.bookings,
      totalBookings: totalBookings ?? this.totalBookings,
      pendingBookings: pendingBookings ?? this.pendingBookings,
      approvedBookings: approvedBookings ?? this.approvedBookings,
      rejectedBookings: rejectedBookings ?? this.rejectedBookings,
    );
  }
}

class AdminBookingError extends AdminBookingState {
  final String message;

  const AdminBookingError(this.message);

  @override
  List<Object?> get props => [message];
}

class AdminBookingStatusUpdated extends AdminBookingState {
  final AdminBookingEntity updatedBooking;

  const AdminBookingStatusUpdated(this.updatedBooking);

  @override
  List<Object?> get props => [updatedBooking];
}

