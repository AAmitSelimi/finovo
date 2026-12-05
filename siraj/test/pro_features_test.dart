import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/core/clock.dart';
import 'package:siraj/core/design/siraj_theme.dart';
import 'package:siraj/core/design/siraj_tokens.dart';
import 'package:siraj/core/router/app_router.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/features/calendar/hijri.dart';
import 'package:siraj/features/hifz/hifz_state.dart';
import 'package:siraj/features/pro/audio_hifz.dart';
import 'package:siraj/features/pro/hifz_map.dart';
import 'package:siraj/features/pro/hifz_planner.dart';
import 'package:siraj/features/pro/memory_palace.dart';
import 'package:siraj/features/pro/mutashabihat_trainer.dart';
import 'package:siraj/features/pro/page_memory.dart';
import 'package:siraj/features/pro/pro_entitlement.dart';
import 'package:siraj/features/pro/pro_screen.dart';
import 'package:siraj/features/pro/root_network.dart';
import 'package:siraj/features/pro/time_capsule.dart';
import 'package:siraj/features/pro/weekly_verse.dart';
import 'package:siraj/features/pro/word_coverage.dart';
import 'package:siraj/features/quran/audio/quran_audio.dart';
import 'package:siraj/features/quran/data/quran_repository.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';
import 'package:siraj/features/quran/tools/similar_ayahs.dart';
import 'package:siraj/features/ramadan/ramadan_logic.dart';
import 'package:siraj/features/study/morphology.dart';
import 'package:siraj/features/study/word_quiz.dart';
import 'package:siraj/l10n/app_localizations.dart';

Object? _json(String p) => jsonDecode(File(p).readAsStringSync());
List<List<String>> _table(String p) => [for (final s in _json(p)! as List) [for (final v in s as List) v as String]];

final _meta = QuranMeta.fromJson(_json('assets/quran/meta.json')! as Map<String, dynamic>);
final _arabic = _table('assets/quran/quran_uthmani.json');
final similar = {
  for (final e in (_json('assets/quran/similar.json')! as Map<String, dynamic>).entries)
    e.key: [for (final k in e.value as List) AyahRef.parse(k as String)!],
};
final morph = QuranMorphology.parse(File('assets/quran/morphology.json').readAsStringSync());

/// Loads the Quran assets from disk (no isolates inside the widget test zone).
class _Repo extends QuranRepository {
  _Repo() : super(rootBundle);
  @override
  Future<QuranMeta> meta() async => _meta;
  @override
  Future<List<List<String>>> arabic() async => _arabic;
  @override
  Future<List<List<String>>> translation(String lang) async => _table('assets/quran/translations/$lang.json');
  @override
  Future<Map<String, dynamic>> similar() async => _json('assets/quran/similar.json')! as Map<String, dynamic>;
  @override
  Future<String> morphologyJson() async => File('assets/quran/morphology.json').readAsStringSync();
  @override
  Future<T> decode<T>(T Function(String) parse, String raw) async => parse(raw);
}

final today = DateTime(2026, 12, 5, 10);

Future<SharedPreferences> freshPrefs([Map<String, Object> v = const {}]) async {
  SharedPreferences.resetStatic();
  SharedPreferences.setMockInitialValues(v);
  return SharedPreferences.getInstance();
}

ProviderContainer container(SharedPreferences p, {DateTime? now}) {
  final c = ProviderContainer(overrides: [
    sharedPrefsProvider.overrideWithValue(p),
    clockProvider.overrideWithValue(() => now ?? today),
  ]);
  addTearDown(c.dispose);
  return c;
}

QuranMeta get meta => _meta;
List<List<String>> get arabic => _arabic;

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting();
  });

  group('Seiten-Gedächtnis', () {
    test('juz ayahs and page facts come from the verified metadata', () {
      final j30 = juzAyahs(meta, 30);
      expect(j30.first, const AyahRef(78, 1));
      expect(j30.last, const AyahRef(114, 6));
      expect(j30.length, 564);
      expect(juzAyahs(meta, 1).first, const AyahRef(1, 1));
      expect(meta.pageOf(const AyahRef(2, 255)), 42);
      expect(isRightPage(1), isTrue); // al-Fatiha on the right of the opening spread
      expect(isRightPage(2), isFalse);
    });

    test('questions always offer the true answer among neighbouring pages', () {
      final rnd = Random(1);
      final pool = juzAyahs(meta, 2);
      for (var i = 0; i < 200; i++) {
        final kind = PageQuestionKind.values[i % 3];
        final q = buildPageQuestion(meta, pool, kind, rnd);
        switch (kind) {
          case PageQuestionKind.page:
            expect(q.pages[q.correct], meta.pageOf(q.ayah!));
            expect(q.pages.toSet().length, 4);
            expect(q.pages.every((p) => (p - meta.pageOf(q.ayah!)).abs() <= 3), isTrue);
          case PageQuestionKind.side:
            expect(q.correct, meta.pageOf(q.ayah!).isOdd ? 0 : 1);
          case PageQuestionKind.start:
            expect(q.starts[q.correct], meta.pageStarts[q.page! - 1]);
            expect(q.starts.toSet().length, 4);
        }
      }
    });

    test('verse openings are verbatim words of the verse', () {
      final v = arabic[1][254];
      final o = verseOpening(v);
      expect(o.endsWith(' …'), isTrue);
      expect(v.startsWith(o.substring(0, o.length - 2)), isTrue);
      expect(verseOpening(arabic[111][0], 50), arabic[111][0]);
    });
  });

  group('Verwechslungs-Trainer', () {
    test('every pair once, in order, only with real differences', () {
      final pairs = similarPairs(similar, arabic);
      expect(pairs, isNotEmpty);
      expect(pairs.map((p) => p.key).toSet().length, pairs.length);
      for (final p in pairs) {
        expect(p.a.compareTo(p.b), lessThan(0));
        final d = diffWords(arabic[p.a.surah - 1][p.a.ayah - 1], arabic[p.b.surah - 1][p.b.ayah - 1]);
        expect(d.any((w) => w.differs), isTrue);
        // The marked text joins back to the original verse.
        expect(d.map((w) => w.text).join(' '), arabic[p.a.surah - 1][p.a.ayah - 1]);
      }
      expect(pairs.any((p) => p.key == '2:48|2:123'), isTrue);
      final onlyBaqarah = similarPairs(similar, arabic, keep: (r) => r.surah == 2);
      expect(onlyBaqarah.every((p) => p.a.surah == 2 || p.b.surah == 2), isTrue);
      expect(onlyBaqarah.length, lessThan(pairs.length));
      expect(SimilarPair.parse('2:48|2:123')!.b, const AyahRef(2, 123));
    });

    test('mixed-up pairs are kept for review on this device', () async {
      final p = await freshPrefs();
      final c = container(p);
      await c.read(confusionDeckProvider.notifier).add('2:48|2:123', today);
      expect(c.read(confusionDeckProvider).keys, ['2:48|2:123']);
      expect(p.getString(PrefKeys.proConfusions), contains('2:48|2:123'));
    });
  });

  group('Kopfhörer-Hifz / Tages-Revision', () {
    test('stepwise playback pauses on every new ayah, normal playback never', () {
      expect(pauseOnIndexChange(stepwise: true, previous: 0, next: 1), isTrue);
      expect(pauseOnIndexChange(stepwise: true, previous: 3, next: 2), isTrue);
      expect(pauseOnIndexChange(stepwise: true, previous: 2, next: 2), isFalse);
      expect(pauseOnIndexChange(stepwise: false, previous: 0, next: 1), isFalse);
    });

    test('the verse before the range is the cue; ranges from verse 1 have none', () {
      expect(headsetPlaylist(const HifzRange(67, 3, 5)), [(67, 2), (67, 3), (67, 4), (67, 5)]);
      expect(headsetPlaylist(const HifzRange(1, 1, 3)), [(1, 1), (1, 2), (1, 3)]);
    });

    test('daily revision plays the due ayahs in mushaf order', () {
      final d = DateTime(2026, 12, 5);
      final h = HifzState(ranges: const [HifzRange(112, 1, 4)], cards: {
        '112:3': HifzCard(due: d),
        '112:1': HifzCard(due: d.subtract(const Duration(days: 2))),
        '112:2': HifzCard(due: d.add(const Duration(days: 3))),
      });
      expect(revisionPlaylist(h, d), [(112, 1), (112, 3)]);
    });
  });

  group('Gedächtnis-Palast', () {
    test('stations need a place, a valid range and no overlap', () {
      const s = [PalaceStation(1, 5, 'Tür')];
      expect(validateStation(7, s, 6, 7, 'Flur'), isNull);
      expect(validateStation(7, s, 5, 6, 'Flur'), StationError.overlap);
      expect(validateStation(7, s, 6, 9, 'Flur'), StationError.range);
      expect(validateStation(7, s, 4, 2, 'Flur'), StationError.range);
      expect(validateStation(7, s, 6, 7, '  '), StationError.empty);
    });

    test('stations are saved sorted per surah and can be removed', () async {
      final p = await freshPrefs();
      final c = container(p);
      final n = c.read(palaceProvider.notifier);
      await n.add(67, const PalaceStation(6, 10, 'Küche'));
      await n.add(67, const PalaceStation(1, 5, 'Haustür'));
      expect([for (final s in c.read(palaceProvider)[67]!) s.place], ['Haustür', 'Küche']);
      final c2 = container(p);
      expect(c2.read(palaceProvider)[67]!.length, 2);
      await c2.read(palaceProvider.notifier).remove(67, const PalaceStation(1, 5, 'Haustür'));
      expect([for (final s in c2.read(palaceProvider)[67]!) s.place], ['Küche']);
    });
  });

  group('Ein Vers – sieben Tage', () {
    test('week starts on Monday; one step opens per day', () {
      final mon = weekStart(DateTime(2026, 12, 5)); // Saturday
      expect(mon, DateTime(2026, 11, 30));
      final v = WeeklyVerse(week: mon, ayah: const AyahRef(2, 255));
      expect(v.openSteps(DateTime(2026, 11, 30, 23)), 1);
      expect(v.openSteps(DateTime(2026, 12, 5)), 6);
      expect(v.openSteps(DateTime(2026, 12, 6)), 7);
      expect(v.openSteps(DateTime(2026, 12, 20)), 7);
      // The suggestion is one of the curated verses and stays the same all week.
      expect(ayahOfTheDayRefs, contains(weeklySuggestion(mon)));
    });

    test('progress is kept for the week and starts fresh the next week', () async {
      final p = await freshPrefs();
      var c = container(p);
      expect(c.read(weeklyVerseProvider).ayah, weeklySuggestion(DateTime(2026, 11, 30)));
      await c.read(weeklyVerseProvider.notifier).setAyah(const AyahRef(94, 5));
      await c.read(weeklyVerseProvider.notifier).toggleStep(0);
      await c.read(weeklyVerseProvider.notifier).setReflection('  mein Gedanke ');
      c = container(p, now: DateTime(2026, 12, 6));
      final v = c.read(weeklyVerseProvider);
      expect(v.ayah, const AyahRef(94, 5));
      expect(v.done, {0});
      expect(v.reflection, 'mein Gedanke');
      c = container(p, now: DateTime(2026, 12, 7));
      expect(c.read(weeklyVerseProvider).done, isEmpty);
      expect(c.read(weeklyVerseProvider).week, DateTime(2026, 12, 7));
    });
  });

  group('Ramadan-Zeitkapsel', () {
    test('a letter opens on 1 Ramadan of the next Ramadan', () {
      final open = capsuleOpeningDate(DateTime(2026, 12, 5));
      final h = toHijri(open);
      expect((h.month, h.day), (9, 1));
      expect(open.isAfter(DateTime(2026, 12, 5)), isTrue);
      // Written during Ramadan: not this one, the following year's.
      final r = ramadanFor(DateTime(2026, 12, 5));
      final during = capsuleOpeningDate(r.days[10]);
      expect(toHijri(during).year, r.hijriYear + 1);
      expect((toHijri(during).month, toHijri(during).day), (9, 1));
    });

    test('sealed letters stay closed until the date', () async {
      final p = await freshPrefs();
      final c = container(p);
      final cap = (await c.read(capsuleProvider.notifier).seal('  Lieber Ich  '))!;
      expect(cap.text, 'Lieber Ich');
      expect(cap.isOpen(today), isFalse);
      expect(cap.isOpen(cap.opens), isTrue);
      expect(await c.read(capsuleProvider.notifier).seal('   '), isNull);
      expect(container(p).read(capsuleProvider).single.opens, cap.opens);
    });
  });

  group('Wurzel-Netz', () {
    test('links are other roots sharing verses, strongest first', () {
      final sabr = findRoot(morph, 'ص ب ر');
      expect(sabr, 801);
      expect(findRoot(morph, 'xyz'), -1);
      final net = buildRootNetwork(morph, sabr);
      expect(net.verses, morph.ayahsOfRoot(sabr).length);
      expect(net.links.length, lessThanOrEqualTo(8));
      expect(net.links.every((k) => k.root != sabr && k.shared >= 2), isTrue);
      for (var i = 1; i < net.links.length; i++) {
        expect(net.links[i - 1].score, greaterThanOrEqualTo(net.links[i].score));
      }
      // Shared counts are real: check one link against the verses directly.
      final k = net.links.first;
      final other = morph.ayahsOfRoot(k.root).toSet();
      expect(morph.ayahsOfRoot(sabr).where(other.contains).length, k.shared);
      expect(net.lemmas.fold<int>(0, (a, x) => a + x.$2), greaterThanOrEqualTo(net.verses));
    });
  });

  group('Hifz-Karte', () {
    test('pages cover every ayah exactly once', () {
      final pages = pageAyahs(meta);
      expect(pages.length, 604);
      expect(pages.fold<int>(0, (a, p) => a + p.length), 6236);
      expect(pages.first, [for (var a = 1; a <= 7; a++) AyahRef(1, a)]);
      expect(pages.last.first, const AyahRef(112, 1));
      expect(pages.last.last, const AyahRef(114, 6));
    });

    test('page status follows the plan and the strong cards', () {
      final d = DateTime(2026, 12, 5);
      final h = HifzState(ranges: const [HifzRange(1, 1, 7), HifzRange(2, 1, 3)], cards: {
        for (var a = 1; a <= 7; a++) '1:$a': HifzCard(due: d, interval: 30),
        for (var a = 1; a <= 3; a++) '2:$a': HifzCard(due: d),
      });
      final info = hifzPages(meta, h);
      expect(info[0].status, PageHifz.strong);
      expect(info[1].status, PageHifz.partly); // page 2 is 2:1–5
      expect(info[1].inPlan, 3);
      expect(info[2].status, PageHifz.none);
      final h2 = HifzState(ranges: const [HifzRange(1, 1, 7)], cards: {'1:1': HifzCard(due: d, interval: 30)});
      expect(hifzPages(meta, h2)[0].status, PageHifz.learning);
    });
  });

  group('Hifz-Planer', () {
    test('forecast counts overdue revisions today and ignores later ones', () {
      final d = DateTime(2026, 12, 5);
      final h = HifzState(cards: {
        '1:1': HifzCard(due: d.subtract(const Duration(days: 4))),
        '1:2': HifzCard(due: d),
        '1:3': HifzCard(due: DateTime(2026, 12, 7)),
        '1:4': HifzCard(due: DateTime(2027, 3, 1)),
      });
      final f = reviewForecast(h, DateTime(2026, 12, 5, 18), 30);
      expect(f.length, 30);
      expect(f[0], 2);
      expect(f[2], 1);
      expect(f.fold<int>(0, (a, b) => a + b), 3);
    });

    test('remaining verses, finish date and pace', () {
      const h = HifzState(ranges: [HifzRange(67, 1, 10)]);
      expect(remainingAyahs(meta, h, 67), 20);
      expect(remainingAyahs(meta, h, 0), 6226);
      final d = DateTime(2026, 12, 5);
      expect(finishDate(20, 3, d), DateTime(2026, 12, 11)); // 7 days
      expect(finishDate(0, 3, d), isNull);
      expect(perDayFor(20, d, DateTime(2026, 12, 14)), 2); // 10 days
      expect(perDayFor(0, d, DateTime(2026, 12, 14)), 0);
    });

    test('the goal is kept on this device', () async {
      final p = await freshPrefs();
      await container(p).read(hifzGoalProvider.notifier).set(const HifzGoal(scope: 18, perDay: 5));
      final g = container(p).read(hifzGoalProvider);
      expect((g.scope, g.perDay), (18, 5));
    });
  });

  group('Wortschatz-Abdeckung', () {
    test('coverage counts occurrences of the words in the deck', () {
      final empty = wordCoverage(morph, const {});
      expect(empty.learning, 0);
      expect(empty.total, morph.lemmaCount.fold<int>(0, (a, b) => a + b));
      expect(empty.contentTotal, lessThan(empty.total));
      final top = morph.studyLemmas.first;
      final d = DateTime(2026, 12, 5);
      final c = wordCoverage(morph, {lemmaKey(morph, top): HifzCard(due: d, interval: 30)});
      expect(c.learning, morph.lemmaCount[top.id]);
      expect(c.strong, morph.lemmaCount[top.id]);
      final next = bestNextWords(morph, {lemmaKey(morph, top): HifzCard(due: d)});
      expect(next.length, 10);
      expect(next.contains(top), isFalse);
      expect(next.first, morph.studyLemmas[1]);
    });

    test('milestones grow with the share', () {
      final a = wordsNeededFor(morph, 0.5), b = wordsNeededFor(morph, 0.75), c = wordsNeededFor(morph, 0.9);
      expect(a, greaterThan(0));
      expect(a, lessThan(b));
      expect(b, lessThan(c));
      expect(c, lessThanOrEqualTo(morph.studyLemmas.length));
    });
  });

  group('screens', () {
    Future<void> flush(WidgetTester tester) async {
      for (var i = 0; i < 10; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    Future<void> pump(WidgetTester tester, String route, {required bool pro, Map<String, Object> prefs = const {}}) async {
      tester.view.physicalSize = const Size(412 * 2, 915 * 2);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      final p = await freshPrefs(prefs);
      final router = GoRouter(initialLocation: route, routes: [
        GoRoute(path: Routes.pro, builder: (_, _) => const ProScreen()),
        GoRoute(path: Routes.proPageMemory, builder: (_, _) => PageMemoryScreen(random: Random(3))),
        GoRoute(path: Routes.proMutashabihat, builder: (_, _) => MutashabihatScreen(random: Random(3))),
        GoRoute(path: Routes.proHeadset, builder: (_, _) => const AudioHifzScreen(daily: false)),
        GoRoute(path: Routes.proRevisionAudio, builder: (_, _) => const AudioHifzScreen(daily: true)),
        GoRoute(path: Routes.proPalace, builder: (_, _) => const MemoryPalaceScreen()),
        GoRoute(path: Routes.proWeekly, builder: (_, _) => const WeeklyVerseScreen()),
        GoRoute(path: Routes.proCapsule, builder: (_, _) => const TimeCapsuleScreen()),
        GoRoute(path: Routes.proRootNetwork, builder: (_, _) => const RootNetworkScreen()),
        GoRoute(path: Routes.proHifzMap, builder: (_, _) => const HifzMapScreen()),
        GoRoute(path: Routes.proPlanner, builder: (_, _) => const HifzPlannerScreen()),
        GoRoute(path: Routes.proCoverage, builder: (_, _) => const WordCoverageScreen()),
        GoRoute(path: Routes.hifz, builder: (_, _) => const Scaffold(body: Text('HIFZ'))),
      ]);
      final List<Override> o = [
        sharedPrefsProvider.overrideWithValue(p),
        clockProvider.overrideWithValue(() => today),
        isProProvider.overrideWithValue(pro),
        quranRepositoryProvider.overrideWithValue(_Repo()),
      ];
      await tester.pumpWidget(ProviderScope(
        overrides: o,
        child: MaterialApp.router(
          theme: buildSirajTheme(SirajTokens.of(SirajThemeId.natural)),
          locale: const Locale('de'),
          supportedLocales: const [Locale('de')],
          localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
          routerConfig: router,
        ),
      ));
      await flush(tester);
    }

    final de = lookupAppLocalizations(const Locale('de'));
    final routes = {
      Routes.proPageMemory: de.pageMemSource604,
      Routes.proMutashabihat: de.mutaStartDrill,
      Routes.proHeadset: de.audioHifzNoRanges,
      Routes.proRevisionAudio: de.audioHifzNoRanges,
      Routes.proPalace: de.palaceEmpty,
      Routes.proWeekly: de.weeklyDayTitle(1, de.weeklyStep1),
      Routes.proCapsule: de.capsuleSeal,
      Routes.proRootNetwork: de.rootNetFrequent,
      Routes.proHifzMap: de.hifzMapPartly,
      Routes.proPlanner: de.plannerGoal,
      Routes.proCoverage: de.coverageMilestones,
    };

    testWidgets('every Pro feature is listed in the Pro menu', (tester) async {
      await pump(tester, Routes.pro, pro: true);
      for (final f in proFeatures(de)) {
        await tester.scrollUntilVisible(find.text(f.title), 200, scrollable: find.byType(Scrollable).first);
        expect(find.text(f.title), findsOneWidget);
      }
      expect(proFeatures(de).length, 12);
    });

    for (final e in routes.entries) {
      testWidgets('${e.key}: locked without Pro, works with Pro', (tester) async {
        await pump(tester, e.key, pro: false);
        expect(find.text(de.proLocked), findsOneWidget);
        expect(find.text(e.value), findsNothing);
        await pump(tester, e.key, pro: true);
        expect(find.text(de.proLocked), findsNothing);
        expect(find.textContaining(e.value), findsWidgets);
      });
    }

    testWidgets('page memory: answering shows the right page and counts the round', (tester) async {
      await pump(tester, Routes.proPageMemory, pro: true);
      final opt = find.byType(OutlinedButton).first;
      await tester.ensureVisible(opt);
      await tester.tap(opt);
      await tester.pump();
      expect(find.text(de.next), findsOneWidget);
      expect(find.textContaining(de.pageN(1).split(' ').first), findsWidgets);
    });

    testWidgets('mutashabihat drill: answering shows the marked differences', (tester) async {
      await pump(tester, Routes.proMutashabihat, pro: true);
      await tester.tap(find.text(de.mutaStartDrill));
      await flush(tester);
      expect(find.text(de.mutaWhich), findsOneWidget);
      final opts = find.descendant(of: find.byType(Column), matching: find.byType(OutlinedButton));
      await tester.ensureVisible(opts.first);
      await tester.tap(opts.first);
      await flush(tester);
      expect(find.text(de.mutaCompare), findsOneWidget);
    });

    testWidgets('memory palace: add a station and walk through it', (tester) async {
      await pump(tester, Routes.proPalace, pro: true);
      await tester.tap(find.text(de.palaceAdd));
      await tester.pumpAndSettle();
      final fields = find.byType(TextField);
      await tester.enterText(fields.at(0), '1');
      await tester.enterText(fields.at(1), '3');
      await tester.enterText(fields.at(2), 'Haustür');
      await tester.tap(find.text(de.save));
      await tester.pumpAndSettle();
      expect(find.text('Haustür'), findsOneWidget);
      await tester.tap(find.text(de.palaceWalk));
      await tester.pumpAndSettle();
      expect(find.text(de.palaceRecall), findsOneWidget);
      await tester.tap(find.text(de.palaceReveal));
      await flush(tester);
      expect(find.text(de.palaceRange(1, 1, 3)), findsOneWidget);
    });

    testWidgets('time capsule: sealing hides the letter', (tester) async {
      await pump(tester, Routes.proCapsule, pro: true);
      await tester.enterText(find.byType(TextField), 'Mein Brief');
      await tester.tap(find.text(de.capsuleSeal));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, de.capsuleSeal).last);
      await tester.pumpAndSettle();
      expect(find.text('Mein Brief'), findsNothing);
      expect(find.textContaining(de.capsuleSealed('').trim().split(' ').first), findsWidgets);
    });

    testWidgets('headset hifz offers the user\'s hifz ranges', (tester) async {
      await pump(tester, Routes.proHeadset, pro: true, prefs: {
        PrefKeys.hifz: jsonEncode(const HifzState(ranges: [HifzRange(67, 1, 5)]).toJson()),
      });
      expect(find.textContaining('Al-Mulk 67:1–5'), findsOneWidget);
      expect(find.text(de.headsetStart), findsOneWidget);
    });

    testWidgets('coverage: adding the suggested words fills the vocabulary', (tester) async {
      await pump(tester, Routes.proCoverage, pro: true);
      expect(find.text(de.coverageDeck(0)), findsOneWidget);
      final add = find.text(de.coverageAddAll(10));
      await tester.scrollUntilVisible(add, 300, scrollable: find.byType(Scrollable).first);
      await tester.ensureVisible(add);
      await tester.pumpAndSettle();
      await tester.tap(add);
      await flush(tester);
      await tester.scrollUntilVisible(find.text(de.coverageDeck(10)), -300, scrollable: find.byType(Scrollable).first);
      expect(find.text(de.coverageDeck(10)), findsOneWidget);
    });

    testWidgets('hifz map: tapping a page shows its details', (tester) async {
      await pump(tester, Routes.proHifzMap, pro: true, prefs: {
        PrefKeys.hifz: jsonEncode(const HifzState(ranges: [HifzRange(1, 1, 7)]).toJson()),
      });
      expect(find.text(de.hifzMapPages(1, 604)), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('page1')));
      await tester.pump();
      await tester.scrollUntilVisible(find.text(de.hifzMapPageLine(7, 7, 0)), 400, scrollable: find.byType(Scrollable).first);
      expect(find.text(de.hifzMapPageLine(7, 7, 0)), findsOneWidget);
    });

    testWidgets('root network: tapping a root opens its network', (tester) async {
      await pump(tester, Routes.proRootNetwork, pro: true);
      await tester.tap(find.byType(ActionChip).first);
      await flush(tester);
      expect(find.textContaining(de.rootNetVerses(2).split(' ').first), findsWidgets);
      expect(find.text(de.rootNetWords), findsOneWidget);
    });
  });
}
