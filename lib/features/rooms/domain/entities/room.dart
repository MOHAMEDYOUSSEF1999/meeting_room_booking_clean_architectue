class Room {
  final int id;
  final String name;
  final int capacity;
  final String? imageUrl;
  final String? location;
  final String? description;

  const Room({
    required this.id,
    required this.name,
    required this.capacity,
    this.imageUrl,
    this.location,
    this.description,
  });
}
