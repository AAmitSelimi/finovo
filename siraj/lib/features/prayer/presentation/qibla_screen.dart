import 'dart:math' as math;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/components.dart';
import '../data/prayer_providers.dart';
import '../domain/prayer_calculator.dart';
import '../domain/sun_qibla.dart';
import '../../../core/clock.dart';
import 'prayer_labels.dart';

/// One reading of the device compass.
class CompassReading {
  const CompassReading(this.heading, this.accuracy);

  /// Degrees clockwise from north (0–360).
  final double heading;

  /// Estimated error in degrees, if the platform reports it.
  final double? accuracy;

  bool get needsCalibration => accuracy == null || accuracy! > 25 || accuracy! < 0;
}

/// Device compass. Emits `null` once if the device has no compass sensor
/// (e.g. web or devices without magnetometer).
final compassProvider = StreamProvider<CompassReading?>((ref) {
  if (kIsWeb) return Stream.value(null);
  final events = FlutterCompass.events;
  if (events == null) return Stream.value(null);
  return events.where((e) => e.heading != null).map((e) => CompassReading((e.heading! + 360) % 360, e.accuracy));
});

/// Smallest signed angle a → b in degrees (−180 … 180].
double angleDelta(double a, double b) {
  var d = (b - a) % 360;
  if (d > 180) d -= 360;
  if (d <= -180) d += 360;
  return d;
}

/// Qibla direction: live compass when a sensor is available, otherwise the
/// bearing from true north.
class QiblaScreen extends ConsumerStatefulWidget {
  const QiblaScreen({super.key});

  @override
  ConsumerState<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends ConsumerState<QiblaScreen> {
  bool _wasAligned = false;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    final loc = ref.watch(locationProvider);
    final textTheme = Theme.of(context).textTheme;
    if (loc == null) {
      return SirajPage(title: l.qiblaTitle, showBack: true, children: [
        SirajCard(
          child: InfoState(
            icon: Icons.explore_outlined,
            title: l.setLocationTitle,
            body: l.setLocationBody,
            action: FilledButton(onPressed: () => context.go(Routes.prayerLocation), child: Text(l.setLocationAction)),
          ),
        ),
      ]);
    }
    final bearing = PrayerCalculator.qibla(loc);
    final km = PrayerCalculator.distanceToKaabaKm(loc);
    final compass = ref.watch(compassProvider);
    final reading = compass.value;
    final hasSensor = compass.hasValue && reading != null;
    final delta = hasSensor ? angleDelta(reading.heading, bearing) : null;
    final aligned = delta != null && delta.abs() <= 3;
    if (aligned && !_wasAligned) HapticFeedback.mediumImpact();
    _wasAligned = aligned;
    return SirajPage(
      title: l.qiblaTitle,
      showBack: true,
      children: [
        SirajCard(
          child: Column(children: [
            Text(loc.name, style: textTheme.titleMedium),
            const SizedBox(height: SirajSpace.l),
            SizedBox(
              width: 240,
              height: 240,
              child: Semantics(
                label: l.qiblaBearing(bearing.toStringAsFixed(1)),
                child: CustomPaint(painter: _DialPainter(t, bearing, heading: reading?.heading, aligned: aligned)),
              ),
            ),
            const SizedBox(height: SirajSpace.l),
            if (delta != null)
              Text(
                aligned ? l.qiblaAligned : l.qiblaTurn(delta.abs().round(), delta > 0 ? l.directionRight : l.directionLeft),
                style: textTheme.titleLarge?.copyWith(color: aligned ? t.primary : t.textPrimary),
              ),
            Text('${bearing.toStringAsFixed(1)}°', style: textTheme.displayMedium),
            Text(l.qiblaBearing(bearing.toStringAsFixed(1)), textAlign: TextAlign.center, style: textTheme.bodyMedium),
            const SizedBox(height: SirajSpace.s),
            Text(l.distanceToKaaba(km.round().toString()), style: textTheme.bodySmall),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        if (compass.isLoading)
          const LinearProgressIndicator()
        else if (!hasSensor)
          SirajCard(child: Text(l.compassUnavailable, style: textTheme.bodySmall))
        else if (reading.needsCalibration)
          SirajCard(
            color: t.accentSoft,
            child: Row(children: [
              Icon(Icons.all_inclusive, color: t.accent, size: 32),
              const SizedBox(width: SirajSpace.m),
              Expanded(child: Text(l.compassCalibrate, style: textTheme.bodyMedium)),
            ]),
          ),
        const SizedBox(height: SirajSpace.s),
        Text(hasSensor ? l.compassHowTo : l.qiblaHowTo, style: textTheme.bodySmall),
        const SizedBox(height: SirajSpace.l),
        _SunQiblaCard(lat: loc.latitude, lng: loc.longitude, bearing: bearing),
      ],
    );
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter(this.t, this.bearing, {this.heading, this.aligned = false});
  final SirajTokens t;
  final double bearing;

  /// Device heading; when set, the dial rotates so N points to north.
  final double? heading;
  final bool aligned;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    if (heading != null) {
      // Fixed marker at the top of the phone.
      final top = Path()
        ..moveTo(c.dx, 0)
        ..lineTo(c.dx - 8, 12)
        ..lineTo(c.dx + 8, 12)
        ..close();
      canvas.drawPath(top, Paint()..color = aligned ? t.primary : t.textSecondary);
      canvas.save();
      canvas.translate(c.dx, c.dy);
      canvas.rotate(-heading! * math.pi / 180);
      canvas.translate(-c.dx, -c.dy);
    }
    final r = size.shortestSide / 2 - 6;
    canvas.drawCircle(c, r, Paint()..color = t.surfaceAlt);
    canvas.drawCircle(c, r, Paint()
      ..color = t.border
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2);
    final tick = Paint()..color = t.textSecondary..strokeWidth = 1.2;
    for (var i = 0; i < 72; i++) {
      final a = i * 5 * math.pi / 180;
      final inner = i % 18 == 0 ? r - 16 : (i % 2 == 0 ? r - 9 : r - 5);
      canvas.drawLine(c + Offset(math.sin(a) * inner, -math.cos(a) * inner),
          c + Offset(math.sin(a) * r, -math.cos(a) * r), tick);
    }
    final tp = TextPainter(
      text: TextSpan(text: 'N', style: TextStyle(color: t.danger, fontWeight: FontWeight.w800, fontSize: 16)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, c + Offset(-tp.width / 2, -r + 18));
    // Qibla needle.
    final a = bearing * math.pi / 180;
    final tip = c + Offset(math.sin(a) * (r - 22), -math.cos(a) * (r - 22));
    final needle = Paint()
      ..color = t.accent
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(c, tip, needle);
    canvas.drawCircle(tip, 9, Paint()..color = t.accent);
    canvas.drawCircle(c, 6, Paint()..color = t.primary);
    if (heading != null) canvas.restore();
  }

  @override
  bool shouldRepaint(_DialPainter old) => old.bearing != bearing || old.t != t || old.heading != heading || old.aligned != aligned;
}

/// Compass-free Qibla check: when the sun stands in (or opposite to) the
/// Qibla direction at the user's location.
class _SunQiblaCard extends ConsumerWidget {
  const _SunQiblaCard({required this.lat, required this.lng, required this.bearing});
  final double lat;
  final double lng;
  final double bearing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final today = ref.watch(todayProvider);
    final now = ref.watch(minuteProvider);
    final days = [today, DateTime(today.year, today.month, today.day + 1)];
    final moments = [
      for (final d in days) ...sunQiblaMoments(d, lat, lng, bearing).where((m) => m.time.isAfter(now)),
    ].take(3).toList();
    return SirajCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.wb_sunny_outlined, color: t.accent),
          const SizedBox(width: SirajSpace.s),
          Expanded(child: Text(l.sunQiblaTitle, style: tt.titleMedium)),
        ]),
        const SizedBox(height: SirajSpace.s),
        Text(l.sunQiblaDesc, style: tt.bodySmall),
        const SizedBox(height: SirajSpace.s),
        if (moments.isEmpty)
          Text(l.sunQiblaNone, style: tt.bodyMedium)
        else
          for (final m in moments)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                SizedBox(
                  width: 92,
                  child: Text(
                    '${m.time.day != today.day ? '${l.tomorrow} ' : ''}${formatTime(context, m.time)}',
                    style: tt.titleSmall?.copyWith(color: t.primary),
                  ),
                ),
                Expanded(child: Text(m.facing ? l.sunQiblaFacing : l.sunQiblaShadow, style: tt.bodyMedium)),
              ]),
            ),
      ]),
    );
  }
}
