import 'package:flutter/material.dart';
import 'package:pendaftaran_buku_perpustakaan/tugas_kelompok.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pendaftaran Buku Perpustakaan',
      home: FormPage(),
    );
  }
}

