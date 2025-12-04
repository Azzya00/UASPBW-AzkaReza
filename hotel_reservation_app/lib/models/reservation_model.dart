class Reservation {
  final String id;
  final String roomName;
  final String roomImage;
  final String checkIn;
  final String checkOut;
  final int total;

  Reservation({required this.id, required this.roomName, required this.roomImage, required this.checkIn, required this.checkOut, required this.total});

  factory Reservation.fromJson(Map<String,dynamic> j) => Reservation(
    id: j['id'].toString(),
    roomName: j['room_name'] ?? '',
    roomImage: j['room_image'] ?? '',
    checkIn: j['check_in'] ?? '',
    checkOut: j['check_out'] ?? '',
    total: int.tryParse(j['total_price'].toString()) ?? 0,
  );
}
