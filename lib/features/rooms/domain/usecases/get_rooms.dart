import 'package:meeting_room_booking_mvvm/core/usecases/usecase.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/domain/entities/room.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/domain/repositories/room_repository.dart';

class GetRooms implements UseCase<List<Room>, NoParams> {
  final RoomRepository repository;

  GetRooms(this.repository);

  @override
  Future<List<Room>> call(NoParams params) {
    return repository.getRooms();
  }
}
