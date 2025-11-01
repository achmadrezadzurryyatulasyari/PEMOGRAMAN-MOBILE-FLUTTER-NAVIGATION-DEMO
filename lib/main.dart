import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Kampus Navigation',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        fontFamily: 'Roboto',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  static final List<Widget> _pages = <Widget>[
    const DashboardPage(),
    const CoursePage(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sisem Informasi App'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: 'Tentang Aplikasi',
            onPressed: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutPage()),
              );
              if (result != null && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Pesan: $result')),
                );
              }
            },
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: _pages[_selectedIndex],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.school_outlined),
            selectedIcon: Icon(Icons.school),
            label: 'Mata Kuliah',
          ),
        ],
      ),
    );
  }
}

// Halaman Dashboard menampilkan info mahasiswa dan daftar kegiatan kampus.
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> kegiatan = [
      'Sistem Informasi Festifal',
      'Workshop Sistem Informasi',
      'Pameran Inovasi Mahasiswa',
      'Festival Kampus Merdeka',
    ];

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.indigo, Colors.blueAccent],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const CircleAvatar(
            radius: 48,
            backgroundImage: AssetImage('assets/Gamba.r WhatsApp 2025-09-14 pukul 12.21.04_5f4ec070.jpg'),
          ),
          const SizedBox(height: 12),
          const Text(
            'Halo, Achmad Reza!',
            style: TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Mahasiswa Universitas Islam Negeri Sulthan Thaha Saifuddin Jambi',
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 20),
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            child: ListTile(
              leading: const Icon(Icons.event, color: Colors.indigo),
              title: const Text('Kirim Data ke Detail Kegiatan'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const DetailsPage(
                      title: 'Kegiatan Kampus',
                      content: 'Informasi kegiatan kampus terkini',
                    ),
                  ),
                );
                if (result != null && context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Detail Page: $result')),
                  );
                }
              },
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Daftar Kegiatan Kampus:',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
          ),
          const SizedBox(height: 8),
          ...kegiatan.map(
                (e) => Card(
              child: ListTile(
                leading: const Icon(Icons.star_outline, color: Colors.indigo),
                title: Text(e),
                subtitle: const Text('Klik untuk detail kegiatan'),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => DetailsPage(
                        title: e,
                        content: 'Kegiatan ini diadakan untuk meningkatkan kreativitas mahasiswa.',
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// Halaman Mata Kuliah (menggunakan BottomNavigationBar)
class CoursePage extends StatelessWidget {
  const CoursePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> courses = [
      'Pemrograman Mobile',
      'Rekaya Perangkat Lunak',
      'Testing dan Implementasi',
      'Technopreneurship',
    ];

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Mata Kuliah Semester Ini',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: ListView.builder(
              itemCount: courses.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  child: ListTile(
                    leading: const Icon(Icons.book, color: Colors.indigo),
                    title: Text(courses[index]),
                    subtitle: const Text('Dosen: Belum Ditentukan'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// Halaman Detail (menerima data dari halaman sebelumnya)
class DetailsPage extends StatelessWidget {
  final String title;
  final String content;

  const DetailsPage({super.key, required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(content, style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.thumb_up),
              label: const Text('Suka dan Kembali'),
              onPressed: () => Navigator.pop(context, 'disukai 👍'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Kembali tanpa data'),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman Tentang Aplikasi
class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tentang Program Studi'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Sistem Informasi App', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text('Aplikasi ini dibuat untuk memudahkan mahasiswa dalam mengakses informasi Prodi dan kegiatan akademik.'),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali ke Beranda'),
              onPressed: () => Navigator.pop(context, 'Terima kasih dari About Page!'),
            ),
          ],
        ),
      ),
    );
  }
}