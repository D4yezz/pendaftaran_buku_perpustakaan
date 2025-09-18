import 'package:flutter/material.dart';

class TerimaKasih extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Terima Kasih Telah Menjadi Donatur🤩✨",
              style: TextStyle(fontSize: 26,color: Color.fromARGB(255, 0, 92, 163),fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            const Text(
              "Semoga Bermanfaat untuk Semua Orang 🥰❤️‍🩹",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Keluar",style: TextStyle(color: Colors.white),),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 240, 0, 0),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
