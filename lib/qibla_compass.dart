import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:async';
import 'package:flutter_compass/flutter_compass.dart';

import 'package:muharramapps/calendar_page.dart';
import 'package:muharramapps/history_library.dart';
import 'package:muharramapps/about_us.dart';
import 'package:muharramapps/location_service.dart';
import 'package:muharramapps/app_colors.dart';

class QiblaCompassPage extends StatefulWidget {
  const QiblaCompassPage({super.key});

  @override
  State<QiblaCompassPage> createState() => _QiblaCompassPageState();
}

class _QiblaCompassPageState extends State<QiblaCompassPage> {
  double qiblaDirection = 292.0; // Lalai untuk Malaysia
  bool _isLoading = true;
  String _locationLabel = 'Memuatkan lokasi...';

  double? _heading; // Arah telefon menghala (darjah dari Utara)
  StreamSubscription<CompassEvent>? _compassSub;

  @override
  void initState() {
    super.initState();
    _loadQibla();
    _compassSub = FlutterCompass.events?.listen((event) {
      if (mounted) setState(() => _heading = event.heading);
    });
  }

  @override
  void dispose() {
    _compassSub?.cancel();
    super.dispose();
  }

  Future<void> _loadQibla() async {
    final pos = await LocationService.getCurrentPosition();
    if (pos != null && mounted) {
      final qibla =
          LocationService.calculateQibla(pos.latitude, pos.longitude);
      final place =
          await LocationService.getPlaceName(pos.latitude, pos.longitude);
      if (!mounted) return;
      setState(() {
        qiblaDirection = qibla;
        _locationLabel = place;
        _isLoading = false;
      });
    } else if (mounted) {
      setState(() {
        _locationLabel = 'Lokasi tidak tersedia (lalai: Malaysia)';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppColors.primaryDark, // Emerald Green Gelap
              AppColors.emeraldDeep, // Emerald Green Lebih Gelap (Hampir Hitam)
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Anak panah keluar di bahagian atas kiri
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(left: 8, top: 8),
                  child: IconButton(
                    icon: const Icon(Icons.arrow_back_rounded,
                        color: Colors.white, size: 28),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 8),
                      _buildCompass(),
                      const SizedBox(height: 28),
                      _buildFooterInfo(),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNavigationBar(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.location_on, color: AppColors.accent, size: 20),
              const SizedBox(width: 8),
              Text(
                _locationLabel,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.screen_rotation_rounded, color: Colors.white70, size: 16),
                const SizedBox(width: 8),
                const Text(
                  'Sila pusingkan telefon untuk kalibrasi',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompass() {
    return Center(
      child: Container(
        width: 320,
        height: 320,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.accent.withOpacity(0.3), width: 1.5),
          gradient: RadialGradient(
            colors: [
              Colors.transparent,
              AppColors.accent.withOpacity(0.02),
              AppColors.accent.withOpacity(0.08),
            ],
            stops: const [0.5, 0.8, 1.0],
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 30,
              spreadRadius: 5,
            ),
          ],
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Dail kompas berputar mengikut arah telefon (-heading)
            // supaya U sentiasa menunjuk Utara sebenar.
            Transform.rotate(
              angle: -(_heading ?? 0) * math.pi / 180,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CustomPaint(
                    size: const Size(300, 300),
                    painter: CompassDialPainter(),
                  ),
                  _buildCompassMarkers(),
                ],
              ),
            ),
            // Jarum Kiblat — menghala ke (kiblat - arah telefon)
            // jadi ia bergerak menunjukkan arah kiblat sebenar.
            Transform.rotate(
              angle: (qiblaDirection - (_heading ?? 0)) * math.pi / 180,
              child: _buildNeedle(),
            ),
            // Titik tengah kompas
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
                border: Border.all(color: AppColors.emeraldDeep, width: 2),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCompassMarkers() {
    const textStyle = TextStyle(color: Colors.white54, fontSize: 18, fontWeight: FontWeight.bold);
    const boldTextStyle = TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold);

    return const Stack(
      children: [
        Positioned(top: 16, left: 0, right: 0, child: Center(child: Text('U', style: boldTextStyle))),
        Positioned(bottom: 16, left: 0, right: 0, child: Center(child: Text('S', style: textStyle))),
        Positioned(right: 24, top: 0, bottom: 0, child: Center(child: Text('T', style: textStyle))),
        Positioned(left: 24, top: 0, bottom: 0, child: Center(child: Text('B', style: textStyle))),
      ],
    );
  }

  Widget _buildNeedle() {
    return Stack(
      alignment: Alignment.center,
      children: [
        // Bahagian atas jarum (menghala ke Kiblat)
        Positioned(
          top: 30,
          child: Column(
            children: [
              // Ikon Kaabah
              Container(
                width: 28,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(color: AppColors.accent, width: 1.5),
                ),
                child: const Center(
                  child: Icon(Icons.mosque, color: AppColors.accent, size: 16),
                ),
              ),
              const SizedBox(height: 2),
              // Kepala Jarum
              const Icon(Icons.arrow_drop_up, color: AppColors.accent, size: 54),
              // Badan Jarum
              Container(
                width: 4,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.accent,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ],
          ),
        ),
        // Bahagian bawah jarum (pengimbang)
        Positioned(
          bottom: 70,
          child: Container(
            width: 4,
            height: 60,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooterInfo() {
    if (_isLoading) {
      return const CircularProgressIndicator(color: AppColors.accent);
    }

    // Bearing kompas semasa (arah telefon menghala).
    final heading = _heading ?? 0;
    final headingNorm = (heading % 360 + 360) % 360;

    // Beza antara arah telefon dengan arah kiblat.
    double diff = (qiblaDirection - headingNorm).abs() % 360;
    if (diff > 180) diff = 360 - diff;
    final bool aligned = diff <= 5; // dianggap menghala ke kiblat

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          // Nilai sudut bearing kompas SEMASA (bergerak ikut kompas).
          // FittedBox memastikan nombor tidak melimpah (overflow) pada
          // sebarang saiz skrin.
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${headingNorm.toInt()}°',
              maxLines: 1,
              style: TextStyle(
                color: aligned ? AppColors.accent : Colors.white,
                fontSize: 60,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                height: 1.0,
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Bearing Kompas • ${LocationService.getCardinalDirection(headingNorm)}',
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 15,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 12),
          // Sasaran kiblat (tetap) + status sejajar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: aligned
                  ? AppColors.accent.withOpacity(0.2)
                  : Colors.white.withOpacity(0.06),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: aligned
                      ? AppColors.accent
                      : Colors.white.withOpacity(0.15)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  aligned
                      ? Icons.check_circle_rounded
                      : Icons.navigation_rounded,
                  color: AppColors.accent,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    aligned
                        ? 'Anda menghala ke Kiblat'
                        : 'Kiblat ${qiblaDirection.toInt()}° • ${LocationService.getCardinalDirection(qiblaDirection)}',
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNavigationBar() {
    return BottomAppBar(
      color: Colors.white,
      elevation: 10,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home_outlined),
              color: Colors.grey.shade400,
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
            ),
            IconButton(
              icon: const Icon(Icons.calendar_month_rounded),
              color: Colors.grey.shade400,
              onPressed: () {Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CalendarPage(),
                          ),
                        );},
            ),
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
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const AboutUsPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

// Custom Painter untuk melukis garisan tepi kompas
class CompassDialPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    
    final paintNormal = Paint()
      ..color = Colors.white24
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;

    final paintBold = Paint()
      ..color = AppColors.accent.withOpacity(0.8)
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < 360; i += 3) {
      final isBold = i % 30 == 0;
      final currentPaint = isBold ? paintBold : paintNormal;
      final lineLength = isBold ? 16.0 : 8.0;

      // Mengelak pertindihan garisan dengan huruf (U, T, S, B)
      if (i == 0 || i == 90 || i == 180 || i == 270) continue;

      final angle = (i - 90) * math.pi / 180; // Tolak 90 supaya 0° berada di atas
      final startPoint = Offset(
        center.dx + (radius - lineLength) * math.cos(angle),
        center.dy + (radius - lineLength) * math.sin(angle),
      );
      final endPoint = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );

      canvas.drawLine(startPoint, endPoint, currentPaint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}