import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../content/content_models.dart';
import '../content/content_widgets.dart';
import '../content/learn_state.dart';
import 'posture_painter.dart';

/// Postures for the steps of the `salah_steps` lesson.
const salahStepPostures = [
  Posture.standing, Posture.takbir, Posture.standing, Posture.standing, Posture.ruku, Posture.standing,
  Posture.sujud, Posture.sitting, Posture.sitting, Posture.sitting, Posture.sitting,
];

class LessonScreen extends ConsumerWidget {
  const LessonScreen({super.key, required this.lessonId});
  final String lessonId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.langCode;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final learn = ref.watch(learnProvider);
    return ContentGate(builder: (context, lib) {
      final lesson = lib.lesson(lessonId);
      if (lesson == null) {
        return SirajPage(title: l.navLearn, showBack: true, children: [InfoState(icon: Icons.search_off, title: l.contentLoadError)]);
      }
      final done = learn.completed[lesson.id] ?? const <int>{};
      final fallback = isFallback(lesson.title, lang);
      return SirajPage(
        title: pickText(lesson.title, lang) ?? lesson.id,
        showBack: true,
        children: [
          SirajCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(pickText(lesson.intro.text, lang) ?? '', style: tt.bodyLarge),
              if (fallback) const FallbackLanguageNote(),
              const SizedBox(height: SirajSpace.m),
              SourceChips(lesson.intro.refs, lib: lib),
              const SizedBox(height: SirajSpace.m),
              Row(children: [
                Expanded(child: SirajProgressBar(value: learn.progress(lesson.id, lesson.steps.length))),
                const SizedBox(width: SirajSpace.s),
                Text(l.stepsDone(done.length, lesson.steps.length), style: tt.labelMedium),
              ]),
            ]),
          ),
          if (lesson.id == 'salah_steps') ...[
            const SizedBox(height: SirajSpace.s),
            SirajCard(
              key: const ValueKey('openPrayerGuide'),
              onTap: () => context.push(Routes.prayerGuide),
              child: Row(children: [
                Icon(Icons.format_list_numbered, color: t.primary, size: 36),
                const SizedBox(width: SirajSpace.m),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(l.guideTitle, style: tt.titleMedium),
                    Text(l.guideShort, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
                  ]),
                ),
                const CircleChevron(),
              ]),
            ),
          ],
          const SizedBox(height: SirajSpace.s),
          SwitchListTile(
            value: learn.beginner,
            onChanged: (v) => ref.read(learnProvider.notifier).setBeginner(v),
            title: Text(l.beginnerMode),
            subtitle: Text(l.beginnerModeDesc),
          ),
          SectionHeader(l.steps, icon: Icons.format_list_numbered),
          const SizedBox(height: SirajSpace.s),
          for (final (i, step) in lesson.steps.indexed) ...[
            SirajCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  if (lesson.id == 'salah_steps' && i < salahStepPostures.length) ...[
                    PostureIllustration(salahStepPostures[i], color: t.primary, accent: t.accent, size: 72, semanticLabel: l.postureIllustration),
                    const SizedBox(width: SirajSpace.m),
                  ] else ...[
                    CircleAvatar(radius: 16, backgroundColor: t.primarySoft, child: Text('${i + 1}', style: tt.labelLarge?.copyWith(color: t.primary))),
                    const SizedBox(width: SirajSpace.m),
                  ],
                  Expanded(child: Text(pickText(step.text, lang) ?? '', style: tt.bodyLarge)),
                  Checkbox(
                    value: done.contains(i),
                    semanticLabel: l.markStepDone(i + 1),
                    onChanged: (_) => ref.read(learnProvider.notifier).toggleStep(lesson.id, i),
                  ),
                ]),
                if (step.dua != null && lib.dua(step.dua!) != null) ...[
                  const SizedBox(height: SirajSpace.s),
                  InlineDua(dua: lib.dua(step.dua!)!, beginner: learn.beginner),
                ],
                if (step.refs.isNotEmpty) ...[const SizedBox(height: SirajSpace.s), SourceChips(step.refs, lib: lib)],
              ]),
            ),
            const SizedBox(height: SirajSpace.s),
          ],
          if (lesson.madhab.isNotEmpty) ...[
            const SizedBox(height: SirajSpace.m),
            SectionHeader(l.madhabDifferences, icon: Icons.balance),
            const SizedBox(height: SirajSpace.s),
            SirajCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                for (final m in lesson.madhab) ...[
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Padding(padding: const EdgeInsets.only(top: 6), child: Icon(Icons.circle, size: 6, color: t.accent)),
                    const SizedBox(width: SirajSpace.s),
                    Expanded(child: Text(pickText(m.text, lang) ?? '', style: tt.bodyMedium)),
                  ]),
                  const SizedBox(height: SirajSpace.s),
                ],
                Text(l.madhabNote, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
              ]),
            ),
          ],
          const SizedBox(height: SirajSpace.m),
          if (lesson.reviewPending) const ReviewNotice(),
        ],
      );
    });
  }
}

class InlineDua extends StatelessWidget {
  const InlineDua({super.key, required this.dua, required this.beginner});
  final Dua dua;
  final bool beginner;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(SirajSpace.m),
      decoration: BoxDecoration(color: t.surfaceAlt, borderRadius: BorderRadius.circular(SirajRadius.s)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (dua.ar != null) ArabicBlock(dua.ar!, size: 22),
        if (beginner && dua.translit != null) ...[
          const SizedBox(height: SirajSpace.xs),
          Text(dua.translit!, style: tt.bodyMedium?.copyWith(fontStyle: FontStyle.italic, color: t.textSecondary)),
        ],
        if (beginner && context.langCode == 'de' && dua.de != null) ...[
          const SizedBox(height: SirajSpace.xs),
          Text(dua.de!, style: tt.bodySmall),
        ],
      ]),
    );
  }
}
