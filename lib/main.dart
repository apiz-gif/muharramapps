import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:muharramapps/about_us.dart';
import 'package:muharramapps/calendar_page.dart';
import 'package:muharramapps/prayertime.dart';
import 'package:muharramapps/qibla_compass.dart';
import 'package:muharramapps/history_library.dart';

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

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 1. PREMIUM HEADER & DASHBOARD WAKTU SOLAT ---
            Container(
              padding: const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 32),
              decoration: const BoxDecoration(
                color: Color(0xFF064E3B), // Emerald Gelap Premium
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Column(
                children: [
                  // Header: Identiti Pengguna & Lokasi
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Assalamualaikum👋🏻', style: TextStyle(color: Color.fromARGB(255, 255, 255, 255), fontSize: 15)),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1), 
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.white, size: 16),
                            SizedBox(width: 4),
                            Text('Sintok, Kedah', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
                          ],
                        ),
                      )
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  // Kad Utama: 'Up Next' Widget
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF10B981), Color(0xFF047857)], // Emerald Cerah -> Gelap
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                // Ikon dalam kotak zaitun gelap
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF063A2B), // Zaitun Gelap
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: const Icon(Icons.wb_twilight_rounded, color: Colors.white, size: 32),
                                ),
                                const SizedBox(width: 16),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Subuh', style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
                                    Text('صلاة صبح', style: TextStyle(color: Colors.white70, fontSize: 16)),
                                  ],
                                ),
                              ],
                            ),
                            const Icon(Icons.notifications_active_rounded, color: Colors.white, size: 28),
                          ],
                        ),
                        const SizedBox(height: 32),
                        // Pemasa Undur & Info (Countdown Timer)
                        const Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('03:39:37', style: TextStyle(color: Colors.white, fontSize: 44, fontWeight: FontWeight.w800, letterSpacing: 2.0, height: 1.0)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        const Row(
                          children: [
                            Text('Menjelang Subuh • 5:50 am', style: TextStyle(color: Colors.white70, fontSize: 15, fontWeight: FontWeight.w500)),
                          ],
                        )
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Barisan Waktu Solat Lutsinar (Horizontal List)
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: Colors.white.withOpacity(0.15)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildPrayerTimeItem('Subuh', '5:50 am', Icons.wb_twilight_rounded, true),
                        _buildPrayerTimeItem('Zohor', '1:20 pm', Icons.wb_sunny_rounded, false),
                        _buildPrayerTimeItem('Asar', '4:40 pm', Icons.cloud_outlined, false),
                        _buildPrayerTimeItem('Maghrib', '7:25 pm', Icons.nights_stay_outlined, false),
                        _buildPrayerTimeItem('Isyak', '8:40 pm', Icons.nights_stay_rounded, false),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // --- 2. AKSES PANTAS ---
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Akses Pantas',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF12372A),
                    ),
                  ),
                  const SizedBox(height: 16),
                  HomeCard(
                    icon: Icons.calendar_today_rounded,
                    title: 'Kalendar',
                    subtitle: 'Lihat tarikh Masihi dan Hijrah dengan lengkap.',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const CalendarPage())),
                  ),
                  const SizedBox(height: 16),
                  HomeCard(
                    icon: Icons.access_time_filled_rounded,
                    title: 'Waktu Solat',
                    subtitle: 'Semak waktu solat tepat kawasan anda.',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const PrayerTimePage())),
                  ),
                  const SizedBox(height: 16),
                  HomeCard(
                    icon: Icons.explore_rounded,
                    title: 'Arah Kiblat',
                    subtitle: 'Cari arah kiblat menggunakan kompas AR.',
                    onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => const QiblaCompassPage())),
                  ),
                  const SizedBox(height: 40), // Padding untuk mengelak dihalang oleh BottomNav
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // Widget modular untuk membina ikon dan waktu solat di panel mendatar
  Widget _buildPrayerTimeItem(String name, String time, IconData icon, bool isActive) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          color: isActive ? const Color(0xFFF4B942) : Colors.white70,
          size: 22,
        ),
        const SizedBox(height: 8),
        Text(
          name,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.white70,
            fontSize: 12,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          time,
          style: TextStyle(
            color: isActive ? const Color(0xFFF4B942) : Colors.white,
            fontSize: 11, // Dikecilkan sedikit untuk muatkan teks
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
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
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const CalendarPage()),
              );
            },
          ),
          const SizedBox(width: 48), // Ruang untuk FloatingActionButton
          IconButton(
            icon: const Icon(Icons.menu_book_rounded),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HistoryLibraryPage()),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.format_list_bulleted),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AboutUsPage()));
            },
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