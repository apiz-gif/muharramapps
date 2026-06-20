import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:flutter_timezone/flutter_timezone.dart';

/// Servis notifikasi waktu solat.
/// Notifikasi berbunyi menggunakan bunyi notifikasi lalai telefon pengguna.
class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const AndroidNotificationChannel _channel = AndroidNotificationChannel(
    'waktu_solat_channel',
    'Notifikasi Waktu Solat',
    description: 'Peringatan masuk waktu solat',
    importance: Importance.max,
    playSound: true, // guna bunyi notifikasi lalai telefon
    enableVibration: true,
  );

  static bool _ready = false;

  /// Panggil sekali semasa app dimulakan.
  static Future<void> init() async {
    if (_ready) return;

    // Sediakan zon waktu untuk penjadualan tepat.
    tzdata.initializeTimeZones();
    try {
      final localTz = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(localTz));
    } catch (_) {
      // biar lalai (UTC) jika gagal
    }

    const androidInit =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosInit = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    await _plugin.initialize(
      const InitializationSettings(android: androidInit, iOS: iosInit),
    );

    // Cipta channel (Android) dengan bunyi lalai.
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.createNotificationChannel(_channel);

    _ready = true;
  }

  /// Minta kebenaran notifikasi (Android 13+ / iOS).
  static Future<void> requestPermission() async {
    await _plugin
        .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin>()
        ?.requestNotificationsPermission();
    await _plugin
        .resolvePlatformSpecificImplementation<
            IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(alert: true, badge: true, sound: true);
  }

  static NotificationDetails get _details => const NotificationDetails(
        android: AndroidNotificationDetails(
          'waktu_solat_channel',
          'Notifikasi Waktu Solat',
          channelDescription: 'Peringatan masuk waktu solat',
          importance: Importance.max,
          priority: Priority.high,
          playSound: true, // bunyi notifikasi lalai telefon
          enableVibration: true,
          category: AndroidNotificationCategory.alarm,
        ),
        iOS: DarwinNotificationDetails(presentSound: true),
      );

  /// Jadual notifikasi harian berulang pada waktu solat tertentu.
  /// [id] mesti unik bagi setiap waktu (cth: index 0..4).
  static Future<void> scheduleDaily({
    required int id,
    required String prayerName,
    required TimeOfDay time,
  }) async {
    if (!_ready) await init();

    await _plugin.zonedSchedule(
      id,
      'Waktu Solat $prayerName',
      'Telah masuk waktu solat $prayerName. Marilah menunaikan solat.',
      _nextInstanceOf(time),
      _details,
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      uiLocalNotificationDateInterpretation:
          UILocalNotificationDateInterpretation.absoluteTime,
      matchDateTimeComponents: DateTimeComponents.time, // ulang setiap hari
    );
  }

  /// Batalkan notifikasi bagi satu waktu.
  static Future<void> cancel(int id) async {
    await _plugin.cancel(id);
  }

  /// Uji notifikasi serta-merta (untuk pengesahan bunyi).
  static Future<void> showTestNow(String prayerName) async {
    if (!_ready) await init();
    await _plugin.show(
      999,
      'Notifikasi Dihidupkan',
      'Anda akan menerima peringatan berbunyi untuk waktu $prayerName.',
      _details,
    );
  }

  static tz.TZDateTime _nextInstanceOf(TimeOfDay time) {
    final now = tz.TZDateTime.now(tz.local);
    var scheduled = tz.TZDateTime(
        tz.local, now.year, now.month, now.day, time.hour, time.minute);
    if (scheduled.isBefore(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }
}
