import 'dart:math' as math;
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationService {
  // Dapatkan nama kawasan (cth: "Sintok, Kedah") daripada koordinat
  static Future<String> getPlaceName(double lat, double lon) async {
    try {
      final placemarks = await placemarkFromCoordinates(lat, lon);
      if (placemarks.isNotEmpty) {
        final p = placemarks.first;
        // Pilih nama kawasan paling bermakna
        final locality = p.locality?.isNotEmpty == true
            ? p.locality
            : (p.subLocality?.isNotEmpty == true
                ? p.subLocality
                : p.subAdministrativeArea);
        final region = p.administrativeArea;
        final parts = <String>[];
        if (locality != null && locality.isNotEmpty) parts.add(locality);
        if (region != null && region.isNotEmpty && region != locality) {
          parts.add(region);
        }
        if (parts.isNotEmpty) return parts.join(', ');
      }
    } catch (_) {}
    return 'Lokasi tidak diketahui';
  }

  static Future<Position?> getCurrentPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return null;
    }
    if (permission == LocationPermission.deniedForever) return null;

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(accuracy: LocationAccuracy.medium),
    );
  }

  static double calculateQibla(double userLat, double userLon) {
    const double meccaLat = 21.4225 * math.pi / 180;
    const double meccaLon = 39.8262 * math.pi / 180;
    final double latRad = userLat * math.pi / 180;
    final double lonRad = userLon * math.pi / 180;
    final double deltaLon = meccaLon - lonRad;

    final double y = math.sin(deltaLon);
    final double x =
        math.cos(latRad) * math.tan(meccaLat) - math.sin(latRad) * math.cos(deltaLon);

    double qibla = math.atan2(y, x) * 180 / math.pi;
    if (qibla < 0) qibla += 360;
    return qibla;
  }

  static String getCardinalDirection(double degrees) {
    if (degrees >= 337.5 || degrees < 22.5) return 'Utara';
    if (degrees < 67.5) return 'Timur Laut';
    if (degrees < 112.5) return 'Timur';
    if (degrees < 157.5) return 'Tenggara';
    if (degrees < 202.5) return 'Selatan';
    if (degrees < 247.5) return 'Barat Daya';
    if (degrees < 292.5) return 'Barat';
    return 'Barat Laut';
  }
}
