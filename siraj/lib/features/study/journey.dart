import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';
import 'morphology.dart';
import 'study_widgets.dart';
import 'tafsir.dart';
import 'word_screens.dart';

/// A learning section of a surah: the verses of one Madani Mushaf page
/// (short page tails are merged into the previous section).
class JourneySection {
  const JourneySection(this.surah, this.from, this.to, this.page);
  final int surah;
  final int from;
  final int to;
  final int page;
  List<AyahRef> get ayahs => [for (var a = from; a <= to; a++) AyahRef(surah, a)];
}

List<JourneySection> journeySections(QuranMeta meta, int surah) {
  final n = meta.surah(surah).ayahCount;
  final out = <JourneySection>[];
  var start = 1;
  var page = meta.pageOf(AyahRef(surah, 1));
  for (var a = 2; a <= n + 1; a++) {
    final p = a <= n ? meta.pageOf(AyahRef(surah, a)) : -1;
    if (p != page) {
      out.add(JourneySection(surah, start, a - 1, page));
      start = a;
      page = p;
    }
  }
  // Merge sections of fewer than 3 verses into the previous one.
  final merged = <JourneySection>[];
  for (final s in out) {
    if (merged.isNotEmpty && s.to - s.from + 1 < 3) {
      final p = merged.removeLast();
      merged.add(JourneySection(surah, p.from, s.to, p.page));
    } else {
      merged.add(s);
    }
  }
  return merged;
}

/// Key words of some verses, computed from the corpus: content words ranked
/// by how often they occur here relative to how widespread they are in the
/// whole Quran (tf-idf). No interpretation is added.
List<int> keyLemmas(QuranMorphology m, List<AyahRef> ayahs, {int take = 8}) {
  final count = <int, int>{};
  for (final a in ayahs) {
    for (final w in m.ayahWords(a)) {
      final l = m.lemmas[w.lemma];
      if (l.root < 0 || l.pos == 'P') continue;
      count[w.lemma] = (count[w.lemma] ?? 0) + 1;
    }
  }
  double score(int id) => count[id]! * log(QuranMeta.totalAyahs / (1 + m.ayahsOfLemma(id).length));
  final ids = count.keys.where((id) => count[id]! >= (ayahs.length > 3 ? 2 : 1)).toList()
    ..sort((a, b) => score(b).compareTo(score(a)));
  return ids.take(take).toList();
}

class JourneyProgress {
  const JourneyProgress({this.done = const {}, this.notes = const {}});
  final Set<int> done; // section indices
  final Map<int, String> notes;

  Map<String, dynamic> toJson() => {
        'd': done.toList()..sort(),
        'n': {for (final e in notes.entries) '${e.key}': e.value},
      };

  static JourneyProgress fromJson(Object? j) {
    if (j is! Map) return const JourneyProgress();
    return JourneyProgress(
      done: {for (final x in (j['d'] as List? ?? const [])) if (x is int) x},
      notes: {
        if (j['n'] is Map)
          for (final e in (j['n'] as Map).entries)
            if (int.tryParse('${e.key}') != null && e.value is String && (e.value as String).trim().isNotEmpty) int.parse('${e.key}'): e.value as String,
      },
    );
  }
}

/// Private progress of surah journeys: surah -> progress.
class JourneysController extends Notifier<Map<int, JourneyProgress>> {
  @override
  Map<int, JourneyProgress> build() {
    final j = readJson(ref.watch(sharedPrefsProvider), PrefKeys.journeys);
    return {
      if (j != null)
        for (final e in j.entries)
          if (int.tryParse(e.key) case final s? when s >= 1 && s <= 114) s: JourneyProgress.fromJson(e.value),
    };
  }

  Future<void> _save(Map<int, JourneyProgress> m) async {
    state = m;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.journeys, {for (final e in m.entries) '${e.key}': e.value.toJson()});
  }

  JourneyProgress _of(int s) => state[s] ?? const JourneyProgress();

  Future<void> setDone(int surah, int section, bool done) {
    final p = _of(surah);
    final d = {...p.done};
    done ? d.add(section) : d.remove(section);
    return _save({...state, surah: JourneyProgress(done: d, notes: p.notes)});
  }

  Future<void> setNote(int surah, int section, String text) {
    final p = _of(surah);
    final n = {...p.notes};
    text.trim().isEmpty ? n.remove(section) : n[section] = text.trim();
    return _save({...state, surah: JourneyProgress(done: p.done, notes: n)});
  }

  Future<void> reset(int surah) => _save({...state}..remove(surah));
}

final journeysProvider = NotifierProvider<JourneysController, Map<int, JourneyProgress>>(JourneysController.new);

/// A question about a section: match a verse translation to its Arabic
/// verse, or pick the verse that follows. Verbatim texts only.
class JourneyQuestion {
  const JourneyQuestion({required this.ayah, required this.byTranslation, required this.options, required this.correct});
  final AyahRef ayah;

  /// true: prompt is the translation of [ayah]; options are Arabic verses.
  /// false: prompt is [ayah] in Arabic; options are candidate next verses.
  final bool byTranslation;
  final List<AyahRef> options;
  final int correct;
}

List<JourneyQuestion> buildJourneyQuiz({
  required QuranMeta meta,
  required List<List<String>> arabic,
  required JourneySection section,
  bool withTranslation = true,
  int count = 4,
  Random? random,
}) {
  final rnd = random ?? Random();
  final n = meta.surah(section.surah).ayahCount;
  String text(AyahRef a) => arabic[a.surah - 1][a.ayah - 1];
  // Distractor pool: the surah itself, widened to neighbours for short surahs.
  final pool = <AyahRef>[
    for (var a = 1; a <= n; a++) AyahRef(section.surah, a),
    if (n < 8)
      for (final s in [section.surah - 1, section.surah + 1])
        if (s >= 1 && s <= 114)
          for (var a = 1; a <= meta.surah(s).ayahCount; a++) AyahRef(s, a),
  ];
  List<AyahRef> distract(AyahRef answer, Set<AyahRef> exclude) {
    final c = [...pool]..shuffle(rnd);
    final out = <AyahRef>[];
    for (final x in c) {
      if (out.length == 3) break;
      if (x == answer || exclude.contains(x) || text(x) == text(answer) || out.any((o) => text(o) == text(x))) continue;
      out.add(x);
    }
    return out;
  }

  final out = <JourneyQuestion>[];
  final ayahs = [...section.ayahs]..shuffle(rnd);
  for (final (i, a) in ayahs.indexed) {
    if (out.length >= count) break;
    final byTr = withTranslation && (i.isEven || a.ayah >= n);
    if (byTr) {
      final d = distract(a, {});
      if (d.length < 3) continue;
      final opts = [a, ...d]..shuffle(rnd);
      out.add(JourneyQuestion(ayah: a, byTranslation: true, options: opts, correct: opts.indexOf(a)));
    } else {
      if (a.ayah >= n) continue;
      final next = AyahRef(a.surah, a.ayah + 1);
      final d = distract(next, {a});
      if (d.length < 3) continue;
      final opts = [next, ...d]..shuffle(rnd);
      out.add(JourneyQuestion(ayah: a, byTranslation: false, options: opts, correct: opts.indexOf(next)));
    }
  }
  return out;
}

String revelationLabel(BuildContext context, String rev) => rev == 'medinan' ? context.l10n.medinan : context.l10n.meccan;

class JourneysScreen extends ConsumerStatefulWidget {
  const JourneysScreen({super.key});
  @override
  ConsumerState<JourneysScreen> createState() => _JourneysScreenState();
}

class _JourneysScreenState extends ConsumerState<JourneysScreen> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    final progress = ref.watch(journeysProvider);
    if (meta == null) return SirajPage(title: l.journeysTitle, showBack: true, children: const [Center(child: CircularProgressIndicator())]);
    final started = [for (final s in progress.keys.toList()..sort()) meta.surah(s)];
    final q = _q.toLowerCase();
    final list = [
      for (final s in meta.surahs)
        if (q.isEmpty || '${s.number}' == q || s.transliteration.toLowerCase().contains(q) || s.nameArabic.contains(_q)) s,
    ];
    Widget tile(SurahInfo s) {
      final total = journeySections(meta, s.number).length;
      final done = progress[s.number]?.done.length ?? 0;
      return ListTile(
        leading: CircleAvatar(child: Text('${s.number}')),
        title: Text(s.transliteration),
        subtitle: done == 0
            ? Text('${revelationLabel(context, s.revelation)} · ${l.ayahCount(s.ayahCount)} · ${l.journeySections(total)}')
            : Padding(padding: const EdgeInsets.only(top: 6), child: SirajProgressBar(value: done / total, height: 5)),
        trailing: Text(s.nameArabic, textDirection: TextDirection.rtl, style: arabicTextStyle(context.siraj, 20)),
        onTap: () => context.push(Routes.journey(s.number)),
      );
    }

    return SirajPage(title: l.journeysTitle, showBack: true, children: [
      Text(l.journeysDesc, style: tt.bodyMedium),
      const SizedBox(height: SirajSpace.m),
      if (started.isNotEmpty) ...[
        SectionHeader(l.journeysStarted, icon: Icons.route_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(padding: EdgeInsets.zero, child: Column(children: [for (final s in started) tile(s)])),
        const SizedBox(height: SirajSpace.m),
      ],
      TextField(
        decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l.journeysSearch),
        onChanged: (v) => setState(() => _q = v.trim()),
      ),
      const SizedBox(height: SirajSpace.s),
      SirajCard(padding: EdgeInsets.zero, child: Column(children: [for (final s in list) tile(s)])),
    ]);
  }
}

class JourneyScreen extends ConsumerWidget {
  const JourneyScreen({super.key, required this.surah});
  final int surah;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    if (meta == null) return SirajPage(title: l.journeysTitle, showBack: true, children: const [Center(child: CircularProgressIndicator())]);
    final info = meta.surah(surah);
    final sections = journeySections(meta, surah);
    final p = ref.watch(journeysProvider)[surah] ?? const JourneyProgress();
    final first = meta.pageOf(AyahRef(surah, 1));
    final last = meta.pageOf(AyahRef(surah, info.ayahCount));
    final juz = {for (var a = 1; a <= info.ayahCount; a++) meta.juzOf(AyahRef(surah, a))}.toList();
    final sajdas = [for (final s in meta.sajdas) if (s.surah == surah) s.ayah]..sort();
    final meaning = switch (context.langCode) { 'en' => info.meaningEn, _ => null };

    return SirajPage(title: info.transliteration, showBack: true, children: [
      SirajCard(
        color: t.heroBackground,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(info.nameArabic, textDirection: TextDirection.rtl, textAlign: TextAlign.center, style: arabicTextStyle(t, 36, color: t.heroForeground)),
          Text('${info.number}. ${info.transliteration}${meaning == null ? '' : ' · $meaning'}', textAlign: TextAlign.center, style: tt.titleMedium?.copyWith(color: t.heroForeground)),
          const SizedBox(height: SirajSpace.s),
          Text(
            [
              revelationLabel(context, info.revelation),
              l.ayahCount(info.ayahCount),
              first == last ? l.journeyPage(first) : l.journeyPages(first, last),
              'Juz ${juz.join(', ')}',
              if (sajdas.isNotEmpty) l.journeySajda(sajdas.join(', ')),
            ].join(' · '),
            textAlign: TextAlign.center,
            style: tt.bodySmall?.copyWith(color: t.heroForeground),
          ),
          const SizedBox(height: SirajSpace.s),
          SirajProgressBar(value: p.done.length / sections.length),
        ]),
      ),
      const SizedBox(height: SirajSpace.s),
      SourceNote(l.journeyMetaSource),
      const SizedBox(height: SirajSpace.m),
      SectionHeader(l.journeyKeywords, icon: Icons.key_outlined),
      const SizedBox(height: SirajSpace.s),
      MorphologyGate(builder: (context, m) {
        final ids = keyLemmas(m, [for (var a = 1; a <= info.ayahCount; a++) AyahRef(surah, a)]);
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Wrap(spacing: 6, runSpacing: 6, children: [
            for (final id in ids)
              ActionChip(
                label: Text(m.lemmas[id].text, textDirection: TextDirection.rtl, style: arabicTextStyle(t, 18)),
                onPressed: () => context.push(Routes.word(id)),
              ),
          ]),
          const SizedBox(height: 4),
          SourceNote(l.journeyKeywordsNote),
        ]);
      }),
      const SizedBox(height: SirajSpace.m),
      SectionHeader(l.journeySectionsTitle, icon: Icons.format_list_numbered),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          for (final (i, s) in sections.indexed)
            ListTile(
              leading: Icon(p.done.contains(i) ? Icons.check_circle : Icons.radio_button_unchecked, color: p.done.contains(i) ? t.primary : t.textSecondary),
              title: Text(l.journeySection(i + 1)),
              subtitle: Text('${l.journeyVerses(s.from, s.to)} · ${l.journeyPage(s.page)}'),
              trailing: const CircleChevron(),
              onTap: () => context.push(Routes.journeySection(surah, i)),
            ),
        ]),
      ),
      if (p.done.isNotEmpty || p.notes.isNotEmpty)
        TextButton.icon(
          onPressed: () => ref.read(journeysProvider.notifier).reset(surah),
          icon: const Icon(Icons.restart_alt),
          label: Text(l.journeyReset),
        ),
    ]);
  }
}

class JourneySectionScreen extends ConsumerStatefulWidget {
  const JourneySectionScreen({super.key, required this.surah, required this.index});
  final int surah;
  final int index;
  @override
  ConsumerState<JourneySectionScreen> createState() => _JourneySectionScreenState();
}

class _JourneySectionScreenState extends ConsumerState<JourneySectionScreen> {
  late final _note = TextEditingController(text: ref.read(journeysProvider)[widget.surah]?.notes[widget.index] ?? '');
  List<JourneyQuestion>? _quiz;
  final Map<int, int> _answers = {};
  bool _noteSaved = false;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    final arabic = ref.watch(quranArabicProvider).value;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode);
    final tr = lang == null ? null : ref.watch(quranTranslationProvider(lang)).value;
    if (meta == null || arabic == null) {
      return SirajPage(title: l.journeysTitle, showBack: true, children: const [Center(child: CircularProgressIndicator())]);
    }
    final sections = journeySections(meta, widget.surah);
    if (widget.index < 0 || widget.index >= sections.length) {
      return SirajPage(title: l.journeysTitle, showBack: true, children: [SirajCard(child: InfoState(icon: Icons.search_off, title: l.wordNoResults))]);
    }
    final sec = sections[widget.index];
    final done = ref.watch(journeysProvider)[widget.surah]?.done.contains(widget.index) ?? false;
    final tafsirEd = tafsirForLanguage(context.langCode) ?? tafsirEditionById('mukhtasar_en')!;
    final tafsir = ref.watch(tafsirProvider(tafsirEd.id)).value;
    final quiz = _quiz ??= buildJourneyQuiz(meta: meta, arabic: arabic, section: sec, withTranslation: tr != null);

    return SirajPage(title: '${meta.surah(widget.surah).transliteration} · ${l.journeySection(widget.index + 1)}', showBack: true, children: [
      Text('${l.journeyVerses(sec.from, sec.to)} · ${l.journeyPage(sec.page)}', style: tt.labelLarge),
      const SizedBox(height: SirajSpace.m),
      SectionHeader(l.journeyStep1, icon: Icons.menu_book_outlined),
      const SizedBox(height: SirajSpace.s),
      for (final a in sec.ayahs) ...[
        StudyVerseCard(ayah: a),
        const SizedBox(height: SirajSpace.s),
      ],
      const SizedBox(height: SirajSpace.m),
      SectionHeader(l.journeyStep2, icon: Icons.library_books_outlined),
      const SizedBox(height: SirajSpace.s),
      SourceNote(l.journeyTafsirFrom(tafsirEd.name, tafsirEd.author)),
      const SizedBox(height: SirajSpace.s),
      if (tafsir == null)
        const LinearProgressIndicator()
      else
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (final a in sec.ayahs)
              if (tafsir[a.surah - 1][a.ayah - 1] case final text?)
                ExpansionTile(
                  title: Text(l.journeyTafsirOn(a.key), style: tt.titleSmall),
                  childrenPadding: const EdgeInsets.fromLTRB(SirajSpace.m, 0, SirajSpace.m, SirajSpace.m),
                  children: [
                    SelectableText(
                      text,
                      textDirection: tafsirEd.lang == 'ar' ? TextDirection.rtl : TextDirection.ltr,
                      style: tt.bodyMedium?.copyWith(height: 1.5),
                    ),
                  ],
                ),
          ]),
        ),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: () => context.push(Routes.tafsir(sec.surah, sec.from)),
          icon: const Icon(Icons.compare_arrows),
          label: Text(l.tafsirCompare),
        ),
      ),
      const SizedBox(height: SirajSpace.m),
      SectionHeader(l.journeyKeywords, icon: Icons.key_outlined),
      const SizedBox(height: SirajSpace.s),
      MorphologyGate(builder: (context, m) {
        final ids = keyLemmas(m, sec.ayahs, take: 6);
        if (ids.isEmpty) return Text(l.wordNoResults, style: tt.bodySmall);
        return Wrap(spacing: 6, runSpacing: 6, children: [
          for (final id in ids)
            ActionChip(
              label: Text(m.lemmas[id].text, textDirection: TextDirection.rtl, style: arabicTextStyle(t, 18)),
              onPressed: () => context.push(Routes.word(id)),
            ),
        ]);
      }),
      const SizedBox(height: SirajSpace.m),
      SectionHeader(l.journeyStep3, icon: Icons.psychology_outlined),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final q in [l.reflectQ1, l.reflectQ2, l.reflectQ3])
            Padding(padding: const EdgeInsets.only(bottom: SirajSpace.s), child: Text('• $q', style: tt.bodyMedium)),
          TextField(
            controller: _note,
            minLines: 3,
            maxLines: 8,
            maxLength: 2000,
            onChanged: (_) => _noteSaved ? setState(() => _noteSaved = false) : null,
            decoration: InputDecoration(hintText: l.noteHint, border: const OutlineInputBorder()),
          ),
          Row(children: [
            Icon(Icons.lock_outline, size: 16, color: t.textSecondary),
            const SizedBox(width: 4),
            Expanded(child: Text(l.notePrivateHint, style: tt.labelSmall?.copyWith(color: t.textSecondary))),
            if (_noteSaved) Icon(Icons.check, color: t.primary, size: 18),
            TextButton(
              onPressed: () async {
                await ref.read(journeysProvider.notifier).setNote(widget.surah, widget.index, _note.text);
                if (mounted) setState(() => _noteSaved = true);
              },
              child: Text(l.save),
            ),
          ]),
        ]),
      ),
      const SizedBox(height: SirajSpace.m),
      SectionHeader(l.journeyStep4, icon: Icons.quiz_outlined),
      const SizedBox(height: SirajSpace.s),
      if (quiz.isEmpty) Text(l.journeyNoQuiz, style: tt.bodySmall),
      for (final (qi, q) in quiz.indexed) ...[
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(q.byTranslation ? l.journeyQTranslation : l.journeyQNext, style: tt.labelLarge),
            const SizedBox(height: 4),
            if (q.byTranslation)
              Text(tr![q.ayah.surah - 1][q.ayah.ayah - 1], style: tt.bodyMedium)
            else
              Text(arabic[q.ayah.surah - 1][q.ayah.ayah - 1], textDirection: TextDirection.rtl, textAlign: TextAlign.right, style: quranTextStyle(t, 22)),
            const SizedBox(height: SirajSpace.s),
            ChoiceBlock(
              arabic: true,
              options: [for (final o in q.options) arabic[o.surah - 1][o.ayah - 1]],
              correct: q.correct,
              picked: _answers[qi],
              onPick: (i) => setState(() => _answers[qi] = i),
            ),
            if (_answers[qi] != null) Text(q.options[q.correct].key, style: tt.labelSmall),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
      ],
      if (quiz.isNotEmpty && _answers.length == quiz.length)
        Text(l.hifzScore([for (final (i, q) in quiz.indexed) if (_answers[i] == q.correct) 1].length, quiz.length), style: tt.titleMedium),
      const SizedBox(height: SirajSpace.m),
      FilledButton.icon(
        onPressed: () async {
          await ref.read(journeysProvider.notifier).setDone(widget.surah, widget.index, !done);
          if (!done && context.mounted && widget.index + 1 < sections.length) {
            context.pushReplacement(Routes.journeySection(widget.surah, widget.index + 1));
          }
        },
        icon: Icon(done ? Icons.undo : Icons.check),
        label: Text(done ? l.journeyMarkUndone : l.journeyMarkDone),
      ),
    ]);
  }
}
