import 'package:flutter/material.dart';
import 'package:adhan/adhan.dart';
import 'package:muharramapps/perkhidmatan_lokasi.dart';

/// Satu waktu solat tunggal.
class PrayerSlot {
  final String name;
  final IconData icon;
  final TimeOfDay time;
  const PrayerSlot(this.name, this.icon, this.time);
}

/// Hasil pengiraan waktu solat (dikongsi antara Home & Halaman Waktu Solat).
class PrayerResult {
  final List<PrayerSlot> slots;
  final String locationLabel;
  final bool usedLocation; // true jika berjaya guna GPS

  const PrayerResult({
    required this.slots,
    required this.locationLabel,
    required this.usedLocation,
  });
}

/// Servis dikongsi supaya Home dan Halaman Waktu Solat
/// memaparkan waktu solat yang SAMA, dikira dari lokasi semasa.
class PrayerService {
  static const List<String> names = [
    'Subuh',
    'Zohor',
    'Asar',
    'Maghrib',
    'Isyak',
  ];

  static const List<IconData> icons = [
    Icons.wb_twilight_rounded,
    Icons.wb_sunny_rounded,
    Icons.cloud_outlined,
    Icons.nights_stay_outlined,
    Icons.nights_stay_rounded,
  ];

  // Waktu lalai jika lokasi tidak tersedia.
  static final List<TimeOfDay> _fallback = [
    const TimeOfDay(hour: 5, minute: 50),
    const TimeOfDay(hour: 13, minute: 20),
    const TimeOfDay(hour: 16, minute: 40),
    const TimeOfDay(hour: 19, minute: 25),
    const TimeOfDay(hour: 20, minute: 40),
  ];

  /// Kira waktu solat hari ini berdasarkan lokasi semasa.
  static Future<PrayerResult> getTodayPrayers() async {
    final pos = await LocationService.getCurrentPosition();
    if (pos != null) {
      final coordinates = Coordinates(pos.latitude, pos.longitude);
      final params = CalculationMethod.muslim_world_league.getParameters();
      params.madhab = Madhab.shafi;
      final t = PrayerTimes.today(coordinates, params);

      final times = [
        TimeOfDay.fromDateTime(t.fajr.toLocal()),
        TimeOfDay.fromDateTime(t.dhuhr.toLocal()),
        TimeOfDay.fromDateTime(t.asr.toLocal()),
        TimeOfDay.fromDateTime(t.maghrib.toLocal()),
        TimeOfDay.fromDateTime(t.isha.toLocal()),
      ];

      final place =
          await LocationService.getPlaceName(pos.latitude, pos.longitude);

      return PrayerResult(
        slots: List.generate(
            5, (i) => PrayerSlot(names[i], icons[i], times[i])),
        locationLabel: place,
        usedLocation: true,
      );
    }

    // Fallback
    return PrayerResult(
      slots: List.generate(
          5, (i) => PrayerSlot(names[i], icons[i], _fallback[i])),
      locationLabel: 'Lokasi tidak tersedia',
      usedLocation: false,
    );
  }

  static int _minutes(TimeOfDay t) => t.hour * 60 + t.minute;

  /// Indeks waktu solat seterusnya (0..4). Jika semua telah lepas → 0 (Subuh esok).
  static int nextIndex(List<PrayerSlot> slots, DateTime now) {
    final nowMin = now.hour * 60 + now.minute;
    for (int i = 0; i < slots.length; i++) {
      if (nowMin < _minutes(slots[i].time)) return i;
    }
    return 0;
  }

  /// Indeks waktu solat yang sedang berjalan sekarang.
  static int activeIndex(List<PrayerSlot> slots, DateTime now) {
    final nowMin = now.hour * 60 + now.minute;
    int active = 0;
    for (int i = 0; i < slots.length; i++) {
      if (nowMin >= _minutes(slots[i].time)) active = i;
    }
    return active;
  }

  static String formatTime(TimeOfDay t) {
    final h12 = t.hour % 12 == 0 ? 12 : t.hour % 12;
    final period = t.hour < 12 ? 'am' : 'pm';
    return '$h12:${t.minute.toString().padLeft(2, '0')} $period';
  }
}
