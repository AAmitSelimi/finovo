import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../content/content_models.dart';
import '../content/content_repository.dart';
import '../content/learn_state.dart';
import '../kids/kids_state.dart';
import '../study/learning_plan.dart';

const _lessonIcons = <String, IconData>{
  'water': Icons.water_drop_outlined,
  'clock': Icons.schedule,
  'pray': Icons.accessibility_new,
  'pillars': Icons.account_balance_outlined,
  'star': Icons.auto_awesome_outlined,
  'moon': Icons.nightlight_round,
  'gift': Icons.celebration_outlined,
  'coins': Icons.savings_outlined,
  'leaf': Icons.eco_outlined,
  'heart': Icons.favorite_outline,
};

/// LERNEN tab: prayer school, duas, knowledge, Ramadan, children, SIRAJ AI.
class LearnScreen extends ConsumerWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.langCode;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final learn = ref.watch(learnProvider);
    final lib = ref.watch(contentProvider).value;

    Widget lessonTile(Lesson ls) => ListTile(
          leading: Icon(_lessonIcons[ls.icon] ?? Icons.school_outlined, color: t.primary),
          title: Text(pickText(ls.title, lang) ?? ls.id),
          subtitle: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: SirajProgressBar(value: learn.progress(ls.id, ls.steps.length), height: 5),
          ),
          trailing: const CircleChevron(),
          onTap: () => context.push(Routes.lesson(ls.id)),
        );

    Widget section(String title, IconData icon, List<Widget> tiles) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const SizedBox(height: SirajSpace.l),
          SectionHeader(title, icon: icon),
          const SizedBox(height: SirajSpace.s),
          SirajCard(padding: EdgeInsets.zero, child: Column(children: tiles)),
        ]);

    final lessons = lib?.lessons ?? const <Lesson>[];
    return SirajPage(
      title: l.navLearn,
      children: [
        Row(children: [
          for (final (i, (icon, label, route)) in [
            (Icons.volunteer_activism_outlined, l.duasTitle, Routes.duas),
            (Icons.blur_circular, l.shortcutTasbih, Routes.tasbih),
            (Icons.forum_outlined, l.moduleAi, Routes.ai),
          ].indexed) ...[
            if (i > 0) const SizedBox(width: SirajSpace.s),
            Expanded(child: SizedBox(height: 112, child: ShortcutTile(icon: icon, label: label, variant: i, onTap: () => context.push(route)))),
          ],
        ]),
        const SizedBox(height: SirajSpace.m),
        const StudyPlanCard(),
        section(l.sectionQuranStudy, Icons.auto_stories_outlined, [
          for (final (icon, title, sub, route) in [
            (Icons.bolt_outlined, l.challengeTitle, l.challengeShort, Routes.challenge),
            (Icons.translate, l.wordStudyTitle, l.wordStudyShort, Routes.words),
            (Icons.travel_explore, l.topicsTitle, l.topicsShort, Routes.topics),
            (Icons.route_outlined, l.journeysTitle, l.journeysShort, Routes.journeys),
            (Icons.graphic_eq, l.studioTitle, l.studioShort, Routes.audioStudio(1)),
          ])
            ListTile(
              leading: Icon(icon, color: t.primary),
              title: Text(title),
              subtitle: Text(sub),
              trailing: const CircleChevron(),
              onTap: () => context.push(route),
            ),
        ]),
        if (lib == null) const Padding(padding: EdgeInsets.all(SirajSpace.xl), child: Center(child: CircularProgressIndicator())),
        if (lib != null) ...[
          section(l.sectionSalah, Icons.mosque_outlined, [for (final ls in lessons.where((x) => x.section == 'salah')) lessonTile(ls)]),
          section(l.sectionBasics, Icons.account_balance_outlined, [
            for (final ls in lessons.where((x) => x.section == 'basics')) lessonTile(ls),
            ListTile(leading: Icon(Icons.format_quote_rounded, color: t.primary), title: Text(l.nawawiTitle), trailing: const CircleChevron(), onTap: () => context.push(Routes.nawawi)),
            ListTile(leading: Icon(Icons.people_alt_outlined, color: t.primary), title: Text(l.prophetsTitle), trailing: const CircleChevron(), onTap: () => context.push(Routes.prophets)),
          ]),
          section(l.moduleRamadan, Icons.nightlight_round, [
            ListTile(leading: Icon(Icons.calendar_month_outlined, color: t.primary), title: Text(l.ramadanCenter), trailing: const CircleChevron(), onTap: () => context.push(Routes.ramadan)),
            for (final ls in lessons.where((x) => x.section == 'ramadan')) lessonTile(ls),
            ListTile(leading: Icon(Icons.calculate_outlined, color: t.primary), title: Text(l.zakatCalculator), trailing: const CircleChevron(), onTap: () => context.push(Routes.zakat)),
          ]),
        ],
        const SizedBox(height: SirajSpace.l),
        SirajCard(
          color: t.tileBackgrounds[2],
          onTap: () async {
            await ref.read(kidsProvider.notifier).enter();
            if (context.mounted) context.go(Routes.kids);
          },
          child: Row(children: [
            Icon(Icons.child_care, size: 36, color: t.tileForegrounds[2]),
            const SizedBox(width: SirajSpace.m),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.moduleChildren, style: tt.titleMedium?.copyWith(color: t.tileForegrounds[2])),
                Text(l.kidsEnterDesc, style: tt.bodySmall?.copyWith(color: t.tileForegrounds[2])),
              ]),
            ),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        Text(l.contentReviewFooter, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
      ],
    );
  }
}
