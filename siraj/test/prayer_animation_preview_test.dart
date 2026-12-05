import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:siraj/features/learn/prayer_animation.dart';

/// Renders preview frames of a 2-rakʿah prayer when PREVIEW_DIR is set.
void main() {
  final dir = Platform.environment['PREVIEW_DIR'];
  test('sequence: tashahhud after the 2nd and last rakʿah, then taslim', () {
    final two = prayerSequence(2);
    expect(two.where((p) => p == PrayerPose.ruku).length, 2);
    expect(two.where((p) => p == PrayerPose.sujud).length, 4);
    expect(two.sublist(two.length - 3), [PrayerPose.sitting, PrayerPose.taslimRight, PrayerPose.taslimLeft]);
    final four = prayerSequence(4);
    expect(four.where((p) => p == PrayerPose.ruku).length, 4);
    expect(four.where((p) => p == PrayerPose.sujud).length, 8);
    expect(prayerSequence(3).where((p) => p == PrayerPose.ruku).length, 3);
  });

  testWidgets('preview frames', (tester) async {
    if (dir == null) return;
    final seq = prayerSequence(2);
    var n = 0;
    Future<void> frame(Skeleton pose, int label) async {
      final recorder = ui.PictureRecorder();
      final canvas = Canvas(recorder);
      canvas.drawRect(const Rect.fromLTWH(0, 0, 400, 400), Paint()..color = const Color(0xFFF7F3EA));
      final CustomPainter painter = Platform.environment['PREVIEW_STYLE'] == 'figure'
          ? PrayerFigurePainter(pose, color: const Color(0xFF1F4D3A), accent: const Color(0xFFC08A2B))
          : PrayerSilhouettePainter(pose,
              garment: const Color(0xFF2E5A4C),
              skin: const Color(0xFFC6956B),
              cap: const Color(0xFFF4F1EA),
              accent: const Color(0xFFC08A2B));
      painter.paint(canvas, const Size(400, 400));
      final img = await tester.runAsync(() => recorder.endRecording().toImage(400, 400));
      final bytes = await tester.runAsync(() => img!.toByteData(format: ui.ImageByteFormat.png));
      File('$dir/f${n.toString().padLeft(4, '0')}_$label.png').writeAsBytesSync(bytes!.buffer.asUint8List());
      n++;
    }

    for (var i = 0; i < seq.length; i++) {
      var cur = skeletonOf(seq[i]);
      for (var k = 0; k < 10; k++) {
        await frame(cur, i);
      }
      if (i == seq.length - 1) break;
      for (final target in movementPath(seq[i], seq[i + 1])) {
        for (var k = 1; k <= 7; k++) {
          await frame(Skeleton.lerp(cur, target, Curves.easeInOut.transform(k / 7)), i + 1);
        }
        cur = target;
      }
    }
  });
}
