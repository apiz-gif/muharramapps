import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:muharramapps/history_library.dart';
import 'package:muharramapps/prayer_service.dart';
import 'package:muharramapps/notification_service.dart';
import 'package:muharramapps/calendar_page.dart';
import 'package:muharramapps/about_us.dart';
import 'package:muharramapps/app_colors.dart';

class PrayerTimePage extends StatefulWidget {
  const PrayerTimePage({super.key});

  @override
  State<PrayerTimePage> createState() => _PrayerTimePageState();
}

class _PrayerTimePageState extends State<PrayerTimePage> {
  int _nextPrayerIndex = -1;
  bool _isLoadingLocation = true;
  String _locationLabel = 'Memuatkan...';

  List<PrayerData> prayers = [
    PrayerData(
      name: 'Subuh',
      time: const TimeOfDay(hour: 5, minute: 50),
      icon: Icons.wb_twilight_rounded,
      gradient: AppColors.prayerGradients[0],
    ),
    PrayerData(
      name: 'Zohor',
      time: const TimeOfDay(hour: 13, minute: 20),
      icon: Icons.wb_sunny_rounded,
      gradient: AppColors.prayerGradients[1],
    ),
    PrayerData(
      name: 'Asar',
      time: const TimeOfDay(hour: 16, minute: 40),
      icon: Icons.cloud_outlined,
      gradient: AppColors.prayerGradients[2],
    ),
    PrayerData(
      name: 'Maghrib',
      time: const TimeOfDay(hour: 19, minute: 25),
      icon: Icons.nights_stay_outlined,
      gradient: AppColors.prayerGradients[3],
    ),
    PrayerData(
      name: 'Isyak',
      time: const TimeOfDay(hour: 20, minute: 40),
      icon: Icons.nights_stay_rounded,
      gradient: AppColors.prayerGradients[4],
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadPrayerTimes();
  }

  Future<void> _loadPrayerTimes() async {
    // Guna sumber data yang SAMA seperti Home (PrayerService).
    final result = await PrayerService.getTodayPrayers();
    final updated = [
      for (int i = 0; i < prayers.length; i++)
        prayers[i].copyWith(time: result.slots[i].time),
    ];

    if (mounted) {
      setState(() {
        prayers = updated;
        _locationLabel = result.locationLabel;
        _isLoadingLocation = false;
      });
      _calculateNextPrayer();
      _syncAllNotifications();
    }
  }

  // Jadual semula semua notifikasi yang dihidupkan mengikut waktu terkini.
  Future<void> _syncAllNotifications() async {
    for (int i = 0; i < prayers.length; i++) {
      if (prayers[i].isNotificationOn) {
        await NotificationService.scheduleDaily(
          id: i,
          prayerName: prayers[i].name,
          time: prayers[i].time,
        );
      } else {
        await NotificationService.cancel(i);
      }
    }
  }

  void _calculateNextPrayer() {
    final now = DateTime.now();
    int nextIndex = 0;
    for (int i = 0; i < prayers.length; i++) {
      final pTime = DateTime(
          now.year, now.month, now.day, prayers[i].time.hour, prayers[i].time.minute);
      if (pTime.isAfter(now)) {
        nextIndex = i;
        break;
      }
    }
    setState(() => _nextPrayerIndex = nextIndex);
  }

  Future<void> _toggleNotification(int index) async {
    setState(() {
      prayers[index].isNotificationOn = !prayers[index].isNotificationOn;
    });

    final prayer = prayers[index];

    if (prayer.isNotificationOn) {
      // Pastikan kebenaran & jadual notifikasi berbunyi.
      await NotificationService.requestPermission();
      await NotificationService.scheduleDaily(
        id: index,
        prayerName: prayer.name,
        time: prayer.time,
      );
      // Bunyi pengesahan serta-merta (guna bunyi notifikasi telefon).
      await NotificationService.showTestNow(prayer.name);
    } else {
      await NotificationService.cancel(index);
    }

    final status = prayer.isNotificationOn ? 'dihidupkan' : 'dimatikan';
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Notifikasi ${prayer.name} $status.'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    // Header dengan tarikh panjang (e.g., Isnin, 11 Mei 2026)
    // Nota: DateFormat menggunakan locale default, bergantung kpd init app anda.
    final dateString = DateFormat('EEEE, d MMMM yyyy', 'ms_MY').format(now);

    return Scaffold(
      backgroundColor: AppColors.background, // Latar belakang sepadan dengan app anda
      appBar: AppBar(
        title: const Text('Waktu Solat'),
        backgroundColor: AppColors.primaryDark,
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
              color: AppColors.primaryDark,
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
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on,
                        color: AppColors.accent, size: 14),
                    const SizedBox(width: 4),
                    Text(
                      _locationLabel,
                      style: const TextStyle(
                          color: AppColors.accent,
                          fontSize: 13,
                          fontWeight: FontWeight.w500),
                    ),
                    if (_isLoadingLocation) ...[
                      const SizedBox(width: 8),
                      const SizedBox(
                        width: 12,
                        height: 12,
                        child: CircularProgressIndicator(
                            color: AppColors.accent, strokeWidth: 2),
                      ),
                    ],
                  ],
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
                            colors: [AppColors.primary, AppColors.primaryDark],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          )
                        : null,
                    color: isNext ? null : Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: isNext
                            ? AppColors.primary.withOpacity(0.4)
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
                        color: isNext ? Colors.white : AppColors.primaryDark,
                      ),
                    ),
                    subtitle: isNext
                        ? const Text(
                            'Seterusnya',
                            style: TextStyle(
                              color: AppColors.accent, // Emas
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
                                ? (isNext ? Colors.white : AppColors.primary)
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
      color: Colors.white,
      elevation: 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // Home — tidak aktif (tidak bold), navigasi ke halaman utama
          IconButton(
            icon: const Icon(Icons.home_outlined),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
          // Kalendar
          IconButton(
            icon: const Icon(Icons.calendar_month_rounded),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const CalendarPage()),
              );
            },
          ),
          // Pustaka Sejarah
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
          // Tentang Kami
          IconButton(
            icon: const Icon(Icons.person_rounded),
            color: Colors.grey.shade400,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AboutUsPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}

class PrayerData {
  final String name;
  final TimeOfDay time;
  final IconData icon;
  final List<Color> gradient;
  bool isNotificationOn;

  PrayerData({
    required this.name,
    required this.time,
    required this.icon,
    required this.gradient,
    this.isNotificationOn = true,
  });

  PrayerData copyWith({TimeOfDay? time}) {
    return PrayerData(
      name: name,
      time: time ?? this.time,
      icon: icon,
      gradient: gradient,
      isNotificationOn: isNotificationOn,
    );
  }
}