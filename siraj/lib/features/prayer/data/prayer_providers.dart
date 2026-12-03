import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../core/clock.dart';
import '../../../core/storage/prefs.dart';
import '../domain/prayer_calculator.dart';
import '../domain/prayer_models.dart';

class PrayerSettingsController extends Notifier<PrayerSettings> {
  @override
  PrayerSettings build() =>
      PrayerSettings.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.prayerSettings));

  Future<void> update(PrayerSettings s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.prayerSettings, s.toJson());
  }
}

final prayerSettingsProvider =
    NotifierProvider<PrayerSettingsController, PrayerSettings>(PrayerSettingsController.new);

enum LocationError { serviceDisabled, permissionDenied, permissionDeniedForever, unavailable }

class LocationException implements Exception {
  const LocationException(this.error);
  final LocationError error;
}

class LocationController extends Notifier<SavedLocation?> {
  @override
  SavedLocation? build() =>
      SavedLocation.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.prayerLocation));

  Future<void> set(SavedLocation loc) async {
    state = loc;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.prayerLocation, loc.toJson());
  }

  /// Requests permission and reads the device position. Coordinates are only
  /// stored on this device.
  Future<SavedLocation> detect({required String label}) async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationException(LocationError.serviceDisabled);
    }
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied) {
      throw const LocationException(LocationError.permissionDenied);
    }
    if (permission == LocationPermission.deniedForever) {
      throw const LocationException(LocationError.permissionDeniedForever);
    }
    try {
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 20),
        ),
      );
      final loc = SavedLocation(
        name: label,
        latitude: double.parse(pos.latitude.toStringAsFixed(4)),
        longitude: double.parse(pos.longitude.toStringAsFixed(4)),
        source: LocationSource.gps,
      );
      await set(loc);
      return loc;
    } on Exception {
      throw const LocationException(LocationError.unavailable);
    }
  }
}

final locationProvider =
    NotifierProvider<LocationController, SavedLocation?>(LocationController.new);

class City {
  const City(this.name, this.country, this.lat, this.lng);
  final String name;
  final String country;
  final double lat;
  final double lng;
}

final citiesProvider = FutureProvider<List<City>>((ref) async {
  final raw = jsonDecode(await rootBundle.loadString('assets/data/cities.json')) as Map;
  return [
    for (final c in raw['cities'] as List)
      City(c['name'] as String, c['country'] as String, (c['lat'] as num).toDouble(),
          (c['lng'] as num).toDouble()),
  ];
});

/// Today's times, or null while no location is configured.
final todayPrayerTimesProvider = Provider<DayPrayerTimes?>((ref) {
  final loc = ref.watch(locationProvider);
  if (loc == null) return null;
  return PrayerCalculator.forDay(loc, ref.watch(prayerSettingsProvider), ref.watch(todayProvider));
});

/// Next obligatory prayer (recomputed each minute).
final nextPrayerProvider = Provider<UpcomingPrayer?>((ref) {
  final loc = ref.watch(locationProvider);
  if (loc == null) return null;
  return PrayerCalculator.next(loc, ref.watch(prayerSettingsProvider), ref.watch(minuteProvider));
});

/// Whether it is currently night according to prayer times, or null if unknown.
final isNightByPrayerTimesProvider = Provider<bool?>((ref) {
  final loc = ref.watch(locationProvider);
  if (loc == null) return null;
  return PrayerCalculator.isNight(loc, ref.watch(prayerSettingsProvider), ref.watch(minuteProvider));
});
