import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../quran/domain/quran_models.dart';
import '../quran/tools/similar_ayahs.dart';
import 'morphology.dart';
import 'study_widgets.dart';
import 'topic_data.dart';
import 'word_quiz.dart';
import 'word_screens.dart';

String topicLabel(AppLocalizations l, String id) => switch (id) {
      'patience' => l.topicPatience,
      'gratitude' => l.topicGratitude,
      'justice' => l.topicJustice,
      'forgiveness' => l.topicForgiveness,
      'fear' => l.topicFear,
      'family' => l.topicFamily,
      'mercy' => l.topicMercy,
      'repentance' => l.topicRepentance,
      'trust' => l.topicTrust,
      'truthfulness' => l.topicTruthfulness,
      'charity' => l.topicCharity,
      'remembrance' => l.topicRemembrance,
      'prayer' => l.topicPrayer,
      _ => id,
    };

const _topicIcons = <String, IconData>{
  'patience': Icons.hourglass_bottom,
  'gratitude': Icons.favorite_outline,
  'justice': Icons.balance,
  'forgiveness': Icons.healing_outlined,
  'fear': Icons.shield_moon_outlined,
  'family': Icons.family_restroom,
  'mercy': Icons.spa_outlined,
  'repentance': Icons.replay,
  'trust': Icons.handshake_outlined,
  'truthfulness': Icons.verified_outlined,
  'charity': Icons.volunteer_activism_outlined,
  'remembrance': Icons.blur_circular,
  'prayer': Icons.mosque_outlined,
};

/// Lemmas of a topic that exist in the corpus data.
List<Lemma> topicLemmas(QuranMorphology m, String topic) => [
      for (final k in quranTopicLemmas[topic] ?? const <String>[]) ?lemmaByKey(m, k),
    ];

/// Verses of a topic (Mushaf order) with the matching lemma ids per verse.
List<(AyahRef, List<int>)> topicAyahs(QuranMorphology m, String topic) {
  final map = <AyahRef, List<int>>{};
  for (final l in topicLemmas(m, topic)) {
    for (final a in m.ayahsOfLemma(l.id)) {
      (map[a] ??= []).add(l.id);
    }
  }
  final keys = map.keys.toList()..sort();
  return [for (final a in keys) (a, map[a]!)];
}

class TopicsScreen extends StatelessWidget {
  const TopicsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    return SirajPage(title: l.topicsTitle, showBack: true, children: [
      Text(l.topicsDesc, style: tt.bodyMedium),
      const SizedBox(height: SirajSpace.m),
      GridView.count(
        crossAxisCount: MediaQuery.sizeOf(context).width > 600 ? 3 : 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: SirajSpace.s,
        crossAxisSpacing: SirajSpace.s,
        childAspectRatio: 2.4,
        children: [
          for (final id in quranTopicLemmas.keys)
            SirajCard(
              padding: const EdgeInsets.symmetric(horizontal: SirajSpace.m, vertical: SirajSpace.s),
              onTap: () => context.push(Routes.topic(id)),
              child: Row(children: [
                Icon(_topicIcons[id] ?? Icons.label_outline, color: t.primary),
                const SizedBox(width: SirajSpace.s),
                Expanded(child: Text(topicLabel(l, id), style: tt.titleSmall, maxLines: 2, overflow: TextOverflow.ellipsis)),
              ]),
            ),
        ],
      ),
      const SizedBox(height: SirajSpace.l),
      SectionHeader(l.topicsRootSearch, icon: Icons.account_tree_outlined),
      const SizedBox(height: SirajSpace.s),
      const _RootSearch(),
      const SizedBox(height: SirajSpace.l),
      SourceNote(l.topicsNotRuling, icon: Icons.gavel_outlined),
      const SizedBox(height: SirajSpace.s),
      SourceNote(l.wordSourceNote),
    ]);
  }
}

class _RootSearch extends StatefulWidget {
  const _RootSearch();
  @override
  State<_RootSearch> createState() => _RootSearchState();
}

class _RootSearchState extends State<_RootSearch> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      TextField(
        textDirection: TextDirection.rtl,
        decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l.topicsRootHint),
        onChanged: (v) => setState(() => _q = normalizeArabicWord(v.replaceAll(' ', ''))),
      ),
      if (_q.isNotEmpty)
        MorphologyGate(builder: (context, m) {
          final hits = [for (final (i, r) in m.roots.indexed) if (normalizeArabicWord(r).startsWith(_q)) i].take(12).toList();
          if (hits.isEmpty) return Padding(padding: const EdgeInsets.all(SirajSpace.s), child: Text(l.wordNoResults));
          return Padding(
            padding: const EdgeInsets.only(top: SirajSpace.s),
            child: Wrap(spacing: 6, runSpacing: 6, children: [
              for (final r in hits)
                ActionChip(
                  label: Text(spacedRoot(m.roots[r]), textDirection: TextDirection.rtl, style: arabicTextStyle(t, 18)),
                  onPressed: () => context.push(Routes.root(r)),
                ),
            ]),
          );
        }),
    ]);
  }
}

class TopicScreen extends ConsumerStatefulWidget {
  const TopicScreen({super.key, required this.topic});
  final String topic;
  @override
  ConsumerState<TopicScreen> createState() => _TopicScreenState();
}

class _TopicScreenState extends ConsumerState<TopicScreen> {
  int _shown = 12;
  int? _lemma; // filter

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    if (!quranTopicLemmas.containsKey(widget.topic)) {
      return SirajPage(title: l.topicsTitle, showBack: true, children: [SirajCard(child: InfoState(icon: Icons.search_off, title: l.wordNoResults))]);
    }
    return SirajPage(title: topicLabel(l, widget.topic), showBack: true, children: [
      MorphologyGate(builder: (context, m) {
        final lemmas = topicLemmas(m, widget.topic);
        final all = topicAyahs(m, widget.topic);
        final list = _lemma == null ? all : [for (final x in all) if (x.$2.contains(_lemma)) x];
        // Isolated so the Arabic run does not swallow the following number.
        final roots = {for (final x in lemmas) if (x.root >= 0) '\u2067${spacedRoot(m.roots[x.root])}\u2069'}.join(' · ');
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(l.topicHow(roots, all.length), style: tt.bodyMedium),
          const SizedBox(height: SirajSpace.s),
          Wrap(spacing: 6, runSpacing: 6, children: [
            ChoiceChip(label: Text(l.wordAll), selected: _lemma == null, onSelected: (_) => setState(() => _lemma = null)),
            for (final x in lemmas)
              ChoiceChip(
                label: Text('${x.text} (${m.ayahsOfLemma(x.id).length})', textDirection: TextDirection.rtl, style: arabicTextStyle(t, 16)),
                selected: _lemma == x.id,
                onSelected: (_) => setState(() {
                  _lemma = x.id;
                  _shown = 12;
                }),
              ),
          ]),
          if (_lemma != null)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(onPressed: () => context.push(Routes.word(_lemma!)), icon: const Icon(Icons.school_outlined), label: Text(l.topicStudyWord)),
            ),
          const SizedBox(height: SirajSpace.s),
          SourceNote(l.topicsNotRuling, icon: Icons.gavel_outlined),
          const SizedBox(height: SirajSpace.m),
          for (final (a, ids) in list.take(_shown)) ...[
            StudyVerseCard(
              ayah: a,
              positions: [for (final id in ids) ...m.positionsIn(a, id)],
              wordCount: m.ayahWords(a).length,
            ),
            const SizedBox(height: SirajSpace.s),
          ],
          if (list.length > _shown) TextButton(onPressed: () => setState(() => _shown += 12), child: Text(l.showMore)),
          const SizedBox(height: SirajSpace.s),
          SourceNote(l.wordSourceNote),
        ]);
      }),
    ]);
  }
}
