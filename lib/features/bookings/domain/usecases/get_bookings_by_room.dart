import 'package:meeting_room_booking_mvvm/core/usecases/usecase.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/repositories/booking_repository.dart';

class GetBookingsByRoom implements UseCase<List<Booking>, int> {
  final BookingRepository repository;

  GetBookingsByRoom(this.repository);

  @override
  Future<List<Booking>> call(int params) {
    return repository.getBookingsByRoom(params);
  }
}
