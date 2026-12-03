import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../content/content_models.dart';
import '../content/content_repository.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';
import '../quran/tools/similar_ayahs.dart';
import 'morphology.dart';
import 'study_state.dart';
import 'study_widgets.dart';
import 'word_quiz.dart';

enum ChallengeCategory { quran, hadith, prophets, arabic }

/// What a question asks, stored so a wrong answer can be asked again.
/// type: surah (arg "s:a"), count (arg surah), rev (arg surah),
/// prophet (arg id), hadith (arg key), root (arg lemma key).
class ChallengeSpec {
  const ChallengeSpec(this.type, this.arg);
  final String type;
  final String arg;

  ChallengeCategory get category => switch (type) {
        'hadith' => ChallengeCategory.hadith,
        'prophet' => ChallengeCategory.prophets,
        'root' => ChallengeCategory.arabic,
        _ => ChallengeCategory.quran,
      };

  String get id => '$type:$arg';
  List<String> toJson() => [type, arg];
  static ChallengeSpec? fromJson(Object? j) =>
      j is List && j.length == 2 && j[0] is String && j[1] is String ? ChallengeSpec(j[0] as String, j[1] as String) : null;

  @override
  bool operator ==(Object other) => other is ChallengeSpec && other.type == type && other.arg == arg;
  @override
  int get hashCode => Object.hash(type, arg);
}

/// Everything questions are built from (all verified, bundled data).
class ChallengeData {
  const ChallengeData({required this.meta, required this.arabic, required this.lib, required this.morph, this.translation});
  final QuranMeta meta;
  final List<List<String>> arabic;
  final List<List<String>>? translation;
  final ContentLibrary lib;
  final QuranMorphology morph;

  List<HadithText> get hadith => [for (final h in lib.hadith.values) if (h.collection != 'nawawi') h];
}

class ChallengeQuestion {
  const ChallengeQuestion({required this.spec, required this.options, required this.correct, this.ayah, this.text, this.lemma, this.level = 1});
  final ChallengeSpec spec;

  /// Prophet questions: level 1 asks for the name of the Arabic name, higher
  /// levels for the prophet named in an Arabic verse (without translation).
  final int level;
  final List<String> options;
  final int correct;

  /// A verse shown with the question (surah / prophet questions).
  final AyahRef? ayah;

  /// A verbatim hadith text (hadith questions).
  final String? text;
  final Lemma? lemma;
}

/// Surahs asked at each level: 1 = Juz 30, 2 = from surah 50, 3 = all.
int _minSurah(int level) => switch (level) { 1 => 78, 2 => 50, _ => 1 };

ChallengeQuestion? buildChallengeQuestion(ChallengeSpec spec, ChallengeData d, int level, Random rnd, {String lang = 'en'}) {
  List<int> pickInts(int answer, Iterable<int> cands) {
    final c = cands.where((x) => x != answer).toSet().toList()..shuffle(rnd);
    if (c.length < 3) return const [];
    return [answer, ...c.take(3)]..shuffle(rnd);
  }

  switch (spec.type) {
    case 'surah':
      final a = AyahRef.parse(spec.arg);
      if (a == null || !d.meta.isValid(a)) return null;
      final near = level >= 3 ? [for (var s = a.surah - 4; s <= a.surah + 4; s++) if (s >= 1 && s <= 114) s] : [for (var s = _minSurah(level); s <= 114; s++) s];
      final opts = pickInts(a.surah, near);
      if (opts.isEmpty) return null;
      return ChallengeQuestion(spec: spec, ayah: a, options: [for (final s in opts) '$s'], correct: opts.indexOf(a.surah));
    case 'count':
      final s = int.tryParse(spec.arg) ?? 0;
      if (s < 1 || s > 114) return null;
      final n = d.meta.surah(s).ayahCount;
      final spread = switch (level) { 1 => 25, 2 => 10, _ => 4 };
      final opts = pickInts(n, [for (var x = max(3, n - spread); x <= n + spread; x++) x]);
      if (opts.isEmpty) return null;
      return ChallengeQuestion(spec: spec, options: [for (final x in opts) '$x'], correct: opts.indexOf(n));
    case 'rev':
      final s = int.tryParse(spec.arg) ?? 0;
      if (s < 1 || s > 114) return null;
      return ChallengeQuestion(spec: spec, options: const ['meccan', 'medinan'], correct: d.meta.surah(s).revelation == 'medinan' ? 1 : 0);
    case 'prophet':
      final p = d.lib.prophets.where((x) => x.id == spec.arg).firstOrNull;
      if (p == null) return null;
      final verse = normalizeArabicWord(d.arabic[p.surah - 1][p.ayah - 1].replaceAll(' ', ''));
      // Never offer a prophet who is also named in the verse.
      final others = [...d.lib.prophets.where((x) => x.id != p.id && !verse.contains(normalizeArabicWord(x.ar)))]..shuffle(rnd);
      if (others.length < 3) return null;
      final opts = [p, ...others.take(3)]..shuffle(rnd);
      return ChallengeQuestion(spec: spec, ayah: AyahRef(p.surah, p.ayah), options: [for (final x in opts) x.name], correct: opts.indexOf(p), level: level);
    case 'hadith':
      final h = d.lib.hadith[spec.arg];
      if (h == null || h.collection == 'nawawi') return null;
      const cols = ['bukhari', 'muslim', 'abudawud', 'tirmidhi'];
      final opts = [...cols]..shuffle(rnd);
      if (!opts.contains(h.collection)) return null;
      return ChallengeQuestion(spec: spec, text: lang == 'ar' ? h.ar : h.en, options: opts, correct: opts.indexOf(h.collection));
    case 'root':
      final l = lemmaByKey(d.morph, spec.arg);
      if (l == null || l.root < 0) return null;
      final q = buildWordQuiz(morph: d.morph, pool: [l.id], count: 1, random: rnd).where((x) => x.kind == WordQuestionKind.root).firstOrNull;
      if (q == null) return null;
      return ChallengeQuestion(spec: spec, lemma: l, options: q.options, correct: q.correct, ayah: q.ayah);
  }
  return null;
}

/// A new question spec of [cat] at [level], drawn with [rnd].
ChallengeSpec? newSpec(ChallengeCategory cat, ChallengeData d, int level, Random rnd) {
  switch (cat) {
    case ChallengeCategory.quran:
      final s = _minSurah(level) + rnd.nextInt(115 - _minSurah(level));
      return switch (rnd.nextInt(3)) {
        0 => () {
            final a = rnd.nextInt(d.meta.surah(s).ayahCount) + 1;
            return d.arabic[s - 1][a - 1].split(' ').length <= 25 ? ChallengeSpec('surah', '$s:$a') : ChallengeSpec('count', '$s');
          }(),
        1 => ChallengeSpec('count', '$s'),
        _ => ChallengeSpec('rev', '$s'),
      };
    case ChallengeCategory.hadith:
      final h = d.hadith;
      return h.isEmpty ? null : ChallengeSpec('hadith', h[rnd.nextInt(h.length)].key);
    case ChallengeCategory.prophets:
      final p = d.lib.prophets;
      return p.isEmpty ? null : ChallengeSpec('prophet', p[rnd.nextInt(p.length)].id);
    case ChallengeCategory.arabic:
      final top = switch (level) { 1 => 100, 2 => 400, _ => 1200 };
      final pool = d.morph.studyLemmas.take(top).toList();
      return ChallengeSpec('root', lemmaKey(d.morph, pool[rnd.nextInt(pool.length)]));
  }
}

class ChallengeState {
  const ChallengeState({this.day, this.today = const [], this.answers = const {}, this.retry = const [], this.levels = const {}, this.runs = const {}, this.history = const {}});

  /// Day of [today]'s set.
  final String? day;
  final List<ChallengeSpec> today;

  /// index in [today] -> answered correctly?
  final Map<int, bool> answers;

  /// Wrongly answered questions, asked again on following days.
  final List<ChallengeSpec> retry;
  final Map<ChallengeCategory, int> levels;

  /// Consecutive right (>0) or wrong (<0) answers per category.
  final Map<ChallengeCategory, int> runs;

  /// day -> [right, total]
  final Map<String, (int, int)> history;

  int level(ChallengeCategory c) => levels[c] ?? 1;

  ChallengeState copyWith({String? day, List<ChallengeSpec>? today, Map<int, bool>? answers, List<ChallengeSpec>? retry, Map<ChallengeCategory, int>? levels, Map<ChallengeCategory, int>? runs, Map<String, (int, int)>? history}) =>
      ChallengeState(
        day: day ?? this.day,
        today: today ?? this.today,
        answers: answers ?? this.answers,
        retry: retry ?? this.retry,
        levels: levels ?? this.levels,
        runs: runs ?? this.runs,
        history: history ?? this.history,
      );

  Map<String, dynamic> toJson() => {
        'day': day,
        'today': [for (final s in today) s.toJson()],
        'answers': {for (final e in answers.entries) '${e.key}': e.value},
        'retry': [for (final s in retry) s.toJson()],
        'levels': {for (final e in levels.entries) e.key.name: e.value},
        'runs': {for (final e in runs.entries) e.key.name: e.value},
        'history': {for (final e in history.entries) e.key: [e.value.$1, e.value.$2]},
      };

  static ChallengeState fromJson(Map<String, dynamic>? j) {
    if (j == null) return const ChallengeState();
    Map<ChallengeCategory, int> cats(Object? m) => {
          if (m is Map)
            for (final c in ChallengeCategory.values)
              if (m[c.name] is int) c: m[c.name] as int,
        };
    return ChallengeState(
      day: j['day'] as String?,
      today: [for (final s in (j['today'] as List? ?? const [])) ?ChallengeSpec.fromJson(s)],
      answers: {
        if (j['answers'] is Map)
          for (final e in (j['answers'] as Map).entries)
            if (int.tryParse('${e.key}') != null && e.value is bool) int.parse('${e.key}'): e.value as bool,
      },
      retry: [for (final s in (j['retry'] as List? ?? const [])) ?ChallengeSpec.fromJson(s)],
      levels: {for (final e in cats(j['levels']).entries) e.key: e.value.clamp(1, 3)},
      runs: cats(j['runs']),
      history: {
        if (j['history'] is Map)
          for (final e in (j['history'] as Map).entries)
            if (e.value is List && (e.value as List).length == 2) '${e.key}': ((e.value as List)[0] as int, (e.value as List)[1] as int),
      },
    );
  }
}

const challengeSize = 5;

/// Today's specs: up to two earlier mistakes first, then new questions
/// across the categories. Deterministic per day.
List<ChallengeSpec> pickDailySpecs(ChallengeState s, ChallengeData d, DateTime today) {
  final rnd = Random(today.year * 10000 + today.month * 100 + today.day);
  final out = <ChallengeSpec>[...s.retry.take(2)];
  final cats = [...ChallengeCategory.values]..shuffle(rnd);
  var guard = 0;
  while (out.length < challengeSize && guard++ < 50) {
    final c = cats[out.length % cats.length];
    final spec = newSpec(c, d, s.level(c), rnd);
    if (spec != null && !out.contains(spec)) out.add(spec);
  }
  return out;
}

class ChallengeController extends Notifier<ChallengeState> {
  @override
  ChallengeState build() => ChallengeState.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.challenge));

  Future<void> _save(ChallengeState s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.challenge, s.toJson());
  }

  /// Creates today's set if needed.
  Future<void> ensureToday(ChallengeData d, DateTime today) async {
    final k = dayKey(today);
    if (state.day == k && state.today.isNotEmpty) return;
    await _save(state.copyWith(day: k, today: pickDailySpecs(state, d, today), answers: {}));
  }

  /// Records an answer: mistakes are re-queued (and leave the queue once
  /// answered right); 3 right in a row raise the level, 2 wrong lower it.
  Future<void> answer(int index, bool right, DateTime today) async {
    if (index >= state.today.length || state.answers.containsKey(index)) return;
    final spec = state.today[index];
    final c = spec.category;
    final retry = [...state.retry.where((x) => x != spec), if (!right) spec];
    var run = state.runs[c] ?? 0;
    run = right ? (run > 0 ? run + 1 : 1) : (run < 0 ? run - 1 : -1);
    var level = state.level(c);
    if (run >= 3) {
      level = min(3, level + 1);
      run = 0;
    } else if (run <= -2) {
      level = max(1, level - 1);
      run = 0;
    }
    final answers = {...state.answers, index: right};
    final k = dayKey(today);
    final (r, t) = state.history[k] ?? (0, 0);
    await _save(state.copyWith(
      answers: answers,
      retry: retry.length > 30 ? retry.sublist(retry.length - 30) : retry,
      levels: {...state.levels, c: level},
      runs: {...state.runs, c: run},
      history: {...state.history, k: (r + (right ? 1 : 0), t + 1)},
    ));
    await ref.read(studyLogProvider.notifier).record(StudyArea.challenge, wrong: !right, today: today);
  }
}

final challengeProvider = NotifierProvider<ChallengeController, ChallengeState>(ChallengeController.new);

String challengeCategoryLabel(BuildContext context, ChallengeCategory c) {
  final l = context.l10n;
  return switch (c) {
    ChallengeCategory.quran => l.challengeCatQuran,
    ChallengeCategory.hadith => l.challengeCatHadith,
    ChallengeCategory.prophets => l.challengeCatProphets,
    ChallengeCategory.arabic => l.challengeCatArabic,
  };
}

class DailyChallengeScreen extends ConsumerStatefulWidget {
  const DailyChallengeScreen({super.key});
  @override
  ConsumerState<DailyChallengeScreen> createState() => _DailyChallengeScreenState();
}

class _DailyChallengeScreenState extends ConsumerState<DailyChallengeScreen> {
  final Map<int, int> _picked = {};
  bool _ensured = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final meta = ref.watch(quranMetaProvider).value;
    final arabic = ref.watch(quranArabicProvider).value;
    final lib = ref.watch(contentProvider).value;
    final morph = ref.watch(quranMorphologyProvider).value;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode);
    final trAsync = lang == null ? null : ref.watch(quranTranslationProvider(lang));
    final errors = [ref.watch(quranMorphologyProvider), ref.watch(contentProvider)].where((x) => x.hasError);
    if (errors.isNotEmpty) {
      return SirajPage(title: l.challengeTitle, showBack: true, children: [SirajCard(child: InfoState(icon: Icons.error_outline, title: l.errorLoading))]);
    }
    if (meta == null || arabic == null || lib == null || morph == null || (trAsync?.isLoading ?? false)) {
      return SirajPage(title: l.challengeTitle, showBack: true, children: const [Center(child: CircularProgressIndicator())]);
    }
    final data = ChallengeData(meta: meta, arabic: arabic, lib: lib, morph: morph, translation: trAsync?.value);
    final today = ref.watch(todayProvider);
    final s = ref.watch(challengeProvider);
    if (s.day != dayKey(today) || s.today.isEmpty) {
      if (!_ensured) {
        _ensured = true;
        Future.microtask(() => ref.read(challengeProvider.notifier).ensureToday(data, today));
      }
      return SirajPage(title: l.challengeTitle, showBack: true, children: const [Center(child: CircularProgressIndicator())]);
    }
    final seed = today.year * 10000 + today.month * 100 + today.day;
    final qs = [
      for (final (i, spec) in s.today.indexed) buildChallengeQuestion(spec, data, s.level(spec.category), Random(seed + i), lang: context.langCode),
    ];
    final next = [for (var i = 0; i < qs.length; i++) if (qs[i] != null && !s.answers.containsKey(i)) i].firstOrNull;
    final right = s.answers.values.where((x) => x).length;
    final tt = Theme.of(context).textTheme;

    return SirajPage(title: l.challengeTitle, showBack: true, children: [
      Text(l.challengeDesc, style: tt.bodyMedium),
      const SizedBox(height: SirajSpace.s),
      Wrap(spacing: 6, runSpacing: 6, children: [
        for (final c in ChallengeCategory.values) SirajChip('${challengeCategoryLabel(context, c)} · ${l.challengeLevel(s.level(c))}'),
      ]),
      const SizedBox(height: SirajSpace.m),
      SirajProgressBar(value: s.answers.length / qs.length),
      const SizedBox(height: SirajSpace.m),
      // Answered questions of today stay visible with their sources.
      for (var i = 0; i < qs.length; i++)
        if (qs[i] != null && (s.answers.containsKey(i) || i == next)) ...[
          _QuestionCard(
            q: qs[i]!,
            data: data,
            picked: _picked[i] ?? (s.answers.containsKey(i) ? (s.answers[i]! ? qs[i]!.correct : -1) : null),
            onPick: (k) async {
              setState(() => _picked[i] = k);
              await ref.read(challengeProvider.notifier).answer(i, k == qs[i]!.correct, ref.read(todayProvider));
            },
          ),
          const SizedBox(height: SirajSpace.m),
        ],
      if (next == null) ...[
        SirajCard(child: InfoState(icon: Icons.emoji_events_outlined, title: l.challengeDone(right, s.answers.length), body: l.challengeTomorrow)),
        if (s.retry.isNotEmpty) ...[
          const SizedBox(height: SirajSpace.s),
          SourceNote(l.challengeRetryNote(s.retry.length), icon: Icons.replay),
        ],
      ],
      const SizedBox(height: SirajSpace.m),
      SourceNote(l.challengeNoSeerah),
    ]);
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({required this.q, required this.data, required this.picked, required this.onPick});
  final ChallengeQuestion q;
  final ChallengeData data;
  final int? picked;
  final ValueChanged<int> onPick;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final lang = context.langCode;
    final meta = data.meta;
    final type = q.spec.type;
    final prompt = switch (type) {
      'surah' => l.challengeQSurah,
      'count' => l.challengeQCount(meta.surah(int.parse(q.spec.arg)).transliteration),
      'rev' => l.challengeQRev(meta.surah(int.parse(q.spec.arg)).transliteration),
      'prophet' => q.level == 1 ? l.challengeQProphetName : l.challengeQProphet,
      'hadith' => l.challengeQHadith,
      _ => l.wordQRoot,
    };
    String option(String o) => switch (type) {
          'surah' => '$o. ${meta.surah(int.parse(o)).transliteration}',
          'rev' => o == 'medinan' ? l.medinan : l.meccan,
          'hadith' => collectionName(o, lang),
          _ => o,
        };
    final source = switch (type) {
      'surah' || 'prophet' => l.challengeSourceQuran(q.ayah!.key),
      'count' || 'rev' => l.challengeSourceMeta,
      'hadith' => () {
          final h = data.lib.hadith[q.spec.arg]!;
          return hadithCitation(h.collection, h.number, lang);
        }(),
      _ => l.wordSourceNote,
    };
    final hadithText = q.text;
    return SirajCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          SirajChip(challengeCategoryLabel(context, q.spec.category)),
          const Spacer(),
        ]),
        const SizedBox(height: SirajSpace.s),
        Text(prompt, style: tt.titleMedium),
        const SizedBox(height: SirajSpace.s),
        if (q.lemma != null) Text(q.lemma!.text, textDirection: TextDirection.rtl, textAlign: TextAlign.center, style: arabicTextStyle(t, 36)),
        if (type == 'prophet' && q.level == 1)
          Text(data.lib.prophets.firstWhere((p) => p.id == q.spec.arg).ar, textDirection: TextDirection.rtl, textAlign: TextAlign.center, style: arabicTextStyle(t, 36)),
        if (q.ayah != null && (type == 'surah' || (type == 'prophet' && (q.level > 1 || picked != null))))
          _VerseOnly(ayah: q.ayah!, data: data, showRef: picked != null, showTranslation: type == 'surah' || picked != null),
        if (hadithText != null)
          Text(
            hadithText.length > 420 ? '${hadithText.substring(0, 420)} …' : hadithText,
            textDirection: lang == 'ar' ? TextDirection.rtl : null,
            style: tt.bodyMedium,
          ),
        const SizedBox(height: SirajSpace.s),
        ChoiceBlock(
          options: [for (final o in q.options) option(o)],
          correct: q.correct,
          picked: picked,
          arabic: type == 'root',
          onPick: onPick,
        ),
        if (picked != null) ...[
          Text(picked == q.correct ? l.hifzCorrect : l.challengeWrongAgain, style: tt.titleSmall?.copyWith(color: picked == q.correct ? t.primary : t.danger)),
          const SizedBox(height: 4),
          SourceNote('${l.sourceLabel}: $source', icon: Icons.menu_book_outlined),
          if (type == 'hadith' && lang != 'ar' && lang != 'en') ...[const SizedBox(height: 4), SourceNote(l.challengeHadithEnglish, icon: Icons.translate)],
        ],
      ]),
    );
  }
}

class _VerseOnly extends StatelessWidget {
  const _VerseOnly({required this.ayah, required this.data, required this.showRef, this.showTranslation = true});
  final AyahRef ayah;
  final ChallengeData data;
  final bool showRef;
  final bool showTranslation;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(data.arabic[ayah.surah - 1][ayah.ayah - 1], textDirection: TextDirection.rtl, textAlign: TextAlign.right, style: quranTextStyle(t, 22)),
      if (data.translation case final tr? when showTranslation) Text(tr[ayah.surah - 1][ayah.ayah - 1], style: tt.bodySmall),
      if (showRef) Text(ayah.key, style: tt.labelSmall),
    ]);
  }
}
