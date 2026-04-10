import 'package:meeting_room_booking_mvvm/core/usecases/usecase.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking_request.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/repositories/booking_repository.dart';

class CreateBooking implements UseCase<Booking, BookingRequest> {
  final BookingRepository repository;

  CreateBooking(this.repository);

  @override
  Future<Booking> call(BookingRequest params) {
    return repository.createBooking(params);
  }
}
