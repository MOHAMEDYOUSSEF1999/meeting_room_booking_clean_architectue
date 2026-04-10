import 'package:dio/dio.dart';
import 'package:meeting_room_booking_mvvm/core/constants/app_constants.dart';
import 'package:meeting_room_booking_mvvm/core/network/network_client.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/data/models/room_model.dart';

abstract class RoomsRemoteDataSource {
  Future<List<RoomModel>> getRooms();
}

class RoomsRemoteDataSourceImpl implements RoomsRemoteDataSource {
  final Dio dio;

  RoomsRemoteDataSourceImpl({Dio? dio}) : dio = dio ?? NetworkClient.instance;

  @override
  Future<List<RoomModel>> getRooms() async {
    final response = await dio.get(AppConstants.roomsEndpoint);
    final data = response.data['data'] as List<dynamic>? ?? [];

    return data
        .map((json) => RoomModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
