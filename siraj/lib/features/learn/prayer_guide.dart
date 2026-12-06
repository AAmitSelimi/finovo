import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/widgets/components.dart';
import '../content/content_models.dart';
import '../content/content_widgets.dart';
import 'lesson_screen.dart' show InlineDua;
import 'prayer_animation.dart';

/// What happens in one step of the guide.
enum GuideKind { qiyam, takbir, fatiha, surah, ruku, itidal, sujud, jalsa, tashahhud, salawat, taslimRight, taslimLeft }

/// One step: the figure's pose, the explaining step of the verified
/// `salah_steps` lesson and the rakʿah it belongs to.
class GuideStep {
  const GuideStep(this.kind, this.rakah);
  final GuideKind kind;
  final int rakah;

  PrayerPose get pose => switch (kind) {
        GuideKind.qiyam || GuideKind.fatiha || GuideKind.surah => PrayerPose.standing,
        GuideKind.takbir => PrayerPose.takbir,
        GuideKind.ruku => PrayerPose.ruku,
        GuideKind.itidal => PrayerPose.itidal,
        GuideKind.sujud => PrayerPose.sujud,
        GuideKind.jalsa || GuideKind.tashahhud || GuideKind.salawat => PrayerPose.sitting,
        GuideKind.taslimRight => PrayerPose.taslimRight,
        GuideKind.taslimLeft => PrayerPose.taslimLeft,
      };

  /// Index of the matching step in the `salah_steps` lesson.
  int get lessonStep => switch (kind) {
        GuideKind.qiyam => 0,
        GuideKind.takbir => 1,
        GuideKind.fatiha => 2,
        GuideKind.surah => 3,
        GuideKind.ruku => 4,
        GuideKind.itidal => 5,
        GuideKind.sujud => 6,
        GuideKind.jalsa => 7,
        GuideKind.tashahhud => 8,
        GuideKind.salawat => 9,
        GuideKind.taslimRight || GuideKind.taslimLeft => 10,
      };

  @override
  bool operator ==(Object other) => other is GuideStep && other.kind == kind && other.rakah == rakah;
  @override
  int get hashCode => Object.hash(kind, rakah);
  @override
  String toString() => '$kind@$rakah';
}

/// The five daily obligatory prayers and their rakʿahs (as in the
/// `salah_basics` lesson, Sahih al-Bukhari 3935).
enum DailyPrayer {
  fajr(2),
  dhuhr(4),
  asr(4),
  maghrib(3),
  isha(4);

  const DailyPrayer(this.rakat);
  final int rakat;

  String label(AppLocalizations l) => switch (this) {
        DailyPrayer.fajr => l.prayerFajr,
        DailyPrayer.dhuhr => l.prayerDhuhr,
        DailyPrayer.asr => l.prayerAsr,
        DailyPrayer.maghrib => l.prayerMaghrib,
        DailyPrayer.isha => l.prayerIsha,
      };
}

/// All steps of an obligatory prayer with [rakat] rakʿahs, following the
/// `salah_steps` lesson: further verses only in the first two rakʿahs,
/// tashahhud after the second and the last rakʿah, salawat in the last
/// sitting, then the salam to the right and left.
List<GuideStep> guideSteps(int rakat) {
  final out = <GuideStep>[const GuideStep(GuideKind.qiyam, 1), const GuideStep(GuideKind.takbir, 1)];
  for (var r = 1; r <= rakat; r++) {
    out.add(GuideStep(GuideKind.fatiha, r));
    if (r <= 2) out.add(GuideStep(GuideKind.surah, r));
    for (final k in [GuideKind.ruku, GuideKind.itidal, GuideKind.sujud, GuideKind.jalsa, GuideKind.sujud]) {
      out.add(GuideStep(k, r));
    }
    if (r == 2 && rakat > 2) out.add(GuideStep(GuideKind.tashahhud, r));
    if (r == rakat) {
      out.addAll([
        GuideStep(GuideKind.tashahhud, r),
        GuideStep(GuideKind.salawat, r),
        GuideStep(GuideKind.taslimRight, r),
        GuideStep(GuideKind.taslimLeft, r),
      ]);
    }
  }
  return out;
}

/// How long autoplay stays on a step.
Duration dwellFor(GuideKind k) => switch (k) {
      GuideKind.fatiha => const Duration(seconds: 20),
      GuideKind.surah => const Duration(seconds: 10),
      GuideKind.tashahhud => const Duration(seconds: 16),
      GuideKind.salawat => const Duration(seconds: 14),
      GuideKind.ruku || GuideKind.sujud => const Duration(seconds: 7),
      _ => const Duration(seconds: 5),
    };

String guideKindLabel(AppLocalizations l, GuideKind k) => switch (k) {
      GuideKind.qiyam => l.guidePoseQiyam,
      GuideKind.takbir => l.guidePoseTakbir,
      GuideKind.fatiha => l.guidePoseFatiha,
      GuideKind.surah => l.guidePoseSurah,
      GuideKind.ruku => l.guidePoseRuku,
      GuideKind.itidal => l.guidePoseItidal,
      GuideKind.sujud => l.guidePoseSujud,
      GuideKind.jalsa => l.guidePoseJalsa,
      GuideKind.tashahhud => l.guidePoseTashahhud,
      GuideKind.salawat => l.guidePoseSalawat,
      GuideKind.taslimRight => l.guidePoseTaslimRight,
      GuideKind.taslimLeft => l.guidePoseTaslimLeft,
    };

/// Animated, step-by-step guide through an obligatory prayer.
class PrayerGuideScreen extends StatefulWidget {
  const PrayerGuideScreen({super.key, this.initial = DailyPrayer.fajr});
  final DailyPrayer initial;

  @override
  State<PrayerGuideScreen> createState() => _PrayerGuideScreenState();
}

class _PrayerGuideScreenState extends State<PrayerGuideScreen> with SingleTickerProviderStateMixin {
  late DailyPrayer _prayer = widget.initial;
  late List<GuideStep> _steps = guideSteps(_prayer.rakat);
  int _index = 0;
  bool _playing = false;
  Timer? _timer;
  late final AnimationController _move = AnimationController(vsync: this);
  Skeleton _from = skeletonOf(PrayerPose.standing);
  List<Skeleton> _path = [skeletonOf(PrayerPose.standing)];

  static const _segment = Duration(milliseconds: 650);

  Skeleton get _current {
    final t = _move.value;
    final n = _path.length;
    final x = (t * n).clamp(0.0, n.toDouble());
    final i = x.floor().clamp(0, n - 1);
    final local = Curves.easeInOut.transform((x - i).clamp(0.0, 1.0));
    final a = i == 0 ? _from : _path[i - 1];
    return Skeleton.lerp(a, _path[i], x >= n ? 1 : local);
  }

  @override
  void initState() {
    super.initState();
    _move.value = 1;
  }

  @override
  void dispose() {
    _timer?.cancel();
    _move.dispose();
    super.dispose();
  }

  void _goTo(int i) {
    if (i < 0 || i >= _steps.length) return;
    final reduce = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    setState(() {
      _from = _current;
      _path = movementPath(_steps[_index].pose, _steps[i].pose);
      _index = i;
    });
    _move.duration = reduce ? Duration.zero : _segment * _path.length;
    _move.forward(from: 0);
    _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    if (!_playing) return;
    if (_index >= _steps.length - 1) {
      setState(() => _playing = false);
      return;
    }
    _timer = Timer(_segment * _path.length + dwellFor(_steps[_index].kind), () {
      if (mounted) _goTo(_index + 1);
    });
  }

  void _togglePlay() {
    setState(() => _playing = !_playing);
    if (_playing && _index >= _steps.length - 1) {
      _goTo(0);
    } else {
      _schedule();
    }
  }

  void _selectPrayer(DailyPrayer p) {
    _timer?.cancel();
    setState(() {
      _prayer = p;
      _steps = guideSteps(p.rakat);
      _playing = false;
      _index = 0;
      _from = skeletonOf(PrayerPose.standing);
      _path = [_from];
      _move.value = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final lang = context.langCode;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final step = _steps[_index];
    return ContentGate(builder: (context, lib) {
      final lesson = lib.lesson('salah_steps');
      final part = lesson != null && step.lessonStep < lesson.steps.length ? lesson.steps[step.lessonStep] : null;
      // From the 2nd rakʿah on, no opening supplication: only al-Fatiha.
      final laterFatiha = step.kind == GuideKind.fatiha && step.rakah > 1;
      final dua = laterFatiha || part?.dua == null ? null : lib.dua(part!.dua!);
      final showFatiha = step.kind == GuideKind.fatiha;
      return SirajPage(
        title: l.guideTitle,
        showBack: true,
        children: [
          Wrap(spacing: SirajSpace.s, runSpacing: SirajSpace.s, children: [
            for (final p in DailyPrayer.values)
              ChoiceChip(
                key: ValueKey('prayer-${p.name}'),
                label: Text(p.label(l)),
                selected: p == _prayer,
                onSelected: (_) => _selectPrayer(p),
              ),
          ]),
          const SizedBox(height: SirajSpace.xs),
          Text(l.guideFard(_prayer.rakat), style: tt.labelMedium?.copyWith(color: t.textSecondary)),
          const SizedBox(height: SirajSpace.s),
          SirajCard(
            padding: const EdgeInsets.all(SirajSpace.s),
            child: Column(children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Flexible(child: SirajChip(l.guideRakah(step.rakah, _prayer.rakat), key: const ValueKey('rakah'))),
                const SizedBox(width: SirajSpace.s),
                Flexible(child: Text(l.guideStepOf(_index + 1, _steps.length), textAlign: TextAlign.end, style: tt.labelMedium)),
              ]),
              Container(
                margin: const EdgeInsets.only(top: SirajSpace.s),
                decoration: BoxDecoration(color: const Color(0xFFF7F3EA), borderRadius: BorderRadius.circular(SirajRadius.s)),
                child: AspectRatio(
                  aspectRatio: 1.15,
                  child: Semantics(
                    label: guideKindLabel(l, step.kind),
                    image: true,
                    child: AnimatedBuilder(
                      animation: _move,
                      builder: (_, _) => CustomPaint(painter: PrayerPersonPainter(_current)),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: SirajSpace.s),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                IconButton(
                  key: const ValueKey('restart'),
                  tooltip: l.guideRestart,
                  onPressed: () {
                    setState(() => _playing = false);
                    _goTo(0);
                  },
                  icon: const Icon(Icons.replay),
                ),
                IconButton(
                  key: const ValueKey('prev'),
                  tooltip: l.guidePrev,
                  onPressed: _index > 0 ? () => _goTo(_index - 1) : null,
                  icon: const Icon(Icons.skip_previous),
                ),
                IconButton.filled(
                  key: const ValueKey('play'),
                  tooltip: _playing ? l.guidePause : l.guidePlay,
                  iconSize: 32,
                  onPressed: _togglePlay,
                  icon: Icon(_playing ? Icons.pause : Icons.play_arrow),
                ),
                IconButton(
                  key: const ValueKey('next'),
                  tooltip: l.guideNext,
                  onPressed: _index < _steps.length - 1 ? () => _goTo(_index + 1) : null,
                  icon: const Icon(Icons.skip_next),
                ),
              ]),
            ]),
          ),
          const SizedBox(height: SirajSpace.s),
          SirajCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(guideKindLabel(l, step.kind), key: const ValueKey('stepTitle'), style: tt.titleMedium),
              const SizedBox(height: SirajSpace.xs),
              if (laterFatiha)
                Text(l.guideFatihaLater, style: tt.bodyLarge)
              else if (part != null) ...[
                Text(pickText(part.text, lang) ?? '', style: tt.bodyLarge),
                if (isFallback(part.text, lang)) const FallbackLanguageNote(),
              ],
              if (dua != null) ...[
                const SizedBox(height: SirajSpace.m),
                Text(l.guideWhatToSay, style: tt.labelLarge?.copyWith(color: t.textSecondary)),
                const SizedBox(height: SirajSpace.xs),
                InlineDua(dua: dua, beginner: true),
              ],
              if (showFatiha) ...[
                const SizedBox(height: SirajSpace.s),
                ExpansionTile(
                  key: ValueKey('fatiha-$_index'),
                  tilePadding: EdgeInsets.zero,
                  title: Text(l.guideShowFatiha),
                  children: [
                    for (var a = 1; a <= 7; a++) ...[
                      QuranAyahView(surah: 1, ayah: a, showTranslit: true, fontSize: 22),
                      const SizedBox(height: SirajSpace.m),
                    ],
                  ],
                ),
              ],
              if (part != null && part.refs.isNotEmpty && !laterFatiha) ...[
                const SizedBox(height: SirajSpace.s),
                SourceChips(part.refs, lib: lib),
              ],
              if (laterFatiha) ...[
                const SizedBox(height: SirajSpace.s),
                SourceChips(const [QuranRef(1, 1), HadithRef('bukhari:757')], lib: lib),
              ],
            ]),
          ),
          const SizedBox(height: SirajSpace.s),
          Text(l.guideFigureNote, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
          if (lesson != null && lesson.madhab.isNotEmpty) ...[
            const SizedBox(height: SirajSpace.m),
            SectionHeader(l.madhabDifferences, icon: Icons.balance),
            const SizedBox(height: SirajSpace.s),
            SirajCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                for (final m in lesson.madhab) ...[
                  Text('• ${pickText(m.text, lang) ?? ''}', style: tt.bodyMedium),
                  const SizedBox(height: SirajSpace.s),
                ],
                Text(l.madhabNote, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
              ]),
            ),
          ],
          const SizedBox(height: SirajSpace.m),
          if (lesson?.reviewPending ?? true) const ReviewNotice(),
        ],
      );
    });
  }
}
