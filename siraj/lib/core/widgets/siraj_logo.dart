import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/siraj_theme.dart';
import '../design/siraj_tokens.dart';

/// SIRAJ emblem: a pointed mihrab arch framing a dome crowned by a crescent —
/// "Siraj" (سراج) means lamp, a light that guides.
class SirajEmblem extends StatelessWidget {
  const SirajEmblem({super.key, this.size = 64, this.frameColor, this.domeColor});

  final double size;
  final Color? frameColor;
  final Color? domeColor;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return Semantics(
      label: 'SIRAJ',
      image: true,
      child: CustomPaint(
        size: Size(size * 0.82, size),
        painter: _EmblemPainter(
          frame: frameColor ?? t.gold,
          dome: domeColor ?? t.primary,
        ),
      ),
    );
  }
}

class _EmblemPainter extends CustomPainter {
  _EmblemPainter({required this.frame, required this.dome});
  final Color frame;
  final Color dome;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final stroke = Paint()
      ..color = frame
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.5, w * 0.045)
      ..strokeJoin = StrokeJoin.round;

    // Pointed (ogee-like) arch.
    final arch = Path()
      ..moveTo(w * 0.06, h * 0.98)
      ..lineTo(w * 0.06, h * 0.42)
      ..cubicTo(w * 0.06, h * 0.22, w * 0.36, h * 0.16, w * 0.5, h * 0.02)
      ..cubicTo(w * 0.64, h * 0.16, w * 0.94, h * 0.22, w * 0.94, h * 0.42)
      ..lineTo(w * 0.94, h * 0.98);
    canvas.drawPath(arch, stroke);

    final fill = Paint()..color = dome;
    // Base / building.
    final base = RRect.fromRectAndCorners(
      Rect.fromLTWH(w * 0.2, h * 0.70, w * 0.6, h * 0.22),
      topLeft: Radius.circular(w * 0.02),
      topRight: Radius.circular(w * 0.02),
    );
    canvas.drawRRect(base, fill);
    // Dome.
    final domePath = Path()
      ..moveTo(w * 0.26, h * 0.71)
      ..cubicTo(w * 0.24, h * 0.52, w * 0.42, h * 0.47, w * 0.5, h * 0.40)
      ..cubicTo(w * 0.58, h * 0.47, w * 0.76, h * 0.52, w * 0.74, h * 0.71)
      ..close();
    canvas.drawPath(domePath, fill);
    // Finial.
    canvas.drawRect(Rect.fromLTWH(w * 0.49, h * 0.33, w * 0.02, h * 0.08), fill);
    // Crescent.
    final c = Offset(w * 0.5, h * 0.29);
    final r = w * 0.07;
    final crescent = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: c, radius: r)),
      Path()..addOval(Rect.fromCircle(center: c.translate(r * 0.45, -r * 0.25), radius: r * 0.85)),
    );
    canvas.drawPath(crescent, Paint()..color = frame);
    // Door arches.
    final door = Paint()..color = frame.withValues(alpha: 0.85);
    for (final x in [0.33, 0.5, 0.67]) {
      final dw = w * 0.07;
      final rect = Rect.fromLTWH(w * x - dw / 2, h * 0.78, dw, h * 0.14);
      canvas.drawRRect(
          RRect.fromRectAndCorners(rect,
              topLeft: Radius.circular(dw / 2), topRight: Radius.circular(dw / 2)),
          door);
    }
  }

  @override
  bool shouldRepaint(_EmblemPainter old) => old.frame != frame || old.dome != dome;
}

/// Full logo: emblem + "SIRAJ" wordmark (+ "Pro" with an active
/// subscription) + optional slogan.
class SirajLogo extends StatelessWidget {
  const SirajLogo({super.key, this.height = 64, this.slogan, this.vertical = false, this.pro = false});

  final double height;
  final String? slogan;

  /// Shows "SIRAJ Pro". Only pass true when Pro is really active.
  final bool pro;

  /// Emblem above the word mark, centred (HERITAGE design reference).
  final bool vertical;

  Widget _wordmark(SirajTokens t, double size) {
    final base = TextStyle(
      fontFamily: SirajFonts.display,
      fontSize: size,
      height: 1.0,
      letterSpacing: height * 0.03,
      fontWeight: FontWeight.w700,
      fontVariations: const [FontVariation('wght', 700)],
      color: t.textPrimary,
    );
    return Text.rich(
      TextSpan(children: [
        const TextSpan(text: 'SIRAJ'),
        if (pro)
          TextSpan(
            text: ' Pro',
            style: base.copyWith(color: t.gold, fontStyle: FontStyle.italic, letterSpacing: 0),
          ),
      ]),
      key: const ValueKey('sirajWordmark'),
      textDirection: TextDirection.ltr,
      style: base,
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    if (vertical) {
      return Column(mainAxisSize: MainAxisSize.min, children: [
        SirajEmblem(size: height),
        _wordmark(t, height * 0.72),
        if (slogan != null)
          Text(slogan!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: t.textPrimary, fontSize: math.max(12, height * 0.24))),
      ]);
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SirajEmblem(size: height),
        SizedBox(width: height * 0.18),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              FittedBox(fit: BoxFit.scaleDown, alignment: AlignmentDirectional.centerStart, child: _wordmark(t, height * 0.62)),
              if (slogan != null)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text(
                    slogan!,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: t.textSecondary,
                          fontSize: math.max(11, height * 0.19),
                        ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
