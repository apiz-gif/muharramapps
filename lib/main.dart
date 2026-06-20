import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart';
import 'package:muharramapps/tentang_kami.dart';
import 'package:muharramapps/kalendar.dart';
import 'package:muharramapps/waktu_solat.dart';
import 'package:muharramapps/kompas_kiblat.dart';
import 'package:muharramapps/pustaka_sejarah.dart';
import 'package:muharramapps/perkhidmatan_solat.dart';
import 'package:muharramapps/servis_notifikasi.dart';
import 'package:muharramapps/warna_aplikasi.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('ms_MY', null);
  await NotificationService.init();
  await NotificationService.requestPermission();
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
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        scaffoldBackgroundColor: AppColors.background,
        useMaterial3: true,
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
  Timer? _clockTimer;
  DateTime _now = DateTime.now();
  String _locationLabel = 'Memuatkan lokasi...';

  // Waktu solat dikongsi (sama seperti Halaman Waktu Solat), ikut lokasi semasa.
  List<PrayerSlot> _slots = List.generate(
    5,
    (i) => PrayerSlot(
        PrayerService.names[i], PrayerService.icons[i],
        const TimeOfDay(hour: 0, minute: 0)),
  );
  bool _loadingPrayers = true;

  @override
  void initState() {
    super.initState();
    _startClock();
    _loadPrayers();
  }

  void _startClock() {
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  // Muat waktu solat ikut lokasi semasa — sumber data yang SAMA dengan
  // Halaman Waktu Solat (PrayerService).
  Future<void> _loadPrayers() async {
    final result = await PrayerService.getTodayPrayers();
    if (mounted) {
      setState(() {
        _slots = result.slots;
        _locationLabel = result.locationLabel;
        _loadingPrayers = false;
      });
    }
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    super.dispose();
  }

  // Jam waktu semasa telefon (sistem 12 jam, cth: 09:05:30 PM)
  String _getCurrentClock() {
    final h24 = _now.hour;
    final h12 = h24 % 12 == 0 ? 12 : h24 % 12;
    final h = h12.toString().padLeft(2, '0');
    final m = _now.minute.toString().padLeft(2, '0');
    final s = _now.second.toString().padLeft(2, '0');
    final period = h24 < 12 ? 'AM' : 'PM';
    return '$h:$m:$s $period';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final nextIdx = PrayerService.nextIndex(_slots, _now);
    final activeIdx = PrayerService.activeIndex(_slots, _now);
    final nextPrayer = _slots[nextIdx];

    return Scaffold(
      bottomNavigationBar: _buildBottomNavigationBar(context),
      body: RefreshIndicator(
        color: AppColors.primary,
        backgroundColor: Colors.white,
        onRefresh: _loadPrayers, // guna fungsi muat semula sedia ada
        child: SingleChildScrollView(
          // Benarkan tarik-untuk-muat walaupun kandungan tidak penuh skrin
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // --- HEADER PREMIUM ---
              Container(
              padding:
                  const EdgeInsets.only(top: 60, left: 24, right: 24, bottom: 32),
              decoration: const BoxDecoration(
                color: AppColors.primaryDark,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: Column(
                children: [
                  // Header baris: salam + lokasi
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Assalamualaikum👋🏻',
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                      const SizedBox(width: 12),
                      Flexible(
                        child: GestureDetector(
                          onTap: _loadPrayers,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const Icon(Icons.location_on,
                                    color: Colors.white, size: 16),
                                const SizedBox(width: 4),
                                Flexible(
                                  child: Text(
                                    _locationLabel,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    softWrap: false,
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Kad Utama: Waktu Solat Seterusnya + Jam Real-time
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppColors.emeraldBright, AppColors.primary],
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
                                Container(
                                  padding: const EdgeInsets.all(14),
                                  decoration: BoxDecoration(
                                    color: AppColors.emeraldDeep,
                                    borderRadius: BorderRadius.circular(18),
                                  ),
                                  child: Icon(nextPrayer.icon,
                                      color: Colors.white, size: 32),
                                ),
                                const SizedBox(width: 16),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      nextPrayer.name,
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 26,
                                          fontWeight: FontWeight.bold,
                                          letterSpacing: 0.5),
                                    ),
                                    Text(
                                        'Seterusnya • ${PrayerService.formatTime(nextPrayer.time)}',
                                        style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 13)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 32),

                        // Jam masa semasa (selari dengan masa telefon)
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Flexible(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  _getCurrentClock(),
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 44,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 2.0,
                                      height: 1.0),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              'Waktu sekarang • '
                              '${DateFormat('EEEE, d MMM yyyy', 'ms_MY').format(_now)}',
                              style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Bar waktu solat mendatar — highlight waktu aktif
                  Container(
                    padding: const EdgeInsets.symmetric(
                        vertical: 16, horizontal: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(
                          color: Colors.white.withOpacity(0.15)),
                    ),
                    child: _loadingPrayers
                        ? const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8),
                            child: Center(
                              child: SizedBox(
                                width: 22,
                                height: 22,
                                child: CircularProgressIndicator(
                                    color: AppColors.accent, strokeWidth: 2),
                              ),
                            ),
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(
                              _slots.length,
                              (i) => _buildPrayerTimeItem(
                                _slots[i].name,
                                PrayerService.formatTime(_slots[i].time),
                                _slots[i].icon,
                                isActive: i == activeIdx,
                                isNext: i == nextIdx,
                              ),
                            ),
                          ),
                  ),
                ],
              ),
            ),

            // --- AKSES PANTAS ---
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Akses Pantas',
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  HomeCard(
                    icon: Icons.menu_book_rounded,
                    title: 'Pustaka Sejarah',
                    subtitle:
                        'Baca kisah, hadis & niat serta dengar audio bacaan.',
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const HistoryLibraryPage())),
                  ),
                  const SizedBox(height: 16),
                  HomeCard(
                    icon: Icons.calendar_today_rounded,
                    title: 'Kalendar',
                    subtitle:
                        'Lihat tarikh Masihi dan Hijrah dengan lengkap.',
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const CalendarPage())),
                  ),
                  const SizedBox(height: 16),
                  HomeCard(
                    icon: Icons.access_time_filled_rounded,
                    title: 'Waktu Solat',
                    subtitle: 'Semak waktu solat tepat kawasan anda.',
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const PrayerTimePage())),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ],
          ),
        ),
      ),
    );
  }

  Widget _buildPrayerTimeItem(
    String name,
    String time,
    IconData icon, {
    required bool isActive,
    required bool isNext,
  }) {
    // isActive  = waktu solat yang sedang berjalan sekarang (highlight emas)
    // isNext    = waktu solat seterusnya (highlight putih terang)
    final Color iconColor = isActive
        ? AppColors.accent
        : isNext
            ? Colors.white
            : Colors.white54;
    final Color nameColor = isActive
        ? Colors.white
        : isNext
            ? Colors.white
            : Colors.white60;
    final Color timeColor = isActive
        ? AppColors.accent
        : isNext
            ? Colors.white70
            : Colors.white54;
    final FontWeight nameWeight =
        isActive || isNext ? FontWeight.bold : FontWeight.w500;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (isActive)
          Container(
            width: 6,
            height: 6,
            margin: const EdgeInsets.only(bottom: 4),
            decoration: const BoxDecoration(
              color: AppColors.accent,
              shape: BoxShape.circle,
            ),
          )
        else
          const SizedBox(height: 10),
        Icon(icon, color: iconColor, size: 22),
        const SizedBox(height: 6),
        Text(name,
            style:
                TextStyle(color: nameColor, fontSize: 12, fontWeight: nameWeight)),
        const SizedBox(height: 4),
        Text(time,
            style: TextStyle(
                color: timeColor, fontSize: 11, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return BottomAppBar(
      color: Colors.white,
      elevation: 10,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          IconButton(
            icon: const Icon(Icons.home_rounded),
            color: AppColors.primaryDark,
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.calendar_month_rounded),
            color: Colors.grey.shade400,
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (context) => const CalendarPage())),
          ),
          IconButton(
            icon: const Icon(Icons.explore_rounded),
            color: Colors.grey.shade400,
            onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => const QiblaCompassPage())),
          ),
          IconButton(
            icon: const Icon(Icons.person_rounded),
            color: Colors.grey.shade400,
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (context) => const AboutUsPage())),
          ),
        ],
      ),
    );
  }
}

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
                backgroundColor: AppColors.surfaceSoft,
                child: Icon(icon, color: AppColors.primary),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text(subtitle,
                        style: theme.textTheme.bodyMedium
                            ?.copyWith(color: Colors.black54, height: 1.4)),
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
