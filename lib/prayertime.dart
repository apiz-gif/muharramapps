import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:muharramapps/main.dart';

class PrayerTimePage extends StatefulWidget {
  const PrayerTimePage({super.key});

  @override
  State<PrayerTimePage> createState() => _PrayerTimePageState();
}

class _PrayerTimePageState extends State<PrayerTimePage> {
  // Data mock untuk demonstrasi
  final String currentLocation = 'Kuala Lumpur, MY';
  final String nextPrayer = 'Asar';
  final String countdown = '1j 20m';
  
  final List<Map<String, dynamic>> prayerTimes = [
    {'name': 'Imsak', 'time': '05:40 AM', 'icon': Icons.nights_stay_outlined},
    {'name': 'Subuh', 'time': '05:50 AM', 'icon': Icons.wb_twilight_outlined},
    {'name': 'Syuruk', 'time': '07:10 AM', 'icon': Icons.wb_sunny_outlined},
    {'name': 'Zohor', 'time': '01:15 PM', 'icon': Icons.sunny},
    {'name': 'Asar', 'time': '04:30 PM', 'icon': Icons.wb_sunny_rounded},
    {'name': 'Maghrib', 'time': '07:20 PM', 'icon': Icons.wb_twilight_rounded},
    {'name': 'Isyak', 'time': '08:35 PM', 'icon': Icons.nightlight_round},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true, // Untuk membolehkan kandungan berada di belakang BottomAppBar
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0F4C3A), // Emerald Green Gelap
              Color(0xFF12372A), // Emerald Green Lebih Gelap
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              Expanded(
                child: _buildPrayerList(),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFF4B942), // Emas
        foregroundColor: const Color(0xFF12372A), // Emerald Green
        elevation: 4,
        shape: const CircleBorder(),
        child: const Icon(Icons.view_in_ar_rounded, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_on, color: Colors.white70, size: 18),
              const SizedBox(width: 8),
              Text(
                currentLocation,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
          Text(
            DateFormat('HH:mm').format(DateTime.now()),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 64,
              fontWeight: FontWeight.bold,
              letterSpacing: 2,
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF4B942).withOpacity(0.2), // Emas dengan kelegapan
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFF4B942).withOpacity(0.5)),
            ),
            child: Text(
              '$nextPrayer dalam $countdown',
              style: const TextStyle(
                color: Color(0xFFF4B942),
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPrayerList() {
    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFFF7F4ED), // Latar belakang putih kekuningan (cream) untuk senarai
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(32),
          topRight: Radius.circular(32),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
      child: ListView.builder(
        itemCount: prayerTimes.length,
        itemBuilder: (context, index) {
          final prayer = prayerTimes[index];
          final isNextPrayer = prayer['name'] == nextPrayer;

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: isNextPrayer 
                  ? Border.all(color: const Color(0xFFF4B942), width: 2)
                  : Border.all(color: Colors.transparent),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isNextPrayer 
                        ? const Color(0xFFF4B942).withOpacity(0.1)
                        : const Color(0xFF12372A).withOpacity(0.05),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    prayer['icon'],
                    color: isNextPrayer ? const Color(0xFFF4B942) : const Color(0xFF12372A),
                    size: 24,
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Text(
                    prayer['name'],
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: isNextPrayer ? FontWeight.bold : FontWeight.w600,
                      color: const Color(0xFF2C3E50),
                    ),
                  ),
                ),
                Text(
                  prayer['time'],
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: isNextPrayer ? FontWeight.bold : FontWeight.w600,
                    color: isNextPrayer ? const Color(0xFFF4B942) : const Color(0xFF12372A),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      color: Colors.white,
      elevation: 10,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home_rounded),
              color: const Color(0xFF12372A),
              onPressed: () {
                Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const MuharramApp(),
                          ),
                        );

              },
            ),
            IconButton(
              icon: const Icon(Icons.calendar_month_rounded),
              color: Colors.grey.shade400,
              onPressed: () {},
            ),
            const SizedBox(width: 48), // Ruang untuk butang terapung AR Scan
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
      ),
    );
  }
}