import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LatihanPage extends StatefulWidget {
  const LatihanPage({super.key});

  @override
  State<LatihanPage> createState() => _LatihanPageState();
}

class _LatihanPageState extends State<LatihanPage> {
  final List<Map<String, dynamic>> soal = [
    {
      'pertanyaan': '1. Manakah yang termasuk deklarasi variabel di Dart?',
      'opsi': [
        'print("Hello");',
        'int usia = 20;',
        'for (int i=0; i<5; i++) {}',
        'if (true) {}'
      ],
      'jawaban': 'int usia = 20;',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '2. Tipe data apa yang cocok untuk menyimpan nilai "Halo"?',
      'opsi': ['int', 'bool', 'String', 'double'],
      'jawaban': 'String',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '3. Apa hasil dari kode: var a = 5 + 3;',
      'opsi': ['8', '53', 'Error', 'true'],
      'jawaban': '8',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '4. Variabel manakah yang bertipe boolean?',
      'opsi': [
        'var nama = "Ayu";',
        'var tinggi = 160.5;',
        'var aktif = true;',
        'var umur = 21;'
      ],
      'jawaban': 'var aktif = true;',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '5. Manakah nama variabel yang valid di Dart?',
      'opsi': ['2nama', 'nama_siswa', 'class', 'void'],
      'jawaban': 'nama_siswa',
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
    await prefs.setBool('latihan_variabel_selesai', true);

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Colors.orangeAccent, Colors.deepOrange],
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
                  foregroundColor: Colors.deepOrange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () {
                  Navigator.pop(context); // Tutup dialog
                },
                icon: const Icon(Icons.done),
                label: const Text('Selesai'),
              ),
            ],
          ),
        ),
      ),
    );

    Navigator.pop(context, true); // Kirim sinyal kembali bahwa latihan selesai
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepOrange,
      appBar: AppBar(
        backgroundColor: Colors.deepOrange,
        elevation: 0,
        title: Row(
          children: [
            Image.asset('assets/sandbox.png', height: 32, width: 32),
            const SizedBox(width: 8),
            Text(
              'LATIHAN - VARIABEL',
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
          color: Color(0xFFFFF3E0),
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
                        color: Colors.orange.withOpacity(0.2),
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
                          color: Colors.deepOrange,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ...item['opsi'].map<Widget>((opsi) {
                        return RadioListTile<String>(
                          title: Text(
                            opsi,
                            style: GoogleFonts.baloo2(fontSize: 15),
                          ),
                          activeColor: Colors.deepOrange,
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
              }),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: submitJawaban,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepOrange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: Text(
                  'Kirim Jawaban',
                  style: GoogleFonts.baloo2(fontWeight: FontWeight.bold, fontSize: 16),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
