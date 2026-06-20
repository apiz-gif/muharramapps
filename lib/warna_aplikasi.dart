import 'package:flutter/material.dart';

/// Palet warna tunggal & selaras untuk seluruh aplikasi Muharram.
/// Gunakan rujukan ini di mana-mana — JANGAN tulis kod hex secara terus lagi.
class AppColors {
  AppColors._();

  // --- Warna Teras ---
  /// Emas / aksen utama
  static const Color accent = Color(0xFFF4B942);

  /// Emerald gelap (warna utama gelap — header, teks, AppBar)
  static const Color primaryDark = Color(0xFF12372A);

  /// Emerald (warna utama — ikon, penonjolan)
  static const Color primary = Color(0xFF0F766E);

  /// Emerald paling gelap (latar kompas, kotak ikon)
  static const Color emeraldDeep = Color(0xFF0A241A);

  /// Emerald cerah (penonjolan kecerunan)
  static const Color emeraldBright = Color(0xFF10B981);

  // --- Permukaan ---
  /// Latar belakang krim aplikasi
  static const Color background = Color(0xFFF7F4ED);

  /// Permukaan emerald lembut (kad)
  static const Color surfaceSoft = Color(0xFFE6F4F1);

  // --- Kecerunan piawai ---
  /// Kecerunan emerald standard untuk kad penonjolan
  static const LinearGradient emeraldGradient = LinearGradient(
    colors: [primary, primaryDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  /// Kecerunan emerald cerah (kad "Seterusnya" di Home)
  static const LinearGradient brightEmeraldGradient = LinearGradient(
    colors: [emeraldBright, primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // --- Kecerunan ikon setiap waktu solat (dekoratif, ikut urutan Subuh..Isyak) ---
  static const List<List<Color>> prayerGradients = [
    [Color(0xFF4CA1AF), Color(0xFF2C3E50)], // Subuh — biru lembut
    [Color(0xFFFFB75E), Color(0xFFED8F03)], // Zohor — oren matahari
    [Color(0xFFF7971E), Color(0xFFFFD200)], // Asar — jingga petang
    [Color(0xFF3A1C71), Color(0xFFD76D77)], // Maghrib — senja ungu
    [Color(0xFF141E30), Color(0xFF243B55)], // Isyak — biru gelap malam
  ];
}
