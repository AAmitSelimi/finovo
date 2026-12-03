import 'dart:math' as math;

import 'package:adhan/adhan.dart' as adhan;

import 'prayer_models.dart';

/// Astronomical prayer-time calculation (adhan library). Times are always
/// computed — never hard-coded — and work fully offline.
abstract final class PrayerCalculator {
  static adhan.CalculationParameters _params(PrayerSettings s) {
    final p = s.method.adhanMethod.getParameters();
    p.madhab = s.asr == AsrMethod.hanafi ? adhan.Madhab.hanafi : adhan.Madhab.shafi;
    p.highLatitudeRule = switch (s.highLatRule) {
      HighLatRule.middleOfTheNight => adhan.HighLatitudeRule.middle_of_the_night,
      HighLatRule.seventhOfTheNight => adhan.HighLatitudeRule.seventh_of_the_night,
      HighLatRule.twilightAngle => adhan.HighLatitudeRule.twilight_angle,
    };
    return p;
  }

  /// Prayer times for the calendar day of [date], in the device's time zone.
  static DayPrayerTimes forDay(SavedLocation loc, PrayerSettings s, DateTime date) {
    final pt = adhan.PrayerTimes(
      adhan.Coordinates(loc.latitude, loc.longitude),
      adhan.DateComponents(date.year, date.month, date.day),
      _params(s),
    );
    DateTime adj(PrayerName p, DateTime t) =>
        t.toLocal().add(Duration(minutes: s.adjustments[p] ?? 0));
    return DayPrayerTimes(DateTime(date.year, date.month, date.day), {
      PrayerName.fajr: adj(PrayerName.fajr, pt.fajr),
      PrayerName.sunrise: adj(PrayerName.sunrise, pt.sunrise),
      PrayerName.dhuhr: adj(PrayerName.dhuhr, pt.dhuhr),
      PrayerName.asr: adj(PrayerName.asr, pt.asr),
      PrayerName.maghrib: adj(PrayerName.maghrib, pt.maghrib),
      PrayerName.isha: adj(PrayerName.isha, pt.isha),
    });
  }

  /// The next obligatory prayer after [now] (rolls over to tomorrow's Fajr).
  static UpcomingPrayer next(SavedLocation loc, PrayerSettings s, DateTime now) {
    final today = forDay(loc, s, now);
    for (final p in fardPrayers) {
      if (today[p].isAfter(now)) return UpcomingPrayer(p, today[p]);
    }
    final tomorrow = forDay(loc, s, DateTime(now.year, now.month, now.day + 1));
    return UpcomingPrayer(PrayerName.fajr, tomorrow[PrayerName.fajr]);
  }

  /// True between Maghrib and the next sunrise (used for automatic Night theme).
  static bool isNight(SavedLocation loc, PrayerSettings s, DateTime now) {
    final today = forDay(loc, s, now);
    return now.isBefore(today[PrayerName.sunrise]) || !now.isBefore(today[PrayerName.maghrib]);
  }

  /// Qibla bearing in degrees clockwise from true north.
  static double qibla(SavedLocation loc) =>
      adhan.Qibla(adhan.Coordinates(loc.latitude, loc.longitude)).direction;

  /// Great-circle distance to the Kaaba in kilometres (haversine).
  static double distanceToKaabaKm(SavedLocation loc) {
    const r = 6371.0;
    final k = adhan.Qibla.MAKKAH;
    double rad(double d) => d * math.pi / 180;
    final dLat = rad(k.latitude - loc.latitude);
    final dLng = rad(k.longitude - loc.longitude);
    final a = math.pow(math.sin(dLat / 2), 2) +
        math.cos(rad(loc.latitude)) * math.cos(rad(k.latitude)) * math.pow(math.sin(dLng / 2), 2);
    return 2 * r * math.asin(math.sqrt(a));
  }
}
