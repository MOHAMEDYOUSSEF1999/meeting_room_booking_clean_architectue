import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking_request.dart';

abstract class BookingRepository {
  Future<List<Booking>> getBookingsByRoom(int roomId);
  Future<Booking> createBooking(BookingRequest request);
}
