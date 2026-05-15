import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:muharramapps/history_library.dart';

class PrayerTimePage extends StatefulWidget {
  const PrayerTimePage({super.key});

  @override
  State<PrayerTimePage> createState() => _PrayerTimePageState();
}

class _PrayerTimePageState extends State<PrayerTimePage> {
  int _nextPrayerIndex = -1;

  // Data Waktu Solat dengan tetapan Ikon & Kecerunan Unik
  final List<PrayerData> prayers = [
    PrayerData(
      name: 'Subuh',
      time: const TimeOfDay(hour: 5, minute: 50),
      icon: Icons.wb_twilight_rounded,
      gradient: [const Color(0xFF4CA1AF), const Color(0xFF2C3E50)], // Biru Lembut
    ),
    PrayerData(
      name: 'Zohor',
      time: const TimeOfDay(hour: 13, minute: 20), // Tetapan logik dalam 24-jam
      icon: Icons.wb_sunny_rounded,
      gradient: [const Color(0xFFFFB75E), const Color(0xFFED8F03)], // Oren Matahari
    ),
    PrayerData(
      name: 'Asar',
      time: const TimeOfDay(hour: 16, minute: 40),
      icon: Icons.cloud_outlined,
      gradient: [const Color(0xFFF7971E), const Color(0xFFFFD200)], // Jingga Petang
    ),
    PrayerData(
      name: 'Maghrib',
      time: const TimeOfDay(hour: 19, minute: 25),
      icon: Icons.nights_stay_outlined,
      gradient: [const Color(0xFF3A1C71), const Color(0xFFD76D77)], // Senja / Ungu
    ),
    PrayerData(
      name: 'Isyak',
      time: const TimeOfDay(hour: 20, minute: 40),
      icon: Icons.nights_stay_rounded,
      gradient: [const Color(0xFF141E30), const Color(0xFF243B55)], // Biru Gelap Malam
    ),
  ];

  @override
  void initState() {
    super.initState();
    _calculateNextPrayer();
  }

  void _calculateNextPrayer() {
    final now = DateTime.now();
    int nextIndex = 0; // Lalai kepada Fajr (hari esok) jika semua waktu hari ini dah lepas

    for (int i = 0; i < prayers.length; i++) {
      final pTime = DateTime(
        now.year, now.month, now.day, prayers[i].time.hour, prayers[i].time.minute,
      );
      
      if (pTime.isAfter(now)) {
        nextIndex = i;
        break;
      }
    }

    setState(() {
      _nextPrayerIndex = nextIndex;
    });
  }

  void _toggleNotification(int index) {
    setState(() {
      prayers[index].isNotificationOn = !prayers[index].isNotificationOn;
    });

    final prayer = prayers[index];
    final status = prayer.isNotificationOn ? 'dihidupkan' : 'dimatikan';

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Notifikasi ${prayer.name} $status.'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    // Header dengan tarikh panjang (e.g., Isnin, 11 Mei 2026)
    // Nota: DateFormat menggunakan locale default, bergantung kpd init app anda.
    final dateString = DateFormat('EEEE, d MMMM yyyy', 'ms_MY').format(now);

    return Scaffold(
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
      backgroundColor: const Color(0xFFF7F4ED), // Latar belakang sepadan dengan app anda
      appBar: AppBar(
        title: const Text('Waktu Solat'),
        backgroundColor: const Color(0xFF12372A),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Bahagian Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(left: 24, right: 24, bottom: 32, top: 16),
            decoration: const BoxDecoration(
              color: Color(0xFF12372A),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(32),
                bottomRight: Radius.circular(32),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dateString,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    // fontFamily: 'Poppins', // Nyah-komen jika menggunakan package google_fonts
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Jadual Hari Ini',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          
          // Senarai Waktu Solat (ListView.builder)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              itemCount: prayers.length,
              itemBuilder: (context, index) {
                final prayer = prayers[index];
                final isNext = index == _nextPrayerIndex;
                
                // Format waktu sistem 12 jam (Pagi, Petang, Malam)
                int hour = prayer.time.hour;
                int minute = prayer.time.minute;
                String period = hour < 12 ? 'am' : (hour < 19 ? 'pm' : 'pm');
                
                int hour12 = hour % 12;
                if (hour12 == 0) hour12 = 12; // Menukar 0:xx kepada 12:xx
                
                final timeString = '$hour12:${minute.toString().padLeft(2, '0')} $period';

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    // Emerald highlight untuk "Next Prayer"
                    gradient: isNext
                        ? const LinearGradient(
                            colors: [Color(0xFF0F766E), Color(0xFF12372A)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isNext ? null : Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: isNext
                            ? const Color(0xFF0F766E).withOpacity(0.4)
                            : Colors.black.withOpacity(0.05),
                        blurRadius: 12,
                        spreadRadius: 2,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                    leading: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: isNext ? [Colors.white24, Colors.white10] : prayer.gradient,
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                      child: Icon(prayer.icon, color: Colors.white, size: 28),
                    ),
                    title: Text(
                      prayer.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isNext ? Colors.white : const Color(0xFF12372A),
                      ),
                    ),
                    subtitle: isNext
                        ? const Text(
                            'Seterusnya',
                            style: TextStyle(
                              color: Color(0xFFF4B942), // Emas
                              fontWeight: FontWeight.w600,
                            ),
                          )
                        : null,
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          timeString,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: isNext ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: Icon(
                            prayer.isNotificationOn
                                ? Icons.notifications_active_rounded
                                : Icons.notifications_off_rounded,
                            color: prayer.isNotificationOn
                                ? (isNext ? Colors.white : const Color(0xFF0F766E))
                                : (isNext ? Colors.white54 : Colors.grey.shade400),
                          ),
                          onPressed: () => _toggleNotification(index),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    bottomNavigationBar: _buildBottomNavigationBar(context),
    );
    
  }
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
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const HistoryLibraryPage()),
              );
            },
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

// Class Struktur Data untuk Waktu Solat
class PrayerData {
  // final int id;
  final String name;
  final TimeOfDay time;
  final IconData icon;
  final List<Color> gradient;
  bool isNotificationOn;

  PrayerData({
    // required this.id,
    required this.name,
    required this.time,
    required this.icon,
    required this.gradient,
    this.isNotificationOn = true,
  });
}