import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meeting_room_booking_mvvm/core/errors/failures.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking_request.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/usecases/create_booking.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/usecases/get_bookings_by_room.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/presentation/cubit/booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final GetBookingsByRoom getBookingsByRoom;
  final CreateBooking createBookingUseCase;

  List<Booking> _currentBookings = [];

  BookingCubit({
    required this.getBookingsByRoom,
    required this.createBookingUseCase,
  }) : super(const BookingInitial());

  Future<void> loadBookings(int roomId) async {
    emit(const BookingsLoading());
    try {
      final bookings = await getBookingsByRoom(roomId);
      _currentBookings = bookings;
      emit(BookingsLoaded(bookings));
    } on Failure catch (e) {
      emit(BookingsError(e));
    } catch (e) {
      emit(const BookingsError(UnknownFailure()));
    }
  }

  Future<void> createBooking(BookingRequest request) async {
    emit(const BookingCreating());
    try {
      final booking = await createBookingUseCase(request);
      _currentBookings = [..._currentBookings, booking];
      emit(BookingCreated(booking));
    } on Failure catch (e) {
      emit(BookingCreateError(e));
    } catch (e) {
      emit(const BookingCreateError(UnknownFailure()));
    }
  }

  void resetToLoaded() {
    if (_currentBookings.isNotEmpty) {
      emit(BookingsLoaded(_currentBookings));
    } else {
      emit(const BookingInitial());
    }
  }
}
