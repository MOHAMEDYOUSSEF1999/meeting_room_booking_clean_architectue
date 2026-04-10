import 'package:meeting_room_booking_mvvm/features/rooms/domain/entities/room.dart';

class RoomModel extends Room {
  const RoomModel({
    required super.id,
    required super.name,
    required super.capacity,
    super.imageUrl,
    super.location,
    super.description,
  });

  factory RoomModel.fromJson(Map<String, dynamic> json) {
    return RoomModel(
      id: json['id'] as int,
      name: json['name']?.toString() ?? 'Unnamed Room',
      capacity: _parseCapacity(json['capacity']),
      imageUrl: json['image']?.toString(),
      location: json['location']?.toString(),
      description: json['description']?.toString(),
    );
  }

  static int _parseCapacity(dynamic value) {
    if (value == null) return 0;
    if (value is int) return value;
    return int.tryParse(value.toString()) ?? 0;
  }
}
