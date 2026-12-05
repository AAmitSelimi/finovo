import 'dart:math' as math;
import 'dart:ui' as ui show Gradient;
import 'dart:ui' show lerpDouble;

import 'package:material_ui/material_ui.dart';

/// Animated line figure for learning the movements of the prayer, seen from
/// the side and facing the Qibla (right). No face, theme colours only.
/// Positions are drawn in a 100 × 100 box; the floor is at y = 88.
///
/// Only the sequence of movements is shown. Details on which the schools of
/// law differ (e.g. where the hands are held while standing) are not decided
/// by the drawing; the lesson text explains them.

enum PrayerPose { standing, takbir, ruku, itidal, sujud, sitting, taslimRight, taslimLeft }

class Skeleton {
  const Skeleton({
    required this.head,
    required this.neck,
    required this.hip,
    required this.knee,
    required this.ankle,
    required this.toe,
    required this.shoulder,
    required this.elbow,
    required this.hand,
    this.headTurn = 0,
  });

  final Offset head, neck, hip, knee, ankle, toe, shoulder, elbow, hand;

  /// -1 = looking over the left shoulder, 1 = over the right (taslim).
  final double headTurn;

  static Skeleton lerp(Skeleton a, Skeleton b, double t) {
    Offset l(Offset x, Offset y) => Offset.lerp(x, y, t)!;
    return Skeleton(
      head: l(a.head, b.head),
      neck: l(a.neck, b.neck),
      hip: l(a.hip, b.hip),
      knee: l(a.knee, b.knee),
      ankle: l(a.ankle, b.ankle),
      toe: l(a.toe, b.toe),
      shoulder: l(a.shoulder, b.shoulder),
      elbow: l(a.elbow, b.elbow),
      hand: l(a.hand, b.hand),
      headTurn: lerpDouble(a.headTurn, b.headTurn, t)!,
    );
  }
}

const _sit = Skeleton(
  head: Offset(47, 41),
  neck: Offset(46, 50),
  hip: Offset(44, 79),
  knee: Offset(68, 83),
  ankle: Offset(44, 87),
  toe: Offset(38, 88),
  shoulder: Offset(46, 53),
  elbow: Offset(53, 67),
  hand: Offset(64, 78),
);

Skeleton skeletonOf(PrayerPose p) => switch (p) {
      PrayerPose.standing => const Skeleton(
          head: Offset(46, 13),
          neck: Offset(46, 22),
          hip: Offset(46, 56),
          knee: Offset(47, 72),
          ankle: Offset(47, 87),
          toe: Offset(54, 88),
          shoulder: Offset(46, 25),
          elbow: Offset(50, 41),
          hand: Offset(56, 37),
        ),
      PrayerPose.takbir => const Skeleton(
          head: Offset(46, 13),
          neck: Offset(46, 22),
          hip: Offset(46, 56),
          knee: Offset(47, 72),
          ankle: Offset(47, 87),
          toe: Offset(54, 88),
          shoulder: Offset(46, 25),
          elbow: Offset(56, 33),
          hand: Offset(57, 17),
        ),
      PrayerPose.ruku => const Skeleton(
          head: Offset(76, 47),
          neck: Offset(68, 47),
          hip: Offset(38, 49),
          knee: Offset(41, 70),
          ankle: Offset(40, 87),
          toe: Offset(47, 88),
          shoulder: Offset(65, 47),
          elbow: Offset(55, 58),
          hand: Offset(44, 67),
        ),
      PrayerPose.itidal => const Skeleton(
          head: Offset(46, 13),
          neck: Offset(46, 22),
          hip: Offset(46, 56),
          knee: Offset(47, 72),
          ankle: Offset(47, 87),
          toe: Offset(54, 88),
          shoulder: Offset(46, 25),
          elbow: Offset(47, 41),
          hand: Offset(48, 55),
        ),
      PrayerPose.sujud => const Skeleton(
          head: Offset(79, 81),
          neck: Offset(71, 78),
          hip: Offset(42, 62),
          knee: Offset(51, 85),
          ankle: Offset(32, 86),
          toe: Offset(29, 88),
          shoulder: Offset(67, 76),
          elbow: Offset(63, 84),
          hand: Offset(73, 88),
        ),
      PrayerPose.sitting => _sit,
      PrayerPose.taslimRight => Skeleton(
          head: _sit.head, neck: _sit.neck, hip: _sit.hip, knee: _sit.knee, ankle: _sit.ankle,
          toe: _sit.toe, shoulder: _sit.shoulder, elbow: _sit.elbow, hand: _sit.hand, headTurn: 1),
      PrayerPose.taslimLeft => Skeleton(
          head: _sit.head, neck: _sit.neck, hip: _sit.hip, knee: _sit.knee, ankle: _sit.ankle,
          toe: _sit.toe, shoulder: _sit.shoulder, elbow: _sit.elbow, hand: _sit.hand, headTurn: -1),
    };

/// Kneeling on the way down to (or up from) sujud: knees reach the floor
/// before the hands and the face.
const _kneeling = Skeleton(
  head: Offset(64, 40),
  neck: Offset(59, 48),
  hip: Offset(45, 68),
  knee: Offset(56, 86),
  ankle: Offset(36, 87),
  toe: Offset(32, 88),
  shoulder: Offset(57, 51),
  elbow: Offset(62, 65),
  hand: Offset(66, 79),
);

/// Key positions passed through when moving from [a] to [b] (without a).
List<Skeleton> movementPath(PrayerPose a, PrayerPose b) {
  final upright = {PrayerPose.standing, PrayerPose.itidal, PrayerPose.takbir};
  if (upright.contains(a) && b == PrayerPose.sujud) return [_kneeling, skeletonOf(b)];
  if (a == PrayerPose.sujud && upright.contains(b)) return [_kneeling, skeletonOf(b)];
  return [skeletonOf(b)];
}

/// The movements of one rakʿah, starting from standing.
const rakahPoses = [PrayerPose.ruku, PrayerPose.itidal, PrayerPose.sujud, PrayerPose.sitting, PrayerPose.sujud];

/// Full sequence of a prayer with [rakat] rakʿahs (2, 3 or 4): sitting for
/// the tashahhud after the second and the last rakʿah, then taslim.
List<PrayerPose> prayerSequence(int rakat) {
  final out = <PrayerPose>[PrayerPose.standing, PrayerPose.takbir, PrayerPose.standing];
  for (var r = 1; r <= rakat; r++) {
    out.addAll(rakahPoses);
    if (r == 2 || r == rakat) out.add(PrayerPose.sitting);
    if (r < rakat) out.add(PrayerPose.standing);
  }
  out.addAll([PrayerPose.taslimRight, PrayerPose.taslimLeft]);
  return out;
}

class PrayerFigurePainter extends CustomPainter {
  PrayerFigurePainter(this.pose, {required this.color, required this.accent});
  final Skeleton pose;
  final Color color, accent;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 100;
    Offset o(Offset p) => Offset(p.dx * s, p.dy * s);
    final line = Paint()
      ..color = color
      ..strokeWidth = 5 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(8 * s, 89 * s, 84 * s, 5 * s), Radius.circular(3 * s)),
        Paint()..color = accent.withValues(alpha: 0.35));
    void chain(List<Offset> pts) {
      final p = Path()..moveTo(o(pts.first).dx, o(pts.first).dy);
      for (final q in pts.skip(1)) {
        p.lineTo(o(q).dx, o(q).dy);
      }
      canvas.drawPath(p, line);
    }

    chain([pose.neck, pose.hip]);
    chain([pose.hip, pose.knee, pose.ankle, pose.toe]);
    chain([pose.shoulder, pose.elbow, pose.hand]);
    canvas.drawCircle(o(pose.head), 8 * s, Paint()..color = color);
    // Taslim: a small arc shows the head turning to the right or left.
    if (pose.headTurn.abs() > 0.05) {
      final r = Rect.fromCircle(center: o(pose.head), radius: 13 * s);
      final arc = Paint()
        ..color = accent.withValues(alpha: pose.headTurn.abs())
        ..strokeWidth = 3 * s
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round;
      canvas.drawArc(r, pose.headTurn > 0 ? -0.9 : 2.2, 1.6, false, arc);
    }
    final tri = Path()
      ..moveTo(96 * s, 8 * s)
      ..lineTo(88 * s, 4 * s)
      ..lineTo(88 * s, 12 * s)
      ..close();
    canvas.drawPath(tri, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(PrayerFigurePainter old) => old.pose != pose || old.color != color || old.accent != accent;
}

/// Illustrated person for the same movements: a man in a long prayer
/// garment (qamis) and cap, seen from the side, with shading, a profile face
/// with short beard, hands and feet. Drawn in vector shapes, not a photo.
class PrayerPersonPainter extends CustomPainter {
  PrayerPersonPainter(
    this.pose, {
    this.garment = const Color(0xFF2F5D50),
    this.skin = const Color(0xFFC89470),
    this.cap = const Color(0xFFF3EFE6),
    this.hair = const Color(0xFF3A2A20),
    this.accent = const Color(0xFFC08A2B),
  });
  final Skeleton pose;
  final Color garment, skin, cap, hair, accent;

  static Color _shade(Color c, double t) =>
      t >= 0 ? Color.lerp(c, const Color(0xFFFFFFFF), t)! : Color.lerp(c, const Color(0xFF000000), -t)!;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 100;
    Offset o(Offset p) => Offset(p.dx * s, p.dy * s);
    Offset mix(Offset a, Offset b, double t) => Offset.lerp(a, b, t)!;
    Offset unit(Offset d) => d.distance < 1e-6 ? const Offset(0, -1) : d / d.distance;

    /// Tapered, shaded limb from [a] (radius [ra]) to [b] (radius [rb]).
    void limb(Offset a, Offset b, double ra, double rb, Color c, {double light = 0.22, double dark = 0.28}) {
      final u = unit(b - a);
      final n = Offset(-u.dy, u.dx);
      final path = Path.combine(
        PathOperation.union,
        Path.combine(
          PathOperation.union,
          Path()..addPolygon([o(a + n * ra), o(b + n * rb), o(b - n * rb), o(a - n * ra)], true),
          Path()..addOval(Rect.fromCircle(center: o(a), radius: ra * s)),
        ),
        Path()..addOval(Rect.fromCircle(center: o(b), radius: rb * s)),
      );
      final lightN = (n.dx + n.dy) < 0 ? n : -n; // light from the top left
      final r = math.max(ra, rb);
      final m = (a + b) / 2;
      canvas.drawPath(
        path,
        Paint()
          ..shader = ui.Gradient.linear(o(m + lightN * r), o(m - lightN * r),
              [_shade(c, light), c, _shade(c, -dark)], [0, 0.45, 1]),
      );
    }

    void fold(Offset a, Offset b, Color c) => canvas.drawLine(
        o(a),
        o(b),
        Paint()
          ..color = _shade(c, -0.35).withValues(alpha: 0.55)
          ..strokeWidth = 0.5 * s
          ..strokeCap = StrokeCap.round);

    final p = pose;
    final floorY = 88.0;

    // prayer mat with border
    final mat = RRect.fromRectAndRadius(Rect.fromLTWH(5 * s, 88.5 * s, 90 * s, 4.5 * s), Radius.circular(1.5 * s));
    canvas.drawRRect(mat, Paint()..color = const Color(0xFF8E3B2E));
    canvas.drawRRect(mat.deflate(1 * s), Paint()
      ..color = accent.withValues(alpha: 0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5 * s);

    // soft contact shadow
    final xs = [p.toe.dx, p.ankle.dx, p.knee.dx, p.hip.dx, p.hand.dx, p.head.dx];
    final minX = xs.reduce(math.min), maxX = xs.reduce(math.max);
    canvas.drawOval(
      Rect.fromLTRB((minX - 4) * s, (floorY - 1.2) * s, (maxX + 4) * s, (floorY + 1.6) * s),
      Paint()
        ..color = const Color(0x33000000)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 1.2 * s),
    );

    final hem = mix(p.knee, p.ankle, 0.6);
    final wrist = mix(p.elbow, p.hand, 0.78);
    const back = Offset(-2.2, 0);
    final farG = _shade(garment, -0.25), farS = _shade(skin, -0.2);

    void foot(Offset ankle, Offset toe, Color c) {
      final u = unit(toe - ankle);
      limb(ankle - u * 0.8, toe, 2.4, 1.6, c);
    }

    void hand(Offset w, Offset h, Color c) {
      final u = unit(h - w);
      limb(w, h + u * 1.2, 1.7, 1.9, c, light: 0.15);
    }

    // far leg and arm
    limb(p.knee + back, p.ankle + back, 2.3, 1.9, farS);
    foot(p.ankle + back, p.toe + back, farS);
    limb(p.hip + back, p.knee + back, 6.2, 5.6, farG);
    limb(p.knee + back, hem + back, 5.6, 6.0, farG);
    limb(p.shoulder + back, p.elbow + back, 3.4, 3.0, farG);
    limb(p.elbow + back, wrist + back, 3.0, 2.7, farG);
    hand(wrist + back, p.hand + back, farS);

    // near shin and foot under the hem
    limb(p.knee, p.ankle, 2.4, 2.0, skin);
    foot(p.ankle, p.toe, skin);

    // garment: thigh, skirt and torso
    limb(p.hip, p.knee, 6.8, 6.0, garment);
    limb(p.knee, hem, 6.0, 6.6, garment);
    final skirt = Path()..addPolygon([o(p.hip), o(p.knee), o(hem)], true);
    canvas.drawPath(skirt, Paint()..color = garment);
    final down = unit(p.hip - p.neck);
    final top = p.neck + down * 3.2;
    limb(top, p.hip, 7.2, 7.4, garment);
    final tn = Offset(-down.dy, down.dx);
    fold(mix(top, p.hip, 0.35) + tn * 2.5, mix(top, p.hip, 0.95) + tn * 3.2, garment);
    fold(mix(top, p.hip, 0.5) - tn * 1.5, mix(top, p.hip, 1.0) - tn * 2.0, garment);
    fold(mix(p.knee, hem, 0.2), mix(p.knee, hem, 0.95), garment);

    // neck and head
    limb(p.neck, mix(p.neck, p.head, 0.6), 2.4, 2.4, skin);
    final up = unit(p.head - p.neck);
    final fwd = Offset(-up.dy, up.dx); // the face looks this way
    final h = p.head;
    Offset at(double f, double u) => h + fwd * f + up * u;

    // skull with shading
    canvas.drawCircle(
      o(h),
      6.0 * s,
      Paint()
        ..shader = ui.Gradient.radial(o(at(1.5, 1.5)), 7.5 * s, [_shade(skin, 0.15), skin, _shade(skin, -0.25)], [0, 0.6, 1]),
    );
    // face profile: brow, nose, lips, chin
    final face = Path()
      ..moveTo(o(at(0, 2)).dx, o(at(0, 2)).dy);
    for (final q in [
      at(5.6, 2.2), at(6.0, 0.9), at(7.3, -0.9), at(6.2, -1.5), at(6.5, -2.4),
      at(6.1, -3.0), at(6.0, -4.4), at(4.8, -5.6), at(1.5, -5.8), at(-1.5, -4.0),
    ]) {
      face.lineTo(o(q).dx, o(q).dy);
    }
    face.close();
    canvas.drawPath(face, Paint()..color = skin);
    // short beard along the jaw and moustache
    final beard = Path()..moveTo(o(at(1.0, -0.8)).dx, o(at(1.0, -0.8)).dy);
    for (final q in [
      at(2.2, -2.6), at(4.6, -3.4), at(6.0, -3.3), at(6.2, -4.7), at(5.0, -6.4),
      at(2.6, -6.8), at(0.2, -5.6), at(-0.9, -3.4), at(-0.3, -1.6),
    ]) {
      beard.lineTo(o(q).dx, o(q).dy);
    }
    beard.close();
    canvas.drawPath(beard, Paint()..color = hair);
    canvas.drawLine(o(at(5.0, -1.9)), o(at(6.4, -2.1)), Paint()
      ..color = hair
      ..strokeWidth = 0.9 * s
      ..strokeCap = StrokeCap.round);
    // hair at the back of the head below the cap
    canvas.drawArc(Rect.fromCircle(center: o(h), radius: 6.0 * s), (-up).direction - 0.2, -1.6, true,
        Paint()..color = hair);
    // ear
    canvas.drawOval(
      Rect.fromCenter(center: o(at(-0.6, -0.4)), width: 2.4 * s, height: 2.4 * s),
      Paint()..color = _shade(skin, -0.12),
    );
    // lowered eye
    canvas.drawLine(o(at(4.0, 0.7)), o(at(5.0, 0.4)), Paint()
      ..color = _shade(hair, -0.2)
      ..strokeWidth = 0.6 * s
      ..strokeCap = StrokeCap.round);
    // cap (kufi) on the crown with a band
    final capCentre = at(0, 0.6);
    canvas.drawArc(Rect.fromCircle(center: o(capCentre), radius: 6.2 * s), up.direction - 1.5, 3.0, false,
        Paint()..shader = ui.Gradient.linear(o(at(-4, 6)), o(at(4, 2)), [_shade(cap, -0.12), cap]));
    canvas.drawLine(
        o(capCentre + fwd * 6.0 * math.cos(1.5) + up * 6.0 * math.sin(0.07)),
        o(capCentre - fwd * 6.0 * math.cos(0.07)),
        Paint()
          ..color = _shade(cap, -0.2)
          ..strokeWidth = 0.5 * s);

    // near arm: sleeve with cuff and hand, in front of the body
    limb(p.shoulder, p.elbow, 3.6, 3.2, garment);
    limb(p.elbow, wrist, 3.2, 2.9, garment);
    final au = unit(wrist - p.elbow);
    canvas.drawLine(o(wrist - Offset(-au.dy, au.dx) * 2.9), o(wrist + Offset(-au.dy, au.dx) * 2.9), Paint()
      ..color = _shade(garment, -0.35)
      ..strokeWidth = 0.5 * s);
    hand(wrist, p.hand, skin);

    if (p.headTurn.abs() > 0.05) {
      canvas.drawArc(
        Rect.fromCircle(center: o(h), radius: 12 * s),
        p.headTurn > 0 ? -0.9 : 2.2,
        1.6,
        false,
        Paint()
          ..color = accent.withValues(alpha: p.headTurn.abs().clamp(0.0, 1.0))
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5 * s
          ..strokeCap = StrokeCap.round,
      );
    }
    final tri = Path()
      ..moveTo(96 * s, 8 * s)
      ..lineTo(88 * s, 4 * s)
      ..lineTo(88 * s, 12 * s)
      ..close();
    canvas.drawPath(tri, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(PrayerPersonPainter old) =>
      old.pose != pose || old.garment != garment || old.skin != skin || old.cap != cap || old.hair != hair;
}
