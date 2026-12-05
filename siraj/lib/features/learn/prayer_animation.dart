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

/// Illustrated person for the same movements, in a flat, friendly style:
/// light shirt (thobe top), grey trousers, white cap, bare feet and no face.
/// Seen from the side. Original vector drawing, not a photo.
class PrayerPersonPainter extends CustomPainter {
  PrayerPersonPainter(
    this.pose, {
    this.shirt = const Color(0xFFE6E4E1),
    this.trousers = const Color(0xFFA7A7AA),
    this.skin = const Color(0xFFF1C69A),
    this.cap = const Color(0xFFFAFAF8),
    this.hair = const Color(0xFF6E4127),
    this.accent = const Color(0xFFC08A2B),
  });
  final Skeleton pose;
  final Color shirt, trousers, skin, cap, hair, accent;

  static Color _shade(Color c, double t) =>
      t >= 0 ? Color.lerp(c, const Color(0xFFFFFFFF), t)! : Color.lerp(c, const Color(0xFF000000), -t)!;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 100;
    Offset o(Offset p) => Offset(p.dx * s, p.dy * s);
    Offset mix(Offset a, Offset b, double t) => Offset.lerp(a, b, t)!;
    Offset unit(Offset d) => d.distance < 1e-6 ? const Offset(0, -1) : d / d.distance;

    /// Tapered limb from [a] (radius [ra]) to [b] (radius [rb]) with a soft,
    /// flat two-tone shading (light from the top left).
    void limb(Offset a, Offset b, double ra, double rb, Color c) {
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
      final lightN = (n.dx + n.dy) < 0 ? n : -n;
      final r = math.max(ra, rb);
      final m = (a + b) / 2;
      canvas.drawPath(
        path,
        Paint()
          ..shader = ui.Gradient.linear(o(m + lightN * r), o(m - lightN * r),
              [c, c, _shade(c, -0.12), _shade(c, -0.12)], [0, 0.55, 0.62, 1]),
      );
    }

    void crease(Offset a, Offset b, Color c) => canvas.drawLine(
        o(a),
        o(b),
        Paint()
          ..color = _shade(c, -0.18)
          ..strokeWidth = 0.55 * s
          ..strokeCap = StrokeCap.round);

    final p = pose;
    const floorY = 88.0;

    // prayer mat
    final mat = RRect.fromRectAndRadius(Rect.fromLTWH(5 * s, 88.5 * s, 90 * s, 4.5 * s), Radius.circular(1.5 * s));
    canvas.drawRRect(mat, Paint()..color = const Color(0xFF8E4E3A));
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
        ..color = const Color(0x26000000)
        ..maskFilter = MaskFilter.blur(BlurStyle.normal, 1.2 * s),
    );

    final wrist = mix(p.elbow, p.hand, 0.8);
    final tail = mix(p.hip, p.knee, 0.42); // the shirt reaches mid-thigh
    const back = Offset(-2.2, 0);
    final farShirt = _shade(shirt, -0.1), farTrousers = _shade(trousers, -0.12), farSkin = _shade(skin, -0.1);

    void foot(Offset ankle, Offset toe, Color c) {
      final u = unit(toe - ankle);
      limb(ankle - u * 0.9, toe, 2.3, 1.5, c);
    }

    void hand(Offset w, Offset h, Color c) {
      final u = unit(h - w);
      limb(w, h + u * 1.3, 1.7, 2.0, c);
    }

    // far leg and arm
    foot(p.ankle + back, p.toe + back, farSkin);
    limb(p.hip + back, p.knee + back, 5.2, 4.4, farTrousers);
    limb(p.knee + back, p.ankle + back, 4.4, 3.4, farTrousers);
    limb(p.shoulder + back, p.elbow + back, 3.3, 2.9, farShirt);
    limb(p.elbow + back, wrist + back, 2.9, 2.6, farShirt);
    hand(wrist + back, p.hand + back, farSkin);

    // near leg: trousers down to the ankle, bare foot
    foot(p.ankle, p.toe, skin);
    limb(p.hip, p.knee, 5.6, 4.6, trousers);
    limb(p.knee, p.ankle, 4.6, 3.5, trousers);
    crease(mix(p.knee, p.ankle, 0.25), mix(p.knee, p.ankle, 0.8), trousers);

    // shirt: torso and tail over the thigh
    final down = unit(p.hip - p.neck);
    final top = p.neck + down * 3.2;
    limb(p.hip, tail, 7.0, 6.2, shirt);
    limb(top, p.hip, 7.0, 7.2, shirt);
    final tn = Offset(-down.dy, down.dx);
    crease(mix(top, p.hip, 0.55) - tn * 1.5, mix(top, p.hip, 0.95) - tn * 2.6, shirt);
    // collar placket
    crease(p.neck + down * 3.0 + tn * 3.0, p.neck + down * 7.5 + tn * 3.6, shirt);

    // neck and head: faceless, hair at the back, cap on the crown
    limb(p.neck, mix(p.neck, p.head, 0.6), 2.4, 2.4, skin);
    final up = unit(p.head - p.neck);
    final fwd = Offset(-up.dy, up.dx);
    final h = p.head;
    Offset at(double f, double u) => h + fwd * f + up * u;
    canvas.drawCircle(o(h), 6.2 * s, Paint()..color = skin);
    // ear and hair at the back of the head
    canvas.drawArc(Rect.fromCircle(center: o(h), radius: 6.25 * s), (-up).direction + 0.2, 1.9, true,
        Paint()..color = hair);
    canvas.drawOval(Rect.fromCenter(center: o(at(-0.4, -0.6)), width: 2.3 * s, height: 2.6 * s),
        Paint()..color = _shade(skin, -0.08));
    // cap
    final capCentre = at(0, 0.7);
    canvas.drawArc(Rect.fromCircle(center: o(capCentre), radius: 6.4 * s), up.direction - 1.55, 3.1, false,
        Paint()..color = cap);
    canvas.drawArc(Rect.fromCircle(center: o(capCentre), radius: 6.4 * s), up.direction - 1.55, 1.1, false,
        Paint()..color = _shade(cap, -0.06));

    // near arm: sleeve and hand, in front of the body
    limb(p.shoulder, p.elbow, 3.5, 3.1, shirt);
    limb(p.elbow, wrist, 3.1, 2.8, shirt);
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
      old.pose != pose || old.shirt != shirt || old.trousers != trousers || old.skin != skin || old.cap != cap || old.hair != hair;
}
