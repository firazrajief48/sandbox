import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LatihanFungsiPage extends StatefulWidget {
  const LatihanFungsiPage({super.key});

  @override
  State<LatihanFungsiPage> createState() => _LatihanFungsiPageState();
}

class _LatihanFungsiPageState extends State<LatihanFungsiPage> {
  final List<Map<String, dynamic>> soal = [
    {
      'pertanyaan': '1. Fungsi di Dart dideklarasikan menggunakan kata kunci apa?',
      'opsi': ['func', 'method', 'function', 'void'],
      'jawaban': 'void',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '2. Manakah contoh deklarasi fungsi yang benar di Dart?',
      'opsi': [
        'function hitung() {}',
        'int hitung() {}',
        'hitung() function {}',
        'void = hitung()'
      ],
      'jawaban': 'int hitung() {}',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '3. Fungsi `void` artinya?',
      'opsi': [
        'Mengembalikan nilai integer',
        'Tidak mengembalikan nilai',
        'Fungsi yang tidak digunakan',
        'Fungsi yang error'
      ],
      'jawaban': 'Tidak mengembalikan nilai',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '4. Apa hasil dari kode: `int tambah(int a, int b) { return a + b; }` lalu dipanggil `tambah(2, 3)`?',
      'opsi': ['2', '3', '5', 'Error'],
      'jawaban': '5',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '5. Di bawah ini yang merupakan parameter fungsi adalah?',
      'opsi': ['int', 'return', 'a, b', 'void'],
      'jawaban': 'a, b',
      'jawabanDipilih': null,
    },
  ];

  void submitJawaban() async {
    bool semuaSudahDijawab =
        soal.every((item) => item['jawabanDipilih'] != null);

    if (!semuaSudahDijawab) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap jawab semua soal terlebih dahulu!'),
          backgroundColor: Colors.redAccent,
        ),
      );
      return;
    }

    int benar = 0;
    for (var item in soal) {
      if (item['jawabanDipilih'] == item['jawaban']) {
        benar++;
      }
    }

    int salah = soal.length - benar;
    double nilai = (benar / soal.length) * 100;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('latihan_fungsi_selesai', true);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1976D2), Color(0xFF0D47A1)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.emoji_events, color: Colors.white, size: 64),
              const SizedBox(height: 16),
              Text(
                'Latihan Selesai!',
                style: GoogleFonts.baloo2(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Benar: $benar\nSalah: $salah\nNilai: ${nilai.toStringAsFixed(1)}',
                style: GoogleFonts.baloo2(
                  fontSize: 18,
                  color: Colors.white70,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Color(0xFF0D47A1),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () {
                  Navigator.pop(context); // tutup dialog
                  Navigator.pop(context, true); // kembali ke dashboard
                },
                icon: const Icon(Icons.home),
                label: const Text('Selesai'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0D47A1),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0D47A1),
        elevation: 0,
        title: Row(
          children: [
            Image.asset('assets/sandbox.png', height: 32, width: 32),
            const SizedBox(width: 8),
            Text(
              'LATIHAN - FUNGSI',
              style: GoogleFonts.baloo2(
                fontWeight: FontWeight.bold,
                color: Colors.white,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      body: Container(
        padding: const EdgeInsets.all(16),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ...soal.map((item) {
                int index = soal.indexOf(item);
                return Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF1F8FF),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.blue.withOpacity(0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item['pertanyaan'],
                        style: GoogleFonts.baloo2(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF0D47A1),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...item['opsi'].map<Widget>((opsi) {
                        return RadioListTile<String>(
                          title: Text(
                            opsi,
                            style: GoogleFonts.baloo2(fontSize: 15),
                          ),
                          activeColor: const Color(0xFF0D47A1),
                          value: opsi,
                          groupValue: item['jawabanDipilih'],
                          onChanged: (value) {
                            setState(() {
                              soal[index]['jawabanDipilih'] = value;
                            });
                          },
                        );
                      }).toList(),
                    ],
                  ),
                );
              }).toList(),
              const SizedBox(height: 16),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0D47A1),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  textStyle: GoogleFonts.baloo2(
                      fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: submitJawaban,
                child: const Text('Kirim Jawaban'),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
