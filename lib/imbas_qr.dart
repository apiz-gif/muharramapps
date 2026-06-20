import 'dart:async';
import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:muharramapps/pemutar_video.dart';
import 'package:muharramapps/warna_aplikasi.dart';

// Peta QR kod → video dalam app
// Kunci penamaan SELARI dengan kod halaman Pustaka Sejarah (ms5..ms16).
// Format: QR 'muharram_<page>' → video 'assets/videos/<page>.mp4'
//         tajuk = tajuk artikel Pustaka Sejarah yang sama.
// Tambah entri baru di sini apabila ada video baru.
const _qrVideoMap = {
  // ms5
  'muharram_ms5': _VideoEntry(
    asset: 'assets/videos/ms5.mp4',
    title: 'Diampunkan Dosa Setahun Yang Lalu',
  ),
  // ms6
  'muharram_ms6': _VideoEntry(
    asset: 'assets/videos/ms6.mp4',
    title: 'Hari Yang Dicari Fadhilatnya',
  ),
  // ms7
  'muharram_ms7': _VideoEntry(
    asset: 'assets/videos/ms7.mp4',
    title: 'Hari Asyura — Bahtera Nabi Nuh a.s. Berlabuh',
  ),
  // ms9
  'muharram_ms9': _VideoEntry(
    asset: 'assets/videos/ms9.mp4',
    title: 'Hijrah Rasulullah Dari Mekah Ke Madinah',
  ),
  // ms11
  'muharram_ms11': _VideoEntry(
    asset: 'assets/videos/ms11.mp4',
    title: 'Puasa Sunat Asyura Diampun Dosa Setahun Yang Lalu',
  ),
  // ms12
  'muharram_ms12': _VideoEntry(
    asset: 'assets/videos/ms12.mp4',
    title: 'Mengapa Disunatkan Puasa Hari Asyura',
  ),
  // ms16
  'muharram_ms16': _VideoEntry(
    asset: 'assets/videos/ms16.mp4',
    title: 'Niat Puasa Muharram (Tasu\'a & Asyura)',
  ),
};

class _VideoEntry {
  final String asset;
  final String title;
  const _VideoEntry({required this.asset, required this.title});
}

class ScannerScreen extends StatefulWidget {
  // Jika diisi (cth 'ms5'), pengimbas HANYA menerima QR muka surat itu sahaja.
  // QR muka surat lain (cth ms7) akan ditolak. Jika null, mana-mana QR sah
  // dalam buku Muharram diterima.
  final String? expectedPage;

  const ScannerScreen({super.key, this.expectedPage});

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  bool _scanned = false; // sedang buka video — hentikan pengesanan
  bool _cooldown = false; // elak snackbar berulang (spam) utk QR tidak sah
  final MobileScannerController _controller = MobileScannerController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_scanned || _cooldown) return;
    final raw = capture.barcodes.firstOrNull?.rawValue?.trim();
    if (raw == null || raw.isEmpty) return;

    final entry = _qrVideoMap[raw];
    final expected = widget.expectedPage; // cth 'ms5'

    if (entry == null) {
      // ❌ QR TIDAK SAH — bukan QR video buku Muharram.
      final bool isMuharramQr = raw.toLowerCase().startsWith('muharram_');
      _showInvalid(isMuharramQr
          ? 'QR tidak sah — video bagi muka surat ini belum tersedia.'
          : 'QR tidak sah, pastikan muka surat buku Muharram sepadan.');
      return;
    }

    // QR ini sah, tetapi semak ia sepadan dengan muka surat artikel semasa.
    if (expected != null && raw != 'muharram_$expected') {
      // ❌ QR muka surat LAIN — cth berada di artikel ms5 tetapi imbas QR ms7.
      _showInvalid(
          'QR tidak sah — sila imbas QR pada muka surat $expected sahaja.');
      return;
    }

    // ✅ QR SAH & sepadan muka surat — mainkan video.
    setState(() => _scanned = true);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => VideoPlayerScreen(
          assetPath: entry.asset,
          title: entry.title,
        ),
      ),
    ).then((_) {
      // Benarkan imbas semula selepas kembali dari video
      if (mounted) setState(() => _scanned = false);
    });
  }

  // Papar snackbar amaran sekali sahaja, kemudian sejuk (cooldown) 2.5s
  // supaya tidak berulang-ulang selagi QR salah berada di hadapan kamera.
  void _showInvalid(String mesej) {
    setState(() => _cooldown = true);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Icon(Icons.error_outline_rounded, color: Colors.white),
              const SizedBox(width: 12),
              Expanded(child: Text(mesej)),
            ],
          ),
          backgroundColor: Colors.red.shade700,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    Timer(const Duration(milliseconds: 2500), () {
      if (mounted) setState(() => _cooldown = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: Colors.white,
        title: const Text(
          'Imbas QR Muharram',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Stack(
        children: [
          // Kamera pengimbas QR
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
          ),

          // Overlay: bingkai imbas + arahan
          _buildScanOverlay(context),
        ],
      ),
    );
  }

  Widget _buildScanOverlay(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final frameSize = size.width * 0.65;

    return Column(
      children: [
        // Ruang atas
        Expanded(
          flex: 2,
          child: Container(color: Colors.black54),
        ),

        // Baris tengah: kelabu kiri | bingkai terang | kelabu kanan
        Row(
          children: [
            Container(
              width: (size.width - frameSize) / 2,
              height: frameSize,
              color: Colors.black54,
            ),
            SizedBox(
              width: frameSize,
              height: frameSize,
              child: Stack(
                children: [
                  _corner(top: 0, left: 0),
                  _corner(top: 0, right: 0, flipH: true),
                  _corner(bottom: 0, left: 0, flipV: true),
                  _corner(bottom: 0, right: 0, flipH: true, flipV: true),
                ],
              ),
            ),
            Container(
              width: (size.width - frameSize) / 2,
              height: frameSize,
              color: Colors.black54,
            ),
          ],
        ),

        // Ruang bawah + teks arahan
        Expanded(
          flex: 3,
          child: Container(
            color: Colors.black54,
            alignment: Alignment.topCenter,
            padding: const EdgeInsets.only(top: 28),
            child: Column(
              children: [
                const Icon(Icons.qr_code_scanner_rounded,
                    color: AppColors.accent, size: 28),
                const SizedBox(height: 10),
                Text(
                  widget.expectedPage != null
                      ? 'Arahkan kamera ke QR pada muka surat ${widget.expectedPage}'
                      : 'Arahkan kamera ke QR kod dalam buku',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  'Video akan dimainkan secara automatik',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Sudut bingkai scan
  Widget _corner({
    double? top,
    double? bottom,
    double? left,
    double? right,
    bool flipH = false,
    bool flipV = false,
  }) {
    return Positioned(
      top: top,
      bottom: bottom,
      left: left,
      right: right,
      child: Transform.scale(
        scaleX: flipH ? -1.0 : 1.0,
        scaleY: flipV ? -1.0 : 1.0,
        child: Container(
          width: 36,
          height: 36,
          decoration: const BoxDecoration(
            border: Border(
              top: BorderSide(color: AppColors.accent, width: 4),
              left: BorderSide(color: AppColors.accent, width: 4),
            ),
          ),
        ),
      ),
    );
  }
}
