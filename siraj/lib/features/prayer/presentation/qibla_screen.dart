import 'dart:math' as math;

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/components.dart';
import '../data/prayer_providers.dart';
import '../domain/prayer_calculator.dart';

/// Qibla direction as a bearing from true north. The live sensor compass
/// (with calibration) is part of Phase 5.
class QiblaScreen extends ConsumerWidget {
  const QiblaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
                child: CustomPaint(painter: _DialPainter(t, bearing)),
              ),
            ),
            const SizedBox(height: SirajSpace.l),
            Text('${bearing.toStringAsFixed(1)}°', style: textTheme.displayMedium),
            Text(l.qiblaBearing(bearing.toStringAsFixed(1)), textAlign: TextAlign.center, style: textTheme.bodyMedium),
            const SizedBox(height: SirajSpace.s),
            Text(l.distanceToKaaba(km.round().toString()), style: textTheme.bodySmall),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        Text(l.qiblaHowTo, style: textTheme.bodySmall),
      ],
    );
  }
}

class _DialPainter extends CustomPainter {
  _DialPainter(this.t, this.bearing);
  final SirajTokens t;
  final double bearing;

  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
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
  }

  @override
  bool shouldRepaint(_DialPainter old) => old.bearing != bearing || old.t != t;
}
