import 'package:meeting_room_booking_mvvm/features/rooms/domain/entities/room.dart';

abstract class RoomRepository {
  Future<List<Room>> getRooms();
}
