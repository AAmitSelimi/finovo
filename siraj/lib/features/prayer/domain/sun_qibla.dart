import 'dart:math' as math;

/// Solar position (NOAA algorithm, accuracy well under 1° for 1950–2050).
/// Returns azimuth (degrees clockwise from true north) and altitude (degrees)
/// for the UTC instant [utc] at [lat]/[lng].
({double azimuth, double altitude}) sunPosition(DateTime utc, double lat, double lng) {
  final u = utc.toUtc();
  double rad(double d) => d * math.pi / 180;
  double deg(double r) => r * 180 / math.pi;
  final jd = u.millisecondsSinceEpoch / 86400000.0 + 2440587.5;
  final t = (jd - 2451545.0) / 36525.0;
  final l0 = (280.46646 + t * (36000.76983 + t * 0.0003032)) % 360;
  final m = 357.52911 + t * (35999.05029 - 0.0001537 * t);
  final e = 0.016708634 - t * (0.000042037 + 0.0000001267 * t);
  final c = math.sin(rad(m)) * (1.914602 - t * (0.004817 + 0.000014 * t)) +
      math.sin(rad(2 * m)) * (0.019993 - 0.000101 * t) +
      math.sin(rad(3 * m)) * 0.000289;
  final trueLong = l0 + c;
  final omega = 125.04 - 1934.136 * t;
  final lambda = trueLong - 0.00569 - 0.00478 * math.sin(rad(omega));
  final eps0 = 23 + (26 + (21.448 - t * (46.815 + t * (0.00059 - t * 0.001813))) / 60) / 60;
  final eps = eps0 + 0.00256 * math.cos(rad(omega));
  final decl = deg(math.asin(math.sin(rad(eps)) * math.sin(rad(lambda))));
  final y = math.pow(math.tan(rad(eps / 2)), 2).toDouble();
  final eqTime = 4 *
      deg(y * math.sin(2 * rad(l0)) -
          2 * e * math.sin(rad(m)) +
          4 * e * y * math.sin(rad(m)) * math.cos(2 * rad(l0)) -
          0.5 * y * y * math.sin(4 * rad(l0)) -
          1.25 * e * e * math.sin(2 * rad(m)));
  final minutes = u.hour * 60 + u.minute + u.second / 60 + u.millisecond / 60000;
  final trueSolar = (minutes + eqTime + 4 * lng) % 1440;
  var hourAngle = trueSolar / 4 - 180;
  if (hourAngle < -180) hourAngle += 360;
  final cosZen = math.sin(rad(lat)) * math.sin(rad(decl)) + math.cos(rad(lat)) * math.cos(rad(decl)) * math.cos(rad(hourAngle));
  final zenith = deg(math.acos(cosZen.clamp(-1.0, 1.0)));
  final az = deg(math.atan2(
    math.sin(rad(hourAngle)),
    math.cos(rad(hourAngle)) * math.sin(rad(lat)) - math.tan(rad(decl)) * math.cos(rad(lat)),
  ));
  return (azimuth: (az + 180) % 360, altitude: 90 - zenith);
}

/// Moments of a day when the sun can be used to find the Qibla without a
/// compass: [facing] – the sun stands exactly in the Qibla direction (face
/// the sun); [shadow] – the sun stands exactly opposite (a vertical stick's
/// shadow points to the Qibla).
class SunQiblaMoment {
  const SunQiblaMoment(this.time, {required this.facing});
  final DateTime time;
  final bool facing;
}

/// Finds the moments on the local calendar day of [day] (device time zone)
/// when the sun's azimuth equals [qibla] or [qibla] + 180°, with the sun at
/// least [minAltitude] degrees above the horizon (so shadows are usable).
List<SunQiblaMoment> sunQiblaMoments(DateTime day, double lat, double lng, double qibla, {double minAltitude = 5}) {
  final start = DateTime(day.year, day.month, day.day);
  double diff(DateTime t, double target) {
    final a = sunPosition(t.toUtc(), lat, lng).azimuth;
    return ((a - target + 540) % 360) - 180; // signed difference in (-180, 180]
  }

  final out = <SunQiblaMoment>[];
  for (final (target, facing) in [(qibla % 360, true), ((qibla + 180) % 360, false)]) {
    var prevT = start;
    var prev = diff(prevT, target);
    for (var m = 2; m <= 24 * 60; m += 2) {
      final t = start.add(Duration(minutes: m));
      final d = diff(t, target);
      // A sign change with small magnitude is a real crossing (not the ±180 wrap).
      if (prev.sign != d.sign && prev.abs() < 90 && d.abs() < 90) {
        var a = prevT, b = t, da = prev;
        for (var k = 0; k < 20; k++) {
          final mid = a.add(Duration(milliseconds: b.difference(a).inMilliseconds ~/ 2));
          final dm = diff(mid, target);
          if (dm.sign == da.sign) {
            a = mid;
            da = dm;
          } else {
            b = mid;
          }
        }
        final when = a;
        if (sunPosition(when.toUtc(), lat, lng).altitude >= minAltitude) out.add(SunQiblaMoment(when, facing: facing));
      }
      prevT = t;
      prev = d;
    }
  }
  out.sort((a, b) => a.time.compareTo(b.time));
  return out;
}
