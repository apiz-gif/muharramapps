import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerScreen extends StatelessWidget {
  const ScannerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Imbas QR Muharram')),
      body: MobileScanner(
        // Fungsi ini dipanggil setiap kali QR dikesan
        onDetect: (capture) {
          final List<Barcode> barcodes = capture.barcodes;
          for (final barcode in barcodes) {
            debugPrint('QR Ditemui: ${barcode.rawValue}');
            
            // Contoh logik: Jika QR dikesan, pergi ke skrin AR
            if (barcode.rawValue == "muharram_npc") {
               // Hentikan scanner dan pindah ke skrin AR
               Navigator.pushNamed(context, '/ar_screen');
            }
          }
        },
      ),
    );
  }
}