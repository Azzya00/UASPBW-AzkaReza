import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/room_model.dart';
import '../models/reservation_model.dart';

class ApiService {
  static const String BASE_URL = "http://localhost/hotel_api";
 // sesuaikan

  static Future<List<Room>> getRooms() async {
    final res = await http.get(Uri.parse("$BASE_URL/get_rooms.php"));
    final list = jsonDecode(res.body) as List;
    return list.map((e) => Room.fromJson(e)).toList();
  }

  static Future<Room> getRoomDetail(String id) async {
    final res = await http.get(Uri.parse("$BASE_URL/get_room_detail.php?id=$id"));
    final data = jsonDecode(res.body);
    return Room.fromJson(data);
  }

  static Future<Map<String,dynamic>> register(String name, String email, String password) async {
    final res = await http.post(Uri.parse("$BASE_URL/register.php"), body: {"name": name, "email": email, "password": password});
    return jsonDecode(res.body);
  }

  static Future<Map<String,dynamic>> login(String email, String password) async {
    final res = await http.post(Uri.parse("$BASE_URL/login.php"), body: {"email": email, "password": password});
    return jsonDecode(res.body);
  }

  static Future<Map<String,dynamic>> reserve(Map<String,String> body) async {
    final res = await http.post(Uri.parse("$BASE_URL/reserve.php"), body: body);
    return jsonDecode(res.body);
  }

  static Future<List<Reservation>> getUserReservations(String userId) async {
    final res = await http.get(Uri.parse("$BASE_URL/get_user_reservations.php?user_id=$userId"));
    final list = jsonDecode(res.body) as List;
    return list.map((e) => Reservation.fromJson(e)).toList();
  }
}
