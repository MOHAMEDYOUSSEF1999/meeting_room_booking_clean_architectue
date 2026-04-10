import 'package:dio/dio.dart';
import 'package:meeting_room_booking_mvvm/core/errors/failures.dart';
import 'package:meeting_room_booking_mvvm/core/utils/dio_exception_mapper.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/data/datasources/rooms_remote_data_source.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/domain/entities/room.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/domain/repositories/room_repository.dart';

class RoomRepositoryImpl implements RoomRepository {
  final RoomsRemoteDataSource remoteDataSource;

  RoomRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<Room>> getRooms() async {
    try {
      return await remoteDataSource.getRooms();
    } on DioException catch (e) {
      throw DioExceptionMapper.map(e);
    } catch (e) {
      if (e is Failure) rethrow;
      throw const UnknownFailure();
    }
  }
}
