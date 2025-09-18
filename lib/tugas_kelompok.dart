import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pendaftaran_buku_perpustakaan/halaman_cetak.dart';

const List<String> list = <String>[
  '2000',
  '2001',
  '2002',
  '2003',
  '2004',
  '2005',
  '2006',
  '2007',
  '2008',
  '2009',
  '2010',
  '2011',
  '2012',
  '2013',
  '2014',
  '2015',
  '2016',
  '2017',
  '2018',
  '2019',
  '2020',
  '2021',
  '2022',
  '2023',
  '2024',
  '2025',
];

class DropdownMenuExample extends StatefulWidget {
  const DropdownMenuExample({super.key});

  @override
  State<DropdownMenuExample> createState() => _DropdownMenuExampleState();
}

class _DropdownMenuExampleState extends State<DropdownMenuExample> {
  String dropdownValue = list.first;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text('Pilih Tahun Terbit :'),
        DropdownMenu<String>(
          initialSelection: list.first,
          onSelected: (String? value) {
            setState(() {
              dropdownValue = value!;
            });
          },
          dropdownMenuEntries: list.map<DropdownMenuEntry<String>>((
            String value,
          ) {
            return DropdownMenuEntry<String>(value: value, label: value);
          }).toList(),
        ),
      ],
    );
  }
}

enum Jenis { fiksi, nonFiksi, edukasi, komik, horor }

class RadioExample extends StatefulWidget {
  const RadioExample({super.key});

  @override
  State<RadioExample> createState() => _RadioExampleState();
}

class _RadioExampleState extends State<RadioExample> {
  Jenis? _jenisBuku = Jenis.fiksi;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: <Widget>[
          const Text('Pilih Jenis Buku:', style: TextStyle(fontSize: 24)),
          const SizedBox(height: 20),
          ListTile(
            title: const Text('Fiksi'),
            leading: Radio<Jenis>(
              value: Jenis.fiksi,
              groupValue: _jenisBuku,
              onChanged: (Jenis? value) {
                setState(() {
                  _jenisBuku = value;
                });
              },
            ),
          ),
          ListTile(
            title: const Text('Non Fiksi'),
            leading: Radio<Jenis>(
              value: Jenis.nonFiksi,
              groupValue: _jenisBuku,
              onChanged: (Jenis? value) {
                setState(() {
                  _jenisBuku = value;
                });
              },
            ),
          ),
          ListTile(
            title: const Text('Edukasi'),
            leading: Radio<Jenis>(
              value: Jenis.edukasi,
              groupValue: _jenisBuku,
              onChanged: (Jenis? value) {
                setState(() {
                  _jenisBuku = value;
                });
              },
            ),
          ),
          ListTile(
            title: const Text('Komik'),
            leading: Radio<Jenis>(
              value: Jenis.komik,
              groupValue: _jenisBuku,
              onChanged: (Jenis? value) {
                setState(() {
                  _jenisBuku = value;
                });
              },
            ),
          ),
          ListTile(
            title: const Text('Horor'),
            leading: Radio<Jenis>(
              value: Jenis.horor,
              groupValue: _jenisBuku,
              onChanged: (Jenis? value) {
                setState(() {
                  _jenisBuku = value;
                });
              },
            ),
          ),
        ],
      ),
    );
  }
}

const List<String> listBahasa = <String>[
  'Bahasa Indonesia',
  'Bahasa Inggris',
  'Bahasa Jepang',
  'Bahasa Jerman',
];

class Dropdown extends StatefulWidget {
  const Dropdown({super.key});

  @override
  State<Dropdown> createState() => _DropdownButtonState();
}

class _DropdownButtonState extends State<Dropdown> {
  String dropdownValue = list.first;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Pilih Bahasa Buku",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          DropdownMenu<String>(
            initialSelection: list.first,
            onSelected: (String? value) {
              setState(() {
                dropdownValue = value!;
              });
            },
            dropdownMenuEntries: list.map<DropdownMenuEntry<String>>((
              String value,
            ) {
              return DropdownMenuEntry<String>(value: value, label: value);
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class Ketersediaan extends StatefulWidget {
  const Ketersediaan({super.key});

  @override
  State<Ketersediaan> createState() => _SwitchexampleState();
}

class _SwitchexampleState extends State<Ketersediaan> {
  bool _isSwitched = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Ketersediaan dalam bentuk ebook : ${_isSwitched ? "Ya" : "Tidak"}',
        ),
        Switch(
          value: _isSwitched,
          activeColor: Colors.blue,
          onChanged: (bool value) {
            setState(() {
              _isSwitched = value;
            });
          },
        ),
      ],
    );
  }
}

class FloatingActionButtonExample extends StatefulWidget {
  const FloatingActionButtonExample({super.key});

  @override
  State<FloatingActionButtonExample> createState() =>
      _FloatingActionButtonExampleState();
}

class _FloatingActionButtonExampleState
    extends State<FloatingActionButtonExample> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 20),
        ElevatedButton(onPressed: () {}, child: const Text('Kirim')),
      ],
    );
  }
}

// form

class FormPage extends StatefulWidget {
  const FormPage({super.key});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final judulController = TextEditingController();
  final pengarangController = TextEditingController();
  final penerbitController = TextEditingController();
  final halamanController = TextEditingController();
  final sinopsisController = TextEditingController();
  final catatanTambahan = TextEditingController();

  String tahunTerbit = list.first;
  Jenis? jenisBuku = Jenis.fiksi;
  String bahasa = listBahasa.first;
  bool ebook = false;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 58, 203, 255)),
      ),
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue,
          title: const Center(
            child: Text('Aplikasi Pendaftaran Buku Perpustakaan'),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(80, 50, 80, 30),
          children: [
            const Text(
              'Silahkan isi form berikut',
              style: TextStyle(
                fontSize: 20,
                color: Color.fromARGB(255, 40, 176, 250),
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 15),
            TextField(
              controller: judulController,
              decoration: const InputDecoration(labelText: 'Judul Buku'),
            ),
            SizedBox(height: 25),
            TextField(
              controller: pengarangController,
              decoration: const InputDecoration(labelText: 'Pengarang'),
            ),
            SizedBox(height: 25),
            TextField(
              controller: penerbitController,
              decoration: const InputDecoration(labelText: 'Penerbit'),
            ),
            SizedBox(height: 25),
            //  Tahun Terbit
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Pilih Tahun Terbit:"),
                DropdownButton<String>(
                  value: tahunTerbit,
                  items: list.map((e) {
                    return DropdownMenuItem(value: e, child: Text(e));
                  }).toList(),
                  onChanged: (val) {
                    setState(() {
                      tahunTerbit = val!;
                    });
                  },
                ),
              ],
            ),
            //  Tahun Terbit
            SizedBox(height: 25),
            //  Jenis Buku
            Column(
              children: Jenis.values.map((j) {
                return RadioListTile<Jenis>(
                  title: Text(j.toString().split('.').last),
                  value: j,
                  groupValue: jenisBuku,
                  onChanged: (val) {
                    setState(() {
                      jenisBuku = val;
                    });
                  },
                );
              }).toList(),
            ),
            //  Jenis Buku
            SizedBox(height: 25),
            // Dropdown Bahasa Buku
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Bahasa Buku:"),
                DropdownButton<String>(
                  value: bahasa,
                  items: listBahasa.map((e) {
                    return DropdownMenuItem(value: e, child: Text(e));
                  }).toList(),
                  onChanged: (val) {
                    setState(() {
                      bahasa = val!;
                    });
                  },
                ),
              ],
            ),
            // Bahasa Buku
            SizedBox(height: 25),
            // Halaman Buku
            TextField(
              controller: halamanController,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: const InputDecoration(
                labelText: 'Jumlah Halaman Buku',
              ),
            ),
            // Halaman Buku
            SizedBox(height: 25),
            // E-book
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Ketersediaan ebook: ${ebook ? "Ya" : "Tidak"}"),
                Switch(
                  value: ebook,
                  onChanged: (val) {
                    setState(() {
                      ebook = val;
                    });
                  },
                ),
              ],
            ),
            // E-book
            SizedBox(height: 25),
            // Sinopsis
            TextField(
              controller: sinopsisController,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Sinopsis',
              ),
            ),
            // Sinopsis
            SizedBox(height: 25),
            // catatan tambahan
            TextField(
              controller: catatanTambahan,
              maxLines: 3,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Catatan Tambahan',
              ),
            ),
            // catatan tambahan
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => HalamanCetak(
                      judul: judulController.text,
                      pengarang: pengarangController.text,
                      penerbit: penerbitController.text,
                      tahunTerbit: tahunTerbit,
                      jenisBuku: jenisBuku!,
                      bahasa: bahasa,
                      halaman: halamanController.text,
                      ebook: ebook,
                      sinopsis: sinopsisController.text,
                      catatan: catatanTambahan.text,
                    ),
                  ),
                );
              },
              child: const Text("Kirim",style: TextStyle(color: Colors.white),),
              style: ElevatedButton.styleFrom(
                backgroundColor: Color.fromARGB(255, 40, 176, 250),
              ),
            ),
          ],
        ),
      ),
    );
  }
}



// 1. Judul Buku  
// 2. Nama Pengarang 
// 3. Penerbit  
// 4. Tahun Terbit
// 5. Genre Buku
// 6. Bahasa Buku
// 7. Jumlah Halaman 
// 8. Ketersediaan dalam Format Digital (PDF, e-Book)
// 9. Sinopsis
// 10. Catatan tambahan 
// 11. Simpan Data 


// Dias : 10,11
// Bima : 5,7,3
// Rossy: 2,8
// Cherril: 6,1
// Rena:9,4