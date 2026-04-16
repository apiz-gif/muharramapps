import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import "package:muharramapps/calendar_page.dart";
import 'package:muharramapps/prayertime.dart';
import 'package:muharramapps/qibla_compass.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ms_MY', null);
  runApp(const MuharramApp());
}

class MuharramApp extends StatelessWidget {
  const MuharramApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Muharram AR Mobile App',
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('ms', 'MY'),
        Locale('en', 'US'),
      ],
      locale: const Locale('ms', 'MY'),
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0F766E)),
        scaffoldBackgroundColor: const Color(0xFFF7F4ED),
        useMaterial3: true,
      ),
      // MaterialApp hanya perlukan 'home'. 
      // FloatingActionButton dan BottomNav dialihkan ke dalam Scaffold di HomePage.
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      // PEMBETULAN: FloatingActionButton diletakkan di sini
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Tambah fungsi AR anda di sini
        },
        backgroundColor: const Color(0xFFF4B942), // Emas
        foregroundColor: const Color(0xFF12372A), // Emerald Green
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.view_in_ar_rounded, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      
      // PEMBETULAN: BottomNavigationBar diletakkan di sini
      bottomNavigationBar: _buildBottomNavigationBar(context),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bahagian Header / Hero
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: const Color(0xFF12372A),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Muharram App',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Aplikasi AR untuk waktu solat, acara, dan peringatan harian.',
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFF4B942),
                        foregroundColor: Colors.black87,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 14,
                        ),
                      ),
                      child: const Text('Mula Sekarang'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Akses Pantas',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: ListView(
                  children: [
                    HomeCard(
                      icon: Icons.calendar_today_rounded,
                      title: 'Kalendar',
                      subtitle: 'Lihat tarikh Masihi dan Hijrah dengan lengkap.',
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const CalendarPage()));
                      },
                    ),
                    const SizedBox(height: 16),
                    HomeCard(
                      icon: Icons.access_time_filled_rounded,
                      title: 'Waktu Solat',
                      subtitle: 'Semak waktu solat tepat kawasan anda.',
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const PrayerTimePage()));
                      },
                    ),
                    const SizedBox(height: 16),
                    HomeCard(
                      icon: Icons.explore_rounded,
                      title: 'Arah Kiblat',
                      subtitle: 'Cari arah kiblat menggunakan kompas AR.',
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (context) => const QiblaCompassPage()));
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Fungsi build BottomNav dialihkan ke dalam class supaya boleh guna 'context'
  Widget _buildBottomNavigationBar(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      color: Colors.white,
      elevation: 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: const Icon(Icons.home_rounded),
            color: const Color(0xFF12372A),
            onPressed: () {
              // Jika sudah di Home, tidak perlu push lagi
            },
          ),
          IconButton(
            icon: const Icon(Icons.calendar_month_rounded),
            color: Colors.grey.shade400,
            onPressed: () {},
          ),
          const SizedBox(width: 48), // Ruang untuk FloatingActionButton
          IconButton(
            icon: const Icon(Icons.menu_book_rounded),
            color: Colors.grey.shade400,
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.person_rounded),
            color: Colors.grey.shade400,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}

// Widget HomeCard kekal sama
class HomeCard extends StatelessWidget {
  const HomeCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: const Color(0xFFE6F4F1),
                child: Icon(icon, color: const Color(0xFF0F766E)),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text(subtitle, style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54, height: 1.4)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}