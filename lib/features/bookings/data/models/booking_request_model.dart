import 'package:meeting_room_booking_mvvm/features/bookings/domain/entities/booking_request.dart';

class BookingRequestModel extends BookingRequest {
  const BookingRequestModel({
    required super.roomId,
    required super.date,
    required super.startTime,
    required super.endTime,
    required super.userName,
  });

  factory BookingRequestModel.fromEntity(BookingRequest request) {
    return BookingRequestModel(
      roomId: request.roomId,
      date: request.date,
      startTime: request.startTime,
      endTime: request.endTime,
      userName: request.userName,
    );
  }

  Map<String, dynamic> toJson() => {
        'room_id': roomId,
        'date': date,
        'start_time': startTime,
        'end_time': endTime,
        'user_name': userName,
      };
}
