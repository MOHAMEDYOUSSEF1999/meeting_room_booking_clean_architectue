import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meeting_room_booking_mvvm/core/errors/failures.dart';
import 'package:meeting_room_booking_mvvm/core/usecases/usecase.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/domain/usecases/get_rooms.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/presentation/cubit/rooms_state.dart';

class RoomsCubit extends Cubit<RoomsState> {
  final GetRooms getRooms;

  RoomsCubit({required this.getRooms}) : super(const RoomsInitial());

  Future<void> loadRooms() async {
    emit(const RoomsLoading());
    try {
      final rooms = await getRooms(const NoParams());
      emit(RoomsLoaded(rooms));
    } on Failure catch (e) {
      emit(RoomsError(e));
    } catch (e) {
      emit(const RoomsError(UnknownFailure()));
    }
  }
}
