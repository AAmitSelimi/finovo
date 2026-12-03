import 'package:adhan/adhan.dart' as adhan;

enum PrayerName { fajr, sunrise, dhuhr, asr, maghrib, isha }

const fardPrayers = [
  PrayerName.fajr,
  PrayerName.dhuhr,
  PrayerName.asr,
  PrayerName.maghrib,
  PrayerName.isha,
];

/// Supported calculation methods (subset of the adhan library's methods that
/// are documented by recognised institutions).
enum CalcMethod {
  muslimWorldLeague(adhan.CalculationMethod.muslim_world_league),
  turkey(adhan.CalculationMethod.turkey),
  egyptian(adhan.CalculationMethod.egyptian),
  karachi(adhan.CalculationMethod.karachi),
  ummAlQura(adhan.CalculationMethod.umm_al_qura),
  northAmerica(adhan.CalculationMethod.north_america),
  moonsightingCommittee(adhan.CalculationMethod.moon_sighting_committee),
  dubai(adhan.CalculationMethod.dubai),
  kuwait(adhan.CalculationMethod.kuwait),
  qatar(adhan.CalculationMethod.qatar),
  singapore(adhan.CalculationMethod.singapore);

  const CalcMethod(this.adhanMethod);
  final adhan.CalculationMethod adhanMethod;
}

/// Asr calculation: Shafiʿi/Maliki/Hanbali (shadow = 1×) or Hanafi (2×).
enum AsrMethod { standard, hanafi }

enum HighLatRule { middleOfTheNight, seventhOfTheNight, twilightAngle }

enum LocationSource { gps, city, manual }

class SavedLocation {
  const SavedLocation({
    required this.name,
    required this.latitude,
    required this.longitude,
    required this.source,
    this.country,
  });

  final String name;
  final double latitude;
  final double longitude;
  final LocationSource source;
  final String? country;

  Map<String, dynamic> toJson() => {
        'name': name,
        'lat': latitude,
        'lng': longitude,
        'source': source.name,
        if (country != null) 'country': country,
      };

  static SavedLocation? fromJson(Map<String, dynamic>? j) {
    if (j == null) return null;
    final lat = (j['lat'] as num?)?.toDouble();
    final lng = (j['lng'] as num?)?.toDouble();
    if (lat == null || lng == null || !isValidCoordinate(lat, lng)) return null;
    return SavedLocation(
      name: (j['name'] as String?) ?? '',
      latitude: lat,
      longitude: lng,
      source: LocationSource.values.asNameMap()[j['source']] ?? LocationSource.manual,
      country: j['country'] as String?,
    );
  }

  static bool isValidCoordinate(double lat, double lng) =>
      lat.isFinite && lng.isFinite && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180;
}

class PrayerSettings {
  const PrayerSettings({
    this.method = CalcMethod.muslimWorldLeague,
    this.asr = AsrMethod.standard,
    this.highLatRule = HighLatRule.twilightAngle,
    this.adjustments = const {},
  });

  final CalcMethod method;
  final AsrMethod asr;
  final HighLatRule highLatRule;

  /// Manual per-prayer offsets in minutes (e.g. to match the local mosque).
  final Map<PrayerName, int> adjustments;

  PrayerSettings copyWith({
    CalcMethod? method,
    AsrMethod? asr,
    HighLatRule? highLatRule,
    Map<PrayerName, int>? adjustments,
  }) =>
      PrayerSettings(
        method: method ?? this.method,
        asr: asr ?? this.asr,
        highLatRule: highLatRule ?? this.highLatRule,
        adjustments: adjustments ?? this.adjustments,
      );

  Map<String, dynamic> toJson() => {
        'method': method.name,
        'asr': asr.name,
        'highLat': highLatRule.name,
        'adj': {for (final e in adjustments.entries) e.key.name: e.value},
      };

  static PrayerSettings fromJson(Map<String, dynamic>? j) {
    if (j == null) return const PrayerSettings();
    final adj = <PrayerName, int>{};
    final raw = j['adj'];
    if (raw is Map) {
      for (final e in raw.entries) {
        final p = PrayerName.values.asNameMap()[e.key];
        if (p != null && e.value is int) adj[p] = (e.value as int).clamp(-30, 30);
      }
    }
    return PrayerSettings(
      method: CalcMethod.values.asNameMap()[j['method']] ?? CalcMethod.muslimWorldLeague,
      asr: AsrMethod.values.asNameMap()[j['asr']] ?? AsrMethod.standard,
      highLatRule: HighLatRule.values.asNameMap()[j['highLat']] ?? HighLatRule.twilightAngle,
      adjustments: adj,
    );
  }
}

class DayPrayerTimes {
  const DayPrayerTimes(this.date, this.times);
  final DateTime date;
  final Map<PrayerName, DateTime> times;
  DateTime operator [](PrayerName p) => times[p]!;
}

class UpcomingPrayer {
  const UpcomingPrayer(this.prayer, this.time);
  final PrayerName prayer;
  final DateTime time;
}
