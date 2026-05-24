import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'latihan.dart';
import 'latihan_kondisional.dart';
import 'latihan_perulangan.dart';
import 'latihan_fungsi.dart';
import 'login_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  List<String> unlockedLessons = ['Variabel'];
  List<Map<String, dynamic>> allLessons = [];

  @override
  void initState() {
    super.initState();
    _loadLessons();
  }

  void _loadLessons() {
    setState(() {
      allLessons = [
        {'title': 'Variabel', 'icon': Icons.code, 'unlocked': unlockedLessons.contains('Variabel')},
        {'title': 'Kondisional', 'icon': Icons.compare_arrows, 'unlocked': unlockedLessons.contains('Kondisional')},
        {'title': 'Perulangan', 'icon': Icons.loop, 'unlocked': unlockedLessons.contains('Perulangan')},
        {'title': 'Fungsi', 'icon': Icons.functions, 'unlocked': unlockedLessons.contains('Fungsi')},
      ];
    });
  }

  Future<void> _unlockNextLesson(String currentLesson) async {
    final nextMap = {
      'Variabel': 'Kondisional',
      'Kondisional': 'Perulangan',
      'Perulangan': 'Fungsi',
    };

    final nextLesson = nextMap[currentLesson];
    if (nextLesson != null && !unlockedLessons.contains(nextLesson)) {
      setState(() {
        unlockedLessons.add(nextLesson);
      });
    }

    _loadLessons();
  }

  void _onLessonTap(String title) async {
    bool? completed = false;

    if (title == 'Variabel') {
      completed = await Navigator.push(context, MaterialPageRoute(builder: (_) => const LatihanPage()));
    } else if (title == 'Kondisional') {
      completed = await Navigator.push(context, MaterialPageRoute(builder: (_) => const LatihanKondisionalPage()));
    } else if (title == 'Perulangan') {
      completed = await Navigator.push(context, MaterialPageRoute(builder: (_) => const LatihanPerulanganPage()));
    } else if (title == 'Fungsi') {
      completed = await Navigator.push(context, MaterialPageRoute(builder: (_) => const LatihanFungsiPage()));
    }

    if (completed == true) {
      await _unlockNextLesson(title);
    }
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Log Out"),
        content: const Text("Apakah kamu yakin ingin keluar?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: const Text("Log Out", style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showProfileMenu() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircleAvatar(
              radius: 40,
              backgroundImage: AssetImage('assets/profile.jpg'),
            ),
            const SizedBox(height: 16),
            const Text('Firaz Rajief', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ElevatedButton.icon(
              onPressed: _showLogoutDialog,
              icon: const Icon(Icons.logout),
              label: const Text("Log Out"),
              style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), // Biru muda lembut
      appBar: AppBar(
        backgroundColor: const Color(0xFF1565C0), // Biru tua
        elevation: 0,
        title: Row(
          children: [
            Image.asset('assets/sandbox.png', height: 35, width: 35),
            const SizedBox(width: 8),
            Text(
              'SANDBOX',
              style: GoogleFonts.baloo2(fontWeight: FontWeight.bold, color: Colors.white, fontSize: 25),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                unlockedLessons = ['Variabel'];
              });
              _loadLessons();
            },
            icon: const Icon(Icons.restart_alt, color: Colors.white),
            tooltip: 'Reset Progress',
          ),
          GestureDetector(
            onTap: _showProfileMenu,
            child: const Padding(
              padding: EdgeInsets.only(right: 16.0),
              child: CircleAvatar(
                backgroundImage: AssetImage('assets/profile.jpg'),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Selamat datang, Codingers 💙',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 16),
            const Text(
              'Learning Series kali ini...',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.only(bottom: 20),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.0,
                ),
                itemCount: allLessons.length,
                itemBuilder: (context, index) {
                  final lesson = allLessons[index];
                  return GestureDetector(
                    onTap: lesson['unlocked'] ? () => _onLessonTap(lesson['title']) : null,
                    child: Card(
                      elevation: 4,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      color: lesson['unlocked'] ? Colors.white : Colors.grey[100],
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              lesson['icon'],
                              size: 40,
                              color: lesson['unlocked'] ? Colors.blue : Colors.grey,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              lesson['title'],
                              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 8),
                            Icon(
                              lesson['unlocked'] ? Icons.lock_open : Icons.lock,
                              color: lesson['unlocked'] ? Colors.blue : Colors.blueGrey,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            const Center(
              child: Text(
                '© 2025 SANDBOX. Copyright by Firaz Rajief',
                style: TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
