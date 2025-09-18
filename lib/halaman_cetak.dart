import 'package:flutter/material.dart';
import 'package:pendaftaran_buku_perpustakaan/btn_yatidak.dart';
import 'package:pendaftaran_buku_perpustakaan/tugas_kelompok.dart';

class HalamanCetak extends StatelessWidget {
  final String judul;
  final String pengarang;
  final String penerbit;
  final String tahunTerbit;
  final Jenis jenisBuku;
  final String bahasa;
  final String halaman;
  final bool ebook;
  final String sinopsis;
  final String catatan;

  const HalamanCetak({
    super.key,
    required this.judul,
    required this.pengarang,
    required this.penerbit,
    required this.tahunTerbit,
    required this.jenisBuku,
    required this.bahasa,
    required this.halaman,
    required this.ebook,
    required this.sinopsis,
    required this.catatan,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: 
          Padding(
            padding: const EdgeInsets.fromLTRB(100, 20, 100, 20),
            child: ListView(
              children: [
                Center(
                  child: Text('Data Buku', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold,color: Color.fromARGB(255, 0, 137, 243))),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Judul: $judul'),
                    Text('Pengarang: $pengarang'),
                    Text('Penerbit: $penerbit'),
                    Text('Tahun Terbit: $tahunTerbit'),
                    Text('Jenis Buku: ${jenisBuku.name}'),
                    Text('Bahasa: $bahasa'),
                    Text('Jumlah Halaman: $halaman'),
                    Text('E-book: ${ebook ? "Ya" : "Tidak"}'),
                    Text('Sinopsis: $sinopsis'),
                    Text('Catatan: $catatan'),
                    SizedBox(height: 20,),
                    HalamanPushReplacement()
                  ],
                ),
              ],
            ),
          ),
      );
  }
}
