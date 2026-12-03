import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/features/content/content_models.dart';
import 'package:siraj/features/hifz/hifz_quiz.dart';
import 'package:siraj/features/hifz/hifz_state.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';
import 'package:siraj/features/quran/tools/similar_ayahs.dart';
import 'package:siraj/features/study/audio_studio.dart';
import 'package:siraj/features/study/daily_challenge.dart';
import 'package:siraj/features/study/journey.dart';
import 'package:siraj/features/study/learning_plan.dart';
import 'package:siraj/features/study/morphology.dart';
import 'package:siraj/features/study/study_state.dart';
import 'package:siraj/features/study/tafsir.dart';
import 'package:siraj/features/study/topics.dart';
import 'package:siraj/features/study/word_quiz.dart';

Future<ProviderContainer> _container() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final c = ProviderContainer(overrides: [sharedPrefsProvider.overrideWithValue(prefs)]);
  addTearDown(c.dispose);
  return c;
}

List<List<String>> _table(String raw) => [
      for (final s in jsonDecode(raw) as List) [for (final v in s as List) v as String],
    ];

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late QuranMorphology m;
  late QuranMeta meta;
  late List<List<String>> arabic;
  late List<List<String>> de;
  late Map<String, dynamic> sources;
  final today = DateTime(2026, 12, 3);

  setUpAll(() async {
    m = QuranMorphology.parse(await rootBundle.loadString('assets/quran/morphology.json'));
    meta = QuranMeta.fromJson(jsonDecode(await rootBundle.loadString('assets/quran/meta.json')) as Map<String, dynamic>);
    arabic = _table(await rootBundle.loadString('assets/quran/quran_uthmani.json'));
    de = _table(await rootBundle.loadString('assets/quran/translations/de.json'));
    sources = jsonDecode(await rootBundle.loadString('assets/quran/SOURCES.json')) as Map<String, dynamic>;
  });

  group('morphology (Quranic Arabic Corpus)', () {
    test('asset is the checksummed one and covers every verse', () async {
      final bytes = (await rootBundle.load('assets/quran/morphology.json')).buffer.asUint8List();
      expect(sha256.convert(bytes).toString(), (sources['checksums'] as Map)['morphology.json']);
      expect((sources['morphology'] as Map)['licence'], contains('GNU General Public License'));
      expect(m.words.length, 114);
      for (var s = 1; s <= 114; s++) {
        expect(m.words[s - 1].length, meta.surah(s).ayahCount);
      }
      // Word counts match the verified text except in 9 verses with spacing differences.
      var mismatch = 0;
      for (var s = 0; s < 114; s++) {
        for (var a = 0; a < arabic[s].length; a++) {
          if (arabic[s][a].split(' ').length != m.words[s][a].length) mismatch++;
        }
      }
      expect(mismatch, 9);
    });

    test('112:1 – lemmas and roots as annotated', () {
      final w = m.ayahWords(const AyahRef(112, 1));
      expect([for (final x in w) m.lemmas[x.lemma].root < 0 ? null : m.roots[m.lemmas[x.lemma].root]], ['قول', null, 'أله', 'أحد']);
      expect([for (final x in w) m.lemmas[x.lemma].pos], ['V', 'N', 'N', 'N']);
      expect(m.roots[m.lemmas[w.first.lemma].root], 'قول');
      expect(parseGrammar(m.feats[w.first.feat]).terms, containsAll([GrammarTerm.verb, GrammarTerm.imperative]));
      expect(m.positionsIn(const AyahRef(112, 1), w[2].lemma), [2]);
    });

    test('grammar tags are parsed, not invented', () {
      final g = parseGrammar('V|IMPF|VF:1|3MS|MOOD:IND');
      expect(g.terms, [GrammarTerm.verb, GrammarTerm.imperfect, GrammarTerm.person3, GrammarTerm.masculine, GrammarTerm.singular]);
      expect(g.verbForm, 1);
      final n = parseGrammar('N|ACT_PCPL|VF:10|MP|ACC|DET');
      expect(n.terms, [GrammarTerm.noun, GrammarTerm.activeParticiple, GrammarTerm.masculine, GrammarTerm.plural, GrammarTerm.accusative, GrammarTerm.definite]);
      expect(romanForm(n.verbForm!), 'X');
      expect(parseGrammar('P|P').terms, [GrammarTerm.particle, GrammarTerm.preposition]);
    });

    test('root index: every verse of a root really contains a word of it', () {
      final r = m.rootIndex('صبر');
      final ayahs = m.ayahsOfRoot(r);
      expect(ayahs.length, greaterThan(90));
      expect(ayahs, contains(const AyahRef(2, 153)));
      for (final a in ayahs) {
        expect(m.ayahWords(a).any((w) => m.lemmas[w.lemma].root == r), isTrue);
      }
    });
  });

  group('topic finder', () {
    test('every topic lemma exists in the corpus', () {
      for (final t in ['patience', 'gratitude', 'justice', 'forgiveness', 'fear', 'family', 'mercy', 'repentance', 'trust', 'truthfulness', 'charity', 'remembrance', 'prayer']) {
        final lemmas = topicLemmas(m, t);
        expect(lemmas, isNotEmpty, reason: t);
        final ayahs = topicAyahs(m, t);
        expect(ayahs, isNotEmpty, reason: t);
        for (final (a, ids) in ayahs) {
          for (final id in ids) {
            expect(m.positionsIn(a, id), isNotEmpty);
          }
        }
      }
    });

    test('forgiveness excludes "al-ʿafw" = surplus (2:219); justice excludes "qāsiṭ" = deviators (72:14)', () {
      expect(topicAyahs(m, 'forgiveness').map((x) => x.$1), isNot(contains(const AyahRef(2, 219))));
      expect(topicAyahs(m, 'justice').map((x) => x.$1), isNot(contains(const AyahRef(72, 14))));
      expect(topicAyahs(m, 'patience').map((x) => x.$1), contains(const AyahRef(2, 153)));
    });
  });

  test('word quiz: answers follow the corpus; verse distractors do not contain the word', () {
    final pool = [for (final l in m.studyLemmas.take(40)) l.id];
    final qs = buildWordQuiz(morph: m, pool: pool, translation: de, count: 30, random: Random(3));
    expect(qs.length, 30);
    expect(qs.map((q) => q.kind).toSet(), WordQuestionKind.values.toSet());
    for (final q in qs) {
      switch (q.kind) {
        case WordQuestionKind.root:
          expect(q.options.toSet().length, 4);
          expect(q.options[q.correct], spacedRoot(m.roots[q.lemma.root]));
        case WordQuestionKind.pos:
          expect(q.options[q.correct], q.lemma.pos);
        case WordQuestionKind.verse:
          final has = m.ayahsOfLemma(q.lemma.id).toSet();
          for (final (i, a) in q.optionAyahs.indexed) {
            expect(q.options[i], de[a.surah - 1][a.ayah - 1]);
            expect(has.contains(a), i == q.correct);
          }
      }
    }
    expect(lemmaByKey(m, lemmaKey(m, m.studyLemmas[5]))!.id, m.studyLemmas[5].id);
  });

  group('tafsir', () {
    test('bundled editions are complete, checksummed and verbatim per verse', () async {
      for (final e in tafsirEditions) {
        final raw = await rootBundle.load('assets/tafsir/${e.id}.json');
        final info = (sources['tafsir'] as Map)[e.id] as Map;
        expect(sha256.convert(raw.buffer.asUint8List()).toString(), info['sha256'], reason: e.id);
        expect(info['author'], e.author.contains('Jalal') || e.id.startsWith('mukhtasar') ? isNotEmpty : isNotEmpty);
        final t = [for (final s in jsonDecode(utf8.decode(raw.buffer.asUint8List())) as List) [for (final a in s as List) a as String?]];
        expect(t.length, 114);
        for (var s = 1; s <= 114; s++) {
          expect(t[s - 1].length, meta.surah(s).ayahCount);
        }
        expect(tafsirEntry(t, const AyahRef(1, 1)), isNotNull);
      }
    });

    test('a grouped commentary is found on the first verse of its group', () async {
      final t = [
        for (final s in jsonDecode(await rootBundle.loadString('assets/tafsir/jalalayn_ar.json')) as List) [for (final a in s as List) a as String?],
      ];
      expect(t[1][81], isNull); // 2:82 has no own entry
      final e = tafsirEntry(t, const AyahRef(2, 82))!;
      expect(e.$1, const AyahRef(2, 81));
      expect(e.$2, t[1][80]);
      expect(defaultTafsirSelection('de'), ['mukhtasar_en', 'jalalayn_ar']);
      expect(defaultTafsirSelection('tr'), ['mukhtasar_tr', 'jalalayn_ar']);
    });
  });

  group('surah journeys', () {
    test('sections follow Mushaf pages and cover every verse once', () {
      for (final s in [1, 2, 18, 36, 112]) {
        final secs = journeySections(meta, s);
        expect(secs.first.from, 1);
        expect(secs.last.to, meta.surah(s).ayahCount);
        for (var i = 1; i < secs.length; i++) {
          expect(secs[i].from, secs[i - 1].to + 1);
          expect(secs[i].to - secs[i].from + 1, greaterThanOrEqualTo(3));
          expect(meta.pageOf(AyahRef(s, secs[i].from)), secs[i].page);
        }
      }
      expect(journeySections(meta, 1).length, 1);
      expect(journeySections(meta, 2).length, greaterThan(40));
    });

    test('quiz: translation → its own Arabic verse; next verse → the real next one', () {
      for (final sec in journeySections(meta, 2).take(5)) {
        final qs = buildJourneyQuiz(meta: meta, arabic: arabic, section: sec, random: Random(1));
        expect(qs, isNotEmpty);
        for (final q in qs) {
          expect(q.options.length, 4);
          expect(q.options[q.correct], q.byTranslation ? q.ayah : AyahRef(q.ayah.surah, q.ayah.ayah + 1));
        }
      }
      // A 3-verse surah still gets questions (distractors from neighbours).
      expect(buildJourneyQuiz(meta: meta, arabic: arabic, section: journeySections(meta, 108).single, random: Random(2)), isNotEmpty);
    });

    test('key words come from the verses themselves', () {
      final ayahs = [for (var a = 1; a <= 110; a++) AyahRef(18, a)];
      final ids = keyLemmas(m, ayahs);
      expect(ids, isNotEmpty);
      for (final id in ids) {
        expect(ayahs.any((a) => m.positionsIn(a, id).isNotEmpty), isTrue);
      }
    });

    test('progress and private notes survive JSON', () async {
      final c = await _container();
      final ctl = c.read(journeysProvider.notifier);
      await ctl.setDone(18, 0, true);
      await ctl.setNote(18, 0, '  Höhle  ');
      await ctl.setNote(18, 1, '   ');
      final back = JourneyProgress.fromJson(jsonDecode(jsonEncode(c.read(journeysProvider)[18]!.toJson())));
      expect(back.done, {0});
      expect(back.notes, {0: 'Höhle'});
      await ctl.reset(18);
      expect(c.read(journeysProvider), isEmpty);
    });
  });

  test('hifz exam: verse start/end are verbatim parts; order uses consecutive verses', () {
    final qs = buildHifzQuiz(
      arabic: arabic,
      meta: meta,
      ranges: const [HifzRange(2, 1, 40)],
      count: 40,
      random: Random(5),
      kinds: const [HifzQuestionKind.verseStart, HifzQuestionKind.verseEnd, HifzQuestionKind.order],
    );
    expect(qs.map((q) => q.kind).toSet().length, 3);
    for (final q in qs) {
      final text = arabic[q.ayah.surah - 1][q.ayah.ayah - 1];
      switch (q.kind) {
        case HifzQuestionKind.verseStart:
          expect(text.endsWith(q.prompt!), isTrue);
          expect(text.startsWith(q.options[q.correct]), isTrue);
          expect(q.options.toSet().length, 4);
        case HifzQuestionKind.verseEnd:
          expect(text.startsWith(q.prompt!), isTrue);
          expect(text.endsWith(q.options[q.correct]), isTrue);
          expect(q.options.toSet().length, 4);
        case HifzQuestionKind.order:
          final sorted = [...q.optionRefs]..sort();
          expect(sorted, [for (var i = 0; i < 4; i++) AyahRef(2, q.ayah.ayah + i)]);
          expect(q.optionRefs, isNot(sorted));
          for (final (i, r) in q.optionRefs.indexed) {
            expect(q.options[i], arabic[1][r.ayah - 1]);
          }
        default:
          fail('unexpected kind');
      }
    }
  });

  group('daily challenge', () {
    late ChallengeData data;
    setUpAll(() async {
      final lib = ContentLibrary.fromJson(
        duas: jsonDecode(await rootBundle.loadString('assets/content/duas.json')) as Map<String, dynamic>,
        hadith: jsonDecode(await rootBundle.loadString('assets/content/hadith.json')) as Map<String, dynamic>,
        lessons: jsonDecode(await rootBundle.loadString('assets/content/lessons.json')) as List,
        nawawi: jsonDecode(await rootBundle.loadString('assets/content/nawawi.json')) as List,
        prophets: jsonDecode(await rootBundle.loadString('assets/content/prophets.json')) as List,
      );
      data = ChallengeData(meta: meta, arabic: arabic, lib: lib, morph: m, translation: de);
    });

    test('every question type answers from the data', () {
      final rnd = Random(9);
      for (var i = 0; i < 200; i++) {
        final cat = ChallengeCategory.values[i % 4];
        final level = 1 + i % 3;
        final spec = newSpec(cat, data, level, rnd)!;
        final q = buildChallengeQuestion(spec, data, level, Random(i));
        expect(q, isNotNull, reason: spec.id);
        q!;
        expect(q.options.toSet().length, q.options.length);
        final right = q.options[q.correct];
        switch (spec.type) {
          case 'surah':
            expect(right, '${AyahRef.parse(spec.arg)!.surah}');
          case 'count':
            expect(right, '${meta.surah(int.parse(spec.arg)).ayahCount}');
          case 'rev':
            expect(right, meta.surah(int.parse(spec.arg)).revelation);
          case 'prophet':
            final p = data.lib.prophets.firstWhere((x) => x.id == spec.arg);
            expect(right, p.name);
            expect(q.ayah, AyahRef(p.surah, p.ayah));
            // No other offered prophet is named in the verse.
            final verse = normalizeArabicWord(arabic[p.surah - 1][p.ayah - 1].replaceAll(' ', ''));
            for (final o in q.options.where((o) => o != right)) {
              expect(verse.contains(normalizeArabicWord(data.lib.prophets.firstWhere((x) => x.name == o).ar)), isFalse);
            }
          case 'hadith':
            expect(right, data.lib.hadith[spec.arg]!.collection);
            expect(q.text, data.lib.hadith[spec.arg]!.en);
          case 'root':
            final l = lemmaByKey(m, spec.arg)!;
            expect(right, spacedRoot(m.roots[l.root]));
        }
      }
    });

    test('daily set is stable for a day; mistakes come back first and leave when answered right; level adapts', () async {
      final c = await _container();
      final ctl = c.read(challengeProvider.notifier);
      await ctl.ensureToday(data, today);
      final first = c.read(challengeProvider).today;
      expect(first.length, challengeSize);
      expect(pickDailySpecs(const ChallengeState(), data, today), first);
      await ctl.ensureToday(data, today); // no change on the same day
      expect(c.read(challengeProvider).today, first);

      await ctl.answer(0, false, today);
      await ctl.answer(0, true, today); // ignored: already answered
      expect(c.read(challengeProvider).retry, [first[0]]);
      expect(c.read(challengeProvider).history[dayKey(today)], (0, 1));

      final tomorrow = today.add(const Duration(days: 1));
      await ctl.ensureToday(data, tomorrow);
      expect(c.read(challengeProvider).today.first, first[0]);
      await ctl.answer(0, true, tomorrow);
      expect(c.read(challengeProvider).retry, isEmpty);

      // Level: three right answers in a row in one category.
      var s = const ChallengeState();
      final quran = [const ChallengeSpec('count', '1'), const ChallengeSpec('count', '2'), const ChallengeSpec('count', '3')];
      final c2 = await _container();
      await c2.read(challengeProvider.notifier).ensureToday(data, today);
      // Replace the set by a known one via JSON to keep the test deterministic.
      s = ChallengeState.fromJson({...c2.read(challengeProvider).toJson(), 'today': [for (final q in quran) q.toJson()]});
      await writeJson(c2.read(sharedPrefsProvider), PrefKeys.challenge, s.toJson());
      c2.invalidate(challengeProvider);
      for (var i = 0; i < 3; i++) {
        await c2.read(challengeProvider.notifier).answer(i, true, today);
      }
      expect(c2.read(challengeProvider).level(ChallengeCategory.quran), 2);
      final back = ChallengeState.fromJson(jsonDecode(jsonEncode(c2.read(challengeProvider).toJson())) as Map<String, dynamic>);
      expect(back.level(ChallengeCategory.quran), 2);
      expect(back.answers.length, 3);
    });
  });

  group('adaptive plan', () {
    test('forgotten before overdue before due; cut to the daily target', () {
      final forgotten = HifzCard(due: today).review(Recall.again, today);
      final decks = {
        PlanArea.hifz: {'2:1': HifzCard(due: today), '2:2': forgotten},
        PlanArea.words: {'w|x': HifzCard(due: today.subtract(const Duration(days: 4)), reps: 2, interval: 3), 'later|y': HifzCard(due: today.add(const Duration(days: 2)))},
        PlanArea.duas: {'d1': HifzCard(due: today.subtract(const Duration(days: 1)), reps: 1, interval: 1)},
      };
      final plan = planRevision(decks: decks, today: today, capacity: 10);
      expect([for (final p in plan) p.key], ['2:2', 'w|x', 'd1', '2:1']);
      expect(plan.first.tier, PlanTier.forgotten);
      expect(planRevision(decks: decks, today: today, capacity: 2).map((p) => p.key), ['2:2', 'w|x']);
      expect(weakCounts({PlanArea.hifz: {'a': HifzCard(due: DateTime(2026), lapses: 2)}})[PlanArea.hifz], 1);
    });

    test('new words per day follow recent results', () async {
      expect(adaptiveNewPerDay(null), 5);
      expect(adaptiveNewPerDay(0.5), 3);
      expect(adaptiveNewPerDay(0.8), 5);
      expect(adaptiveNewPerDay(0.95), 10);
      final c = await _container();
      final log = c.read(studyLogProvider.notifier);
      for (var i = 0; i < 12; i++) {
        await log.record(StudyArea.words, wrong: i < 3, today: today);
      }
      await log.record(StudyArea.hifz, wrong: true, today: today.subtract(const Duration(days: 30)));
      expect(c.read(studyLogProvider).successRate(today), 0.75);
      expect(c.read(studyLogProvider).successRate(today, area: StudyArea.hifz), isNull);
      expect(c.read(studyLogProvider).totals(today, n: 60), (13, 4));
      final back = StudyLog.fromJson(jsonDecode(jsonEncode(c.read(studyLogProvider).toJson())) as Map<String, dynamic>);
      expect(back.totals(today), (12, 3));
    });

    test('hifz reviews are logged for the plan', () async {
      final c = await _container();
      await c.read(hifzProvider.notifier).addRange(const HifzRange(112, 1, 4), today);
      await c.read(hifzProvider.notifier).review(const AyahRef(112, 1), Recall.again, today);
      expect(c.read(studyLogProvider).totals(today), (1, 1));
    });

    test('word deck: add is idempotent, due order puts the most overdue first', () async {
      final c = await _container();
      final d = c.read(wordDeckProvider.notifier);
      await d.add('a|r', today);
      await d.add('a|r', today.add(const Duration(days: 5)));
      await d.add('b|r', today.subtract(const Duration(days: 3)));
      expect(dueKeys(c.read(wordDeckProvider), today), ['b|r', 'a|r']);
      await d.review('b|r', Recall.good, today);
      expect(dueKeys(c.read(wordDeckProvider), today), ['a|r']);
      expect(readJson(c.read(sharedPrefsProvider), PrefKeys.wordDeck)!.keys, containsAll(['a|r', 'b|r']));
    });
  });

  test('audio studio: marks and recordings survive JSON; invalid entries dropped', () async {
    final c = await _container();
    final ctl = c.read(studioProvider.notifier);
    await ctl.addMark(const AudioMark(2, 255, 257, repeat: 5, cycles: 2));
    await ctl.addMark(const AudioMark(2, 255, 257, repeat: 3)); // replaces same range
    await ctl.addRecording(Recording('/tmp/x.m4a', 2, 255, 257, DateTime(2026, 12, 3, 20)));
    c.invalidate(studioProvider);
    final s = c.read(studioProvider);
    expect(s.marks.single.repeat, 3);
    expect(s.recordings.single.path, '/tmp/x.m4a');
    expect(AudioMark.fromJson({'s': 2, 'f': 9, 't': 3}), isNull);
    expect(AudioMark.fromJson({'s': 200, 'f': 1, 't': 3}), isNull);
    await ctl.removeMark(s.marks.single);
    await ctl.removeRecording(s.recordings.single);
    expect(c.read(studioProvider).marks, isEmpty);
    expect(c.read(studioProvider).recordings, isEmpty);
  });
}
