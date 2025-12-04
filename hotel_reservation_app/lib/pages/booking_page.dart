import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/room_model.dart';
import '../services/api_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BookingPage extends StatefulWidget {
  final Room room;
  const BookingPage({super.key, required this.room});

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  DateTime? checkIn;
  DateTime? checkOut;
  bool loading = false;

  Future pickDate({required bool isCheckIn}) async {
    DateTime initial = DateTime.now().add(const Duration(days: 1));
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => isCheckIn ? checkIn = picked : checkOut = picked);
    }
  }

  int calcNights() {
    if (checkIn == null || checkOut == null) return 0;
    return checkOut!.difference(checkIn!).inDays <= 0
        ? 0
        : checkOut!.difference(checkIn!).inDays;
  }

  int calcTotal() {
    int nights = calcNights();
    if (nights == 0) return 0;

    int roomTotal = widget.room.price * nights;
    int mealPerDay = 0;
    int vip = 0;

    if (widget.room.name.toLowerCase() == 'special') mealPerDay = 50000;
    if (widget.room.name.toLowerCase() == 'deluxe') {
      mealPerDay = 50000;
      vip = 150000;
    }

    int services = (mealPerDay * nights) + vip;
    return roomTotal + services;
  }

  submit() async {
    if (checkIn == null || checkOut == null || calcNights() == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Pilih tanggal check-in & check-out (check-out harus setelah check-in)"),
        ),
      );
      return;
    }

    setState(() => loading = true);
    final prefs = await SharedPreferences.getInstance();
    final userId = prefs.getString('user_id');

    if (userId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Silakan login terlebih dahulu")),
      );
      setState(() => loading = false);
      return;
    }

    final total = calcTotal().toString();

    final res = await ApiService.reserve({
      "user_id": userId,
      "room_id": widget.room.id,
      "check_in": DateFormat('yyyy-MM-dd').format(checkIn!),
      "check_out": DateFormat('yyyy-MM-dd').format(checkOut!),
      "total_price": total
    });

    setState(() => loading = false);

    if (res['status'] == 'success') {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text("Reservasi berhasil")));
      Navigator.pop(context);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal: ${res['message'] ?? 'Error'}")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final nights = calcNights();
    final total = calcTotal();

    return Scaffold(
      appBar: AppBar(
        title: Text("Pesan ${widget.room.name}"),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.teal, Colors.blue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),

      backgroundColor: const Color(0xFFF4F6F9),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            // ===== CARD DETAIL BOOKING =====
            Card(
              elevation: 5,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  children: [
                    ListTile(
                      title: const Text("Check-in"),
                      subtitle: Text(
                        checkIn == null
                            ? "-"
                            : DateFormat.yMMMMd().format(checkIn!),
                      ),
                      trailing: TextButton(
                        onPressed: () => pickDate(isCheckIn: true),
                        child: const Text("Pilih"),
                      ),
                    ),
                    ListTile(
                      title: const Text("Check-out"),
                      subtitle: Text(
                        checkOut == null
                            ? "-"
                            : DateFormat.yMMMMd().format(checkOut!),
                      ),
                      trailing: TextButton(
                        onPressed: () => pickDate(isCheckIn: false),
                        child: const Text("Pilih"),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Malam: $nights"),
                        Text(
                          "Total: Rp $total",
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            // ===== BUTTON SUBMIT =====
            loading
                ? const CircularProgressIndicator()
                : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: submit,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        backgroundColor: Colors.teal,
                      ),
                      child: const Text(
                        "Konfirmasi Pesanan",
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
