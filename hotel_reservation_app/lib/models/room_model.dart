class Room {
  final String id;
  final String name;
  final String description;
  final int price;
  final String image;

  Room({required this.id, required this.name, required this.description, required this.price, required this.image});

  factory Room.fromJson(Map<String,dynamic> j) => Room(
    id: j['id'].toString(),
    name: j['name'] ?? '',
    description: j['description'] ?? '',
    price: int.tryParse(j['price'].toString()) ?? 0,
    image: j['image'] ?? '',
  );
}
