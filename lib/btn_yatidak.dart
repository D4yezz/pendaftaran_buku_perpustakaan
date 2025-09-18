import 'package:flutter/material.dart';
import 'package:pendaftaran_buku_perpustakaan/terima_kasih.dart';

class HalamanPushReplacement extends StatelessWidget {
  const HalamanPushReplacement({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Apakah anda sudah yakin?',
            style: TextStyle(fontSize: 24),
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => TerimaKasih()),
                  );
                },
                child: const Text('Ya',style: TextStyle(color: Colors.white)),
                style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 89, 214, 0),
              ),
              ),
              SizedBox(width: 20),
              ElevatedButton(
              onPressed: () {
                Navigator.pop(context); 
              },
              child: const Text("Tidak",style: TextStyle(color: Colors.white),),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 240, 0, 0),
              ),
            ),
              // ElevatedButton(
              //   child: const Text("Tidak"),
              //   onPressed: () {
              //     Navigator.pushReplacement(
              //       context,
              //       MaterialPageRoute(builder: (context) => const FormPage()),
              //     );
              //   },
              // ),
            ],
          ),
        ],
      ),
    );
  }
}

// class HalamanTujuanBima extends StatelessWidget {
//   const HalamanTujuanBima({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Halaman bima')),
//       body: const Center(child: Text('Halaman bima')),
//     );
//   }
// }

// class HalamanTujuanCeril extends StatelessWidget {
//   const HalamanTujuanCeril({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Halaman ceril')),
//       body: const Center(child: Text('Halaman ceril')),
//     );
//   }
// }
