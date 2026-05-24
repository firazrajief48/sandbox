import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LatihanKondisionalPage extends StatefulWidget {
  const LatihanKondisionalPage({super.key});

  @override
  State<LatihanKondisionalPage> createState() => _LatihanKondisionalPageState();
}

class _LatihanKondisionalPageState extends State<LatihanKondisionalPage> {
  final List<Map<String, dynamic>> soal = [
    {
      'pertanyaan': '1. Apa keyword yang digunakan untuk percabangan di Dart?',
      'opsi': ['for', 'if', 'switch', 'case'],
      'jawaban': 'if',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '2. Bagaimana cara mengecek apakah nilai a lebih besar dari b?',
      'opsi': ['a == b', 'a < b', 'a > b', 'a != b'],
      'jawaban': 'a > b',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '3. Pilih sintaks if-else yang benar di Dart.',
      'opsi': [
        'if (x == 10) { print("OK") } else { print("NO") }',
        'if x == 10 then print("OK")',
        'if (x == 10) { print("OK"); } else { print("NO"); }',
        'if (x = 10) { print("OK"); }'
      ],
      'jawaban': 'if (x == 10) { print("OK"); } else { print("NO"); }',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan':
          '4. Apa hasil dari kode berikut?\nint a = 5;\nif (a > 3) print("Besar"); else print("Kecil");',
      'opsi': ['Besar', 'Kecil', 'Error', 'Tidak ada output'],
      'jawaban': 'Besar',
      'jawabanDipilih': null,
    },
    {
      'pertanyaan': '5. Keyword apa yang digunakan untuk multi kondisi selain if-else?',
      'opsi': ['for', 'while', 'switch', 'break'],
      'jawaban': 'switch',
      'jawabanDipilih': null,
    },
  ];

  void submitJawaban() {
    bool semuaTerjawab = soal.every((item) => item['jawabanDipilih'] != null);

    if (!semuaTerjawab) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Harap jawab semua soal terlebih dahulu!'),
          backgroundColor: Colors.red,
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

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.assessment, color: Colors.green, size: 60),
              const SizedBox(height: 16),
              Text(
                'Latihan Selesai',
                style: GoogleFonts.baloo2(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Text(
                'Benar: $benar\nSalah: $salah\nNilai: ${nilai.toStringAsFixed(1)}',
                style: GoogleFonts.baloo2(fontSize: 16, color: Colors.black54),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context, true);
                },
                icon: const Icon(Icons.check),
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
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 2,
        iconTheme: const IconThemeData(color: Colors.green),
        title: Row(
          children: [
            Image.asset('assets/sandbox.png', height: 28),
            const SizedBox(width: 8),
            Text(
              'Latihan Kondisional',
              style: GoogleFonts.baloo2(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ...soal.map((item) {
                int index = soal.indexOf(item);
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 20),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['pertanyaan'],
                          style: GoogleFonts.baloo2(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.green[800],
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...item['opsi'].map<Widget>((opsi) {
                          return RadioListTile<String>(
                            title: Text(
                              opsi,
                              style: GoogleFonts.baloo2(fontSize: 15),
                            ),
                            activeColor: Colors.green,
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
                  ),
                );
              }).toList(),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
                  textStyle: GoogleFonts.baloo2(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                onPressed: submitJawaban,
                icon: const Icon(Icons.send),
                label: const Text('Kirim Jawaban'),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
}
