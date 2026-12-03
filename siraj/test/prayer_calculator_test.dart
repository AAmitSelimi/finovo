import 'package:flutter_test/flutter_test.dart';
import 'package:siraj/features/prayer/domain/prayer_calculator.dart';
import 'package:siraj/features/prayer/domain/prayer_models.dart';

void main() {
  const berlin = SavedLocation(name: 'Berlin', latitude: 52.52, longitude: 13.405, source: LocationSource.city);
  const mecca = SavedLocation(name: 'Makkah', latitude: 21.4225, longitude: 39.8262, source: LocationSource.city);
  const s = PrayerSettings();

  test('times are strictly ordered on summer and winter days', () {
    for (final day in [DateTime(2026, 6, 21), DateTime(2026, 12, 21), DateTime(2026, 3, 20)]) {
      final t = PrayerCalculator.forDay(berlin, s, day);
      final order = [for (final p in PrayerName.values) t[p]];
      for (var i = 1; i < order.length; i++) {
        expect(order[i].isAfter(order[i - 1]), isTrue, reason: '$day ${PrayerName.values[i]}');
      }
    }
  });

  test('high-latitude summer still yields Fajr and Isha', () {
    final t = PrayerCalculator.forDay(berlin, s, DateTime(2026, 6, 21));
    expect(t[PrayerName.fajr].isBefore(t[PrayerName.sunrise]), isTrue);
    expect(t[PrayerName.isha].isAfter(t[PrayerName.maghrib]), isTrue);
  });

  test('Hanafi Asr is later than standard Asr', () {
    final day = DateTime(2026, 9, 1);
    final std = PrayerCalculator.forDay(berlin, s, day)[PrayerName.asr];
    final han = PrayerCalculator.forDay(berlin, s.copyWith(asr: AsrMethod.hanafi), day)[PrayerName.asr];
    expect(han.isAfter(std), isTrue);
  });

  test('manual adjustments shift only the chosen prayer', () {
    final day = DateTime(2026, 9, 1);
    final base = PrayerCalculator.forDay(berlin, s, day);
    final adj = PrayerCalculator.forDay(berlin, s.copyWith(adjustments: {PrayerName.isha: 5}), day);
    expect(adj[PrayerName.isha].difference(base[PrayerName.isha]), const Duration(minutes: 5));
    expect(adj[PrayerName.fajr], base[PrayerName.fajr]);
  });

  test('next prayer rolls over to tomorrow\'s Fajr after Isha', () {
    final day = DateTime(2026, 9, 1);
    final t = PrayerCalculator.forDay(berlin, s, day);
    final afterIsha = t[PrayerName.isha].add(const Duration(minutes: 1));
    final next = PrayerCalculator.next(berlin, s, afterIsha);
    expect(next.prayer, PrayerName.fajr);
    expect(next.time.day, 2);
    final beforeDhuhr = t[PrayerName.dhuhr].subtract(const Duration(minutes: 1));
    expect(PrayerCalculator.next(berlin, s, beforeDhuhr).prayer, PrayerName.dhuhr);
  });

  test('night window is Maghrib → sunrise', () {
    final day = DateTime(2026, 9, 1);
    final t = PrayerCalculator.forDay(berlin, s, day);
    expect(PrayerCalculator.isNight(berlin, s, t[PrayerName.maghrib].add(const Duration(minutes: 1))), isTrue);
    expect(PrayerCalculator.isNight(berlin, s, t[PrayerName.dhuhr]), isFalse);
    expect(PrayerCalculator.isNight(berlin, s, t[PrayerName.fajr]), isTrue);
  });

  test('Qibla bearing and distance from Berlin are plausible', () {
    final q = PrayerCalculator.qibla(berlin);
    expect(q, inInclusiveRange(135.0, 138.5));
    expect(PrayerCalculator.distanceToKaabaKm(berlin), inInclusiveRange(4100.0, 4400.0));
    expect(PrayerCalculator.distanceToKaabaKm(mecca), lessThan(1));
  });

  test('settings JSON round-trip and corrupt input', () {
    final custom = s.copyWith(method: CalcMethod.turkey, asr: AsrMethod.hanafi, adjustments: {PrayerName.fajr: -3});
    final back = PrayerSettings.fromJson(custom.toJson());
    expect(back.method, CalcMethod.turkey);
    expect(back.asr, AsrMethod.hanafi);
    expect(back.adjustments[PrayerName.fajr], -3);
    final bad = PrayerSettings.fromJson({'method': 'nope', 'adj': {'fajr': 999}});
    expect(bad.method, CalcMethod.muslimWorldLeague);
    expect(bad.adjustments[PrayerName.fajr], 30);
  });

  test('location validation rejects impossible coordinates', () {
    expect(SavedLocation.fromJson({'lat': 91, 'lng': 0}), isNull);
    expect(SavedLocation.fromJson({'lat': 10, 'lng': 181}), isNull);
    expect(SavedLocation.fromJson({'lat': 51.18, 'lng': 6.44, 'name': 'MG', 'source': 'city'})?.source, LocationSource.city);
  });
}
