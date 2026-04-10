import 'package:get_it/get_it.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/data/datasources/bookings_remote_data_source.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/data/repositories/booking_repository_impl.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/repositories/booking_repository.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/usecases/create_booking.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/domain/usecases/get_bookings_by_room.dart';
import 'package:meeting_room_booking_mvvm/features/bookings/presentation/cubit/booking_cubit.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/data/datasources/rooms_remote_data_source.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/data/repositories/room_repository_impl.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/domain/repositories/room_repository.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/domain/usecases/get_rooms.dart';
import 'package:meeting_room_booking_mvvm/features/rooms/presentation/cubit/rooms_cubit.dart';

final GetIt sl = GetIt.instance;

void setupDependencies() {
  sl.registerLazySingleton<RoomsRemoteDataSource>(
    () => RoomsRemoteDataSourceImpl(),
  );
  sl.registerLazySingleton<BookingsRemoteDataSource>(
    () => BookingsRemoteDataSourceImpl(),
  );

  sl.registerLazySingleton<RoomRepository>(
    () => RoomRepositoryImpl(remoteDataSource: sl()),
  );
  sl.registerLazySingleton<BookingRepository>(
    () => BookingRepositoryImpl(remoteDataSource: sl()),
  );

  sl.registerLazySingleton(() => GetRooms(sl()));
  sl.registerLazySingleton(() => GetBookingsByRoom(sl()));
  sl.registerLazySingleton(() => CreateBooking(sl()));

  sl.registerFactory<RoomsCubit>(() => RoomsCubit(getRooms: sl()));
  sl.registerFactory(
    () => BookingCubit(
      getBookingsByRoom: sl(),
      createBookingUseCase: sl(),
    ),
  );
}
