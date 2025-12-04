import 'package:flutter/material.dart';
import '../models/room_model.dart';

class RoomCard extends StatelessWidget {
  final Room room;
  final VoidCallback onTap;
  const RoomCard({super.key, required this.room, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // image box - try load from network first fallback local asset
            Container(
              height: 170,
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
                image: DecorationImage(
                  image: NetworkImage(room.image.startsWith('http') ? room.image : "${ApiImagePrefix()}${room.image}"),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(room.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(room.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                    ]),
                  ),
                  Column(
                    children: [
                      Text("Rp ${room.price}", style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal)),
                      const SizedBox(height: 6),
                      ElevatedButton(onPressed: onTap, child: const Text("Pesan"))
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // helper to prefix images from API path
  String ApiImagePrefix(){
    // edit sesuai BASE_URL dan path image folder di PHP
    return "http://10.0.2.2/hotel_api/"; // sesuaikan
  }
}
