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
