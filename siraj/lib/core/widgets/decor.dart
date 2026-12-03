import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import '../design/siraj_tokens.dart';

/// Islamic geometric pattern (eight-pointed stars, "khatam") drawn with
/// thin lines. Used as low-contrast decoration only.
class GeometricPattern extends StatelessWidget {
  const GeometricPattern({super.key, this.cell = 46, this.opacity = 0.35, this.color});

  final double cell;
  final double opacity;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: IgnorePointer(
        child: CustomPaint(
          painter: _StarPatternPainter(
              (color ?? context.siraj.pattern).withValues(alpha: opacity), cell),
          size: Size.infinite,
        ),
      ),
    );
  }
}

class _StarPatternPainter extends CustomPainter {
  _StarPatternPainter(this.color, this.cell);
  final Color color;
  final double cell;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    final r = cell * 0.42;
    for (double y = 0; y < size.height + cell; y += cell) {
      for (double x = 0; x < size.width + cell; x += cell) {
        final c = Offset(x, y);
        canvas.drawPath(_star(c, r), p);
        canvas.drawCircle(c, r * 0.32, p);
      }
    }
  }

  Path _star(Offset c, double r) {
    final path = Path();
    for (var i = 0; i < 16; i++) {
      final a = i * math.pi / 8 - math.pi / 2;
      final rr = i.isEven ? r : r * 0.68;
      final pt = c + Offset(math.cos(a) * rr, math.sin(a) * rr);
      i == 0 ? path.moveTo(pt.dx, pt.dy) : path.lineTo(pt.dx, pt.dy);
    }
    return path..close();
  }

  @override
  bool shouldRepaint(_StarPatternPainter old) => old.color != color || old.cell != cell;
}

/// Stylised mosque skyline with crescent (and stars in the Night theme).
class MosqueSkyline extends StatelessWidget {
  const MosqueSkyline({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return ExcludeSemantics(
      child: IgnorePointer(
        child: CustomPaint(painter: _SkylinePainter(t), size: Size.infinite),
      ),
    );
  }
}

class _SkylinePainter extends CustomPainter {
  _SkylinePainter(this.t);
  final SirajTokens t;

  @override
  void paint(Canvas canvas, Size s) {
    final w = s.width, h = s.height;
    final bodyColor = switch (t.id) {
      SirajThemeId.natural => const Color(0xFFEDE3D2),
      SirajThemeId.night => const Color(0xFF3A3775),
      SirajThemeId.heritage => const Color(0xFFE2CFAD),
    };
    final shade = Color.lerp(bodyColor, t.isDark ? Colors.black : t.gold, 0.18)!;
    final body = Paint()..color = bodyColor;
    final shadePaint = Paint()..color = shade;

    if (t.isDark) {
      final star = Paint()..color = Colors.white.withValues(alpha: 0.7);
      final rnd = math.Random(7);
      for (var i = 0; i < 28; i++) {
        canvas.drawCircle(Offset(rnd.nextDouble() * w, rnd.nextDouble() * h * 0.55),
            rnd.nextDouble() * 1.1 + 0.3, star);
      }
    }

    // Crescent moon.
    final moonC = Offset(w * 0.30, h * 0.18);
    final mr = h * 0.09;
    final moon = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: moonC, radius: mr)),
      Path()..addOval(Rect.fromCircle(center: moonC.translate(mr * 0.45, -mr * 0.3), radius: mr * 0.9)),
    );
    canvas.drawPath(moon, Paint()..color = t.isDark ? const Color(0xFFEDE7FF) : t.gold);

    final ground = h * 0.98;
    // Minarets.
    for (final x in [0.12, 0.88]) {
      final mx = w * x, mw = w * 0.045;
      canvas.drawRect(Rect.fromLTRB(mx - mw / 2, h * 0.30, mx + mw / 2, ground), body);
      canvas.drawRect(Rect.fromLTRB(mx - mw * 0.75, h * 0.42, mx + mw * 0.75, h * 0.45), shadePaint);
      canvas.drawRect(Rect.fromLTRB(mx - mw * 0.75, h * 0.62, mx + mw * 0.75, h * 0.65), shadePaint);
      final cap = Path()
        ..moveTo(mx - mw * 0.6, h * 0.30)
        ..quadraticBezierTo(mx, h * 0.12, mx + mw * 0.6, h * 0.30)
        ..close();
      canvas.drawPath(cap, body);
      canvas.drawRect(Rect.fromLTWH(mx - 0.8, h * 0.10, 1.6, h * 0.06), shadePaint);
    }
    // Side domes.
    for (final x in [0.3, 0.7]) {
      final dx = w * x, dr = w * 0.08;
      canvas.drawRect(Rect.fromLTRB(dx - dr, h * 0.66, dx + dr, ground), body);
      canvas.drawArc(Rect.fromCircle(center: Offset(dx, h * 0.66), radius: dr), math.pi, math.pi,
          true, body);
    }
    // Main hall + dome.
    canvas.drawRect(Rect.fromLTRB(w * 0.24, h * 0.58, w * 0.76, ground), body);
    final dr = w * 0.17;
    final dome = Path()
      ..moveTo(w * 0.5 - dr, h * 0.58)
      ..cubicTo(w * 0.5 - dr, h * 0.30, w * 0.5 - dr * 0.2, h * 0.30, w * 0.5, h * 0.22)
      ..cubicTo(w * 0.5 + dr * 0.2, h * 0.30, w * 0.5 + dr, h * 0.30, w * 0.5 + dr, h * 0.58)
      ..close();
    canvas.drawPath(dome, body);
    canvas.drawRect(Rect.fromLTRB(w * 0.5 - dr * 1.05, h * 0.56, w * 0.5 + dr * 1.05, h * 0.60), shadePaint);
    canvas.drawRect(Rect.fromLTWH(w * 0.5 - 1, h * 0.14, 2, h * 0.08), shadePaint);
    // Windows / arches with warm light at night.
    final win = Paint()..color = t.isDark ? const Color(0xFFFFD98A) : shade;
    for (var i = 0; i < 5; i++) {
      final x = w * (0.31 + i * 0.095), ww = w * 0.04;
      final r = Rect.fromLTWH(x - ww / 2, h * 0.70, ww, h * 0.16);
      canvas.drawRRect(
          RRect.fromRectAndCorners(r, topLeft: Radius.circular(ww / 2), topRight: Radius.circular(ww / 2)),
          win);
    }
  }

  @override
  bool shouldRepaint(_SkylinePainter old) => old.t != t;
}
