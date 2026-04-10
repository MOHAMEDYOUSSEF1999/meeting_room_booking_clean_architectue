import 'package:dio/dio.dart';
import 'package:meeting_room_booking_mvvm/core/constants/app_constants.dart';
import 'package:meeting_room_booking_mvvm/core/network/network_client.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/data/models/booking_model.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/data/models/booking_request_model.dart';

abstract class BookingsRemoteDataSource {
  Future<List<BookingModel>> getBookingsByRoom(int roomId);
  Future<BookingModel> createBooking(BookingRequestModel request);
}

class BookingsRemoteDataSourceImpl implements BookingsRemoteDataSource {
  final Dio dio;

  BookingsRemoteDataSourceImpl({Dio? dio}) : dio = dio ?? NetworkClient.instance;

  @override
  Future<List<BookingModel>> getBookingsByRoom(int roomId) async {
    final response = await dio.get(
      AppConstants.bookingsEndpoint,
      queryParameters: {'filter[room_id][_eq]': roomId},
    );
    final data = response.data['data'] as List<dynamic>? ?? [];

    return data
        .map((json) => BookingModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<BookingModel> createBooking(BookingRequestModel request) async {
    final response = await dio.post(
      AppConstants.bookingsEndpoint,
      data: request.toJson(),
    );
    final data = response.data['data'] as Map<String, dynamic>;

    return BookingModel.fromJson(data);
  }
}
