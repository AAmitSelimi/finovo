import 'package:material_ui/material_ui.dart';

/// Prayer postures for the step-by-step illustrations.
enum Posture { standing, takbir, ruku, sujud, sitting }

/// Simple, respectful line illustration of a person in a prayer posture
/// (no face), drawn in theme colours. Facing right (towards the Qibla mark).
class PostureIllustration extends StatelessWidget {
  const PostureIllustration(this.posture, {super.key, required this.color, required this.accent, this.size = 88, this.semanticLabel});
  final Posture posture;
  final Color color;
  final Color accent;
  final double size;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) => Semantics(
        label: semanticLabel,
        image: true,
        child: SizedBox.square(
          dimension: size,
          // Illustrations are direction-neutral; do not mirror in RTL.
          child: CustomPaint(painter: _PosturePainter(posture, color, accent)),
        ),
      );
}

class _PosturePainter extends CustomPainter {
  _PosturePainter(this.p, this.color, this.accent);
  final Posture p;
  final Color color;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final s = size.width / 100;
    final line = Paint()
      ..color = color
      ..strokeWidth = 5 * s
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    final fill = Paint()..color = color;
    final mat = Paint()..color = accent.withValues(alpha: 0.35);
    // prayer mat
    canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromLTWH(8 * s, 90 * s, 84 * s, 5 * s), Radius.circular(3 * s)), mat);
    Offset o(double x, double y) => Offset(x * s, y * s);
    void path(List<Offset> pts) {
      final pa = Path()..moveTo(pts.first.dx, pts.first.dy);
      for (final q in pts.skip(1)) {
        pa.lineTo(q.dx, q.dy);
      }
      canvas.drawPath(pa, line);
    }

    switch (p) {
      case Posture.standing:
        canvas.drawCircle(o(45, 14), 8 * s, fill);
        path([o(45, 24), o(45, 58)]); // torso
        path([o(45, 58), o(43, 88)]); // leg
        path([o(45, 58), o(49, 88)]);
        path([o(45, 30), o(50, 44), o(46, 46)]); // arms folded
      case Posture.takbir:
        canvas.drawCircle(o(45, 14), 8 * s, fill);
        path([o(45, 24), o(45, 58)]);
        path([o(45, 58), o(43, 88)]);
        path([o(45, 58), o(49, 88)]);
        path([o(45, 30), o(54, 34), o(53, 16)]); // hand raised to ear level
      case Posture.ruku:
        canvas.drawCircle(o(80, 40), 8 * s, fill);
        path([o(70, 42), o(34, 42)]); // back horizontal
        path([o(34, 42), o(36, 88)]);
        path([o(34, 42), o(40, 88)]);
        path([o(62, 44), o(52, 64)]); // arm to knee
      case Posture.sujud:
        canvas.drawCircle(o(82, 80), 8 * s, fill);
        path([o(74, 76), o(42, 54)]); // back
        path([o(42, 54), o(40, 86), o(22, 88)]); // folded legs
        path([o(66, 70), o(74, 88)]); // arms to floor
      case Posture.sitting:
        canvas.drawCircle(o(50, 30), 8 * s, fill);
        path([o(50, 40), o(46, 70)]); // torso
        path([o(46, 70), o(70, 84), o(36, 88)]); // folded legs
        path([o(49, 48), o(62, 66), o(68, 76)]); // hand on thigh
    }
    // Qibla direction mark
    final tri = Path()
      ..moveTo(96 * s, 8 * s)
      ..lineTo(88 * s, 4 * s)
      ..lineTo(88 * s, 12 * s)
      ..close();
    canvas.drawPath(tri, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(_PosturePainter old) => old.p != p || old.color != color || old.accent != accent;
}
