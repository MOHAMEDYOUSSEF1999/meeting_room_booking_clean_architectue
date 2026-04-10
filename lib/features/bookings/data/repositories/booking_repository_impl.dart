import 'package:dio/dio.dart';
import 'package:meeting_room_booking_mvvm/core/errors/failures.dart';
import 'package:meeting_room_booking_mvvm/core/utils/dio_exception_mapper.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/data/datasources/bookings_remote_data_source.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/data/models/booking_request_model.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking_request.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/repositories/booking_repository.dart';

class BookingRepositoryImpl implements BookingRepository {
  final BookingsRemoteDataSource remoteDataSource;

  BookingRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Booking>> getBookingsByRoom(int roomId) async {
    try {
      return await remoteDataSource.getBookingsByRoom(roomId);
    } on DioException catch (e) {
      throw DioExceptionMapper.map(e);
    } catch (e) {
      if (e is Failure) rethrow;
      throw const UnknownFailure();
    }
  }

  @override
  Future<Booking> createBooking(BookingRequest request) async {
    try {
      return await remoteDataSource.createBooking(
        BookingRequestModel.fromEntity(request),
      );
    } on DioException catch (e) {
      throw DioExceptionMapper.map(e);
    } catch (e) {
      if (e is Failure) rethrow;
      throw const UnknownFailure();
    }
  }
}
