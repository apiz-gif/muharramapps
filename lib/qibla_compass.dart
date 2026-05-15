import 'package:flutter/material.dart';
import 'dart:math' as math;

import 'package:muharramapps/calendar_page.dart';
import 'package:muharramapps/history_library.dart';

class QiblaCompassPage extends StatefulWidget {
  const QiblaCompassPage({super.key});

  @override
  State<QiblaCompassPage> createState() => _QiblaCompassPageState();
}

class _QiblaCompassPageState extends State<QiblaCompassPage> {
  // Data mock untuk demonstrasi (Arah Kiblat dari Malaysia biasanya sekitar 292°)
  final double qiblaDirection = 292.0;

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
              Color(0xFF0F4C3A), // Emerald Green Gelap
              Color(0xFF0A241A), // Emerald Green Lebih Gelap (Hampir Hitam)
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildCompass(),
                    const SizedBox(height: 48),
                    _buildFooterInfo(),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: const Color(0xFFF4B942), // Emas
        foregroundColor: const Color(0xFF12372A),
        elevation: 6,
        shape: const CircleBorder(),
        child: const Icon(Icons.view_in_ar_rounded, size: 32),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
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
              const Icon(Icons.location_on, color: Color(0xFFF4B942), size: 20),
              const SizedBox(width: 8),
              const Text(
                'Hulu Langat, Selangor',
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
          border: Border.all(color: const Color(0xFFF4B942).withOpacity(0.3), width: 1.5),
          gradient: RadialGradient(
            colors: [
              Colors.transparent,
              const Color(0xFFF4B942).withOpacity(0.02),
              const Color(0xFFF4B942).withOpacity(0.08),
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
            // Garisan darjah (Tick marks)
            CustomPaint(
              size: const Size(300, 300),
              painter: CompassDialPainter(),
            ),
            // Penanda Arah Mata Angin (U, T, S, B)
            _buildCompassMarkers(),
            // Jarum Kiblat
            Transform.rotate(
              angle: (qiblaDirection * math.pi / 180),
              child: _buildNeedle(),
            ),
            // Titik tengah kompas
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: const Color(0xFFF4B942),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFF0A241A), width: 2),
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
                  border: Border.all(color: const Color(0xFFF4B942), width: 1.5),
                ),
                child: const Center(
                  child: Icon(Icons.mosque, color: Color(0xFFF4B942), size: 16),
                ),
              ),
              const SizedBox(height: 2),
              // Kepala Jarum
              const Icon(Icons.arrow_drop_up, color: Color(0xFFF4B942), size: 54),
              // Badan Jarum
              Container(
                width: 4,
                height: 50,
                decoration: BoxDecoration(
                  color: const Color(0xFFF4B942),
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
    return Column(
      children: [
        Text(
          '${qiblaDirection.toInt()}°',
          style: const TextStyle(
            color: Colors.white,
            fontSize: 64,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
        const Text(
          'Barat Laut',
          style: TextStyle(
            color: Color(0xFFF4B942),
            fontSize: 22,
            fontWeight: FontWeight.w600,
            letterSpacing: 1.2,
          ),
        ),
      ],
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
              color: Colors.grey.shade400,
              onPressed: () {
                Navigator.pop(context); // Kembali ke halaman utama
              },
            ),
            IconButton(
              icon: const Icon(Icons.calendar_month_rounded),
              color: Colors.grey.shade400, // Warna aktif untuk halaman ini
              onPressed: () {Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const CalendarPage(),
                          ),
                        );},
            ),
            const SizedBox(width: 48), // Ruang untuk butang terapung AR Scan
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
      ..color = const Color(0xFFF4B942).withOpacity(0.8)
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