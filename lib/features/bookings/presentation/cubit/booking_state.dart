import 'package:meeting_room_booking_mvvm/core/errors/failures.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking.dart';

abstract class BookingState {
  const BookingState();
}

class BookingInitial extends BookingState {
  const BookingInitial();
}

class BookingsLoading extends BookingState {
  const BookingsLoading();
}

class BookingsLoaded extends BookingState {
  final List<Booking> bookings;

  const BookingsLoaded(this.bookings);
}

class BookingsError extends BookingState {
  final Failure failure;

  const BookingsError(this.failure);

  String get message => failure.message;
}

class BookingCreating extends BookingState {
  const BookingCreating();
}

class BookingCreated extends BookingState {
  final Booking booking;

  const BookingCreated(this.booking);
}

class BookingCreateError extends BookingState {
  final Failure failure;

  const BookingCreateError(this.failure);

  String get message => failure.message;
}

class BookingConflict extends BookingState {
  final String message;

  const BookingConflict(this.message);
}
