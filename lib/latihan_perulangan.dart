import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LatihanPerulanganPage extends StatefulWidget {
  const LatihanPerulanganPage({super.key});

  @override
  State<LatihanPerulanganPage> createState() => _LatihanPerulanganPageState();
}

class _LatihanPerulanganPageState extends State<LatihanPerulanganPage> {
  final List<Map<String, dynamic>> soal = [
    {
      'pertanyaan': '1. Manakah contoh perulangan for di Dart?',
      'opsi': [
        'if (x > 5) {}',
        'for (int i = 0; i < 5; i++) {}',
        'while (x < 10) {}',
        'switch (x) {}'
      ],
      'jawaban': 'for (int i = 0; i < 5; i++) {}',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '2. Apa fungsi dari perulangan?',
      'opsi': [
        'Menghentikan program',
        'Menjalankan kode berulang kali',
        'Menyimpan data',
        'Mengimpor library'
      ],
      'jawaban': 'Menjalankan kode berulang kali',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '3. Manakah yang merupakan perulangan while?',
      'opsi': [
        'for (var i in angka) {}',
        'while (i < 10) { i++; }',
        'do {} while (x > 5);',
        'if (x == 1) {}'
      ],
      'jawaban': 'while (i < 10) { i++; }',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '4. Kapan kita menggunakan do-while?',
      'opsi': [
        'Saat kita tidak ingin mengulang',
        'Saat kondisi harus dicek dulu sebelum kode dijalankan',
        'Saat ingin kode dijalankan minimal sekali',
        'Saat membuat class'
      ],
      'jawaban': 'Saat ingin kode dijalankan minimal sekali',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '5. Manakah contoh perulangan for-in di Dart?',
      'opsi': [
        'for (i = 0; i < 5; i++) {}',
        'for (var item in daftar) {}',
        'while (true) {}',
        'if (item == 1) {}'
      ],
      'jawaban': 'for (var item in daftar) {}',
      'jawabanDipilih': null,
    },
  ];

  void submitJawaban() async {
    bool semuaSudahDijawab = soal.every((item) => item['jawabanDipilih'] != null);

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
    await prefs.setBool('latihan_perulangan_selesai', true);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFFFFF8E1),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.emoji_events, color: Colors.amber, size: 64),
              const SizedBox(height: 16),
              Text(
                'Latihan Selesai!',
                style: GoogleFonts.baloo2(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.brown,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Benar: $benar\nSalah: $salah\nNilai: ${nilai.toStringAsFixed(1)}',
                style: GoogleFonts.baloo2(
                  fontSize: 18,
                  color: Colors.black87,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () {
                  Navigator.pop(context); // Tutup dialog
                  Navigator.pop(context, true); // Kembali ke dashboard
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
      backgroundColor: const Color(0xFFFFF8E1),
      appBar: AppBar(
        backgroundColor: Colors.amber,
        elevation: 0,
        title: Row(
          children: [
            Image.asset('assets/sandbox.png', height: 32, width: 32),
            const SizedBox(width: 8),
            Text(
              'LATIHAN - PERULANGAN',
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
          color: Color(0xFFFFFDE7),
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
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.amber.withOpacity(0.2),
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
                          color: Colors.amber[800],
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...item['opsi'].map<Widget>((opsi) {
                        return RadioListTile<String>(
                          title: Text(
                            opsi,
                            style: GoogleFonts.baloo2(fontSize: 15),
                          ),
                          activeColor: Colors.amber,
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
                onPressed: submitJawaban,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber[800],
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                ),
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
