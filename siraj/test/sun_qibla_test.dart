import 'package:adhan/adhan.dart' as adhan;
import 'package:flutter_test/flutter_test.dart';
import 'package:siraj/features/prayer/domain/sun_qibla.dart';

void main() {
  // On these dates the sun stands directly over the Kaaba (published by
  // astronomers, used for traditional Qibla checks): 28 May ~09:18 UTC and
  // 16 July ~09:27 UTC. At that moment the sun's azimuth anywhere it is up
  // equals the Qibla bearing – an independent check of the solar algorithm.
  const cities = {'Berlin': (52.52, 13.405), 'Tirana': (41.33, 19.82), 'Istanbul': (41.01, 28.98)};
  for (final e in cities.entries) {
    test('sun azimuth equals the Qibla when the sun is over the Kaaba – ${e.key}', () {
      final (lat, lng) = e.value;
      final qibla = adhan.Qibla(adhan.Coordinates(lat, lng)).direction;
      final az = sunPosition(DateTime.utc(2026, 5, 28, 9, 18), lat, lng).azimuth;
      expect((az - qibla).abs(), lessThan(1.5), reason: 'azimuth $az vs qibla $qibla');
      final moments = sunQiblaMoments(DateTime.utc(2026, 7, 16), lat, lng, qibla);
      final facing = moments.where((m) => m.facing).toList();
      expect(facing, isNotEmpty);
      final target = DateTime.utc(2026, 7, 16, 9, 27);
      expect(facing.map((m) => m.time.toUtc().difference(target).inMinutes.abs()).reduce((a, b) => a < b ? a : b), lessThan(8));
    });
  }

  test('solar noon in the northern hemisphere is due south and altitude is plausible', () {
    // Berlin, 21 June: solar noon = 12:00 − 13.4°×4 min + equation of time ≈ 11:08 UTC, max altitude ~61°.
    final p = sunPosition(DateTime.utc(2026, 6, 21, 11, 8), 52.52, 13.405);
    expect((p.azimuth - 180).abs(), lessThan(2));
    expect(p.altitude, closeTo(61, 1));
  });

  test('no moments are reported while the sun is below the horizon', () {
    // Tromsø in December (polar night): the sun never rises.
    final qibla = adhan.Qibla(adhan.Coordinates(69.65, 18.96)).direction;
    expect(sunQiblaMoments(DateTime.utc(2026, 12, 15), 69.65, 18.96, qibla), isEmpty);
  });
}
