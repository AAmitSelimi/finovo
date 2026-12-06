import 'dart:convert';

import 'package:flutter/services.dart';
import 'dart:io';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/app.dart';
import 'package:siraj/core/clock.dart';
import 'package:siraj/core/router/app_router.dart';
import 'package:siraj/core/widgets/components.dart';
import 'package:siraj/core/design/siraj_tokens.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/features/content/content_models.dart';
import 'package:siraj/features/content/content_repository.dart';
import 'package:siraj/features/kids/kids_state.dart';
import 'package:siraj/features/pro/pro_entitlement.dart';
import 'package:siraj/features/pro/pro_screen.dart';
import 'package:siraj/l10n/app_localizations.dart';
import 'package:siraj/features/quran/data/quran_repository.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';
import 'package:siraj/features/study/audio_studio.dart';

/// Loads Quran assets synchronously from disk-backed rootBundle, avoiding
/// isolate hops that do not run inside the fake-async test zone.
class _TestQuranRepository extends QuranRepository {
  _TestQuranRepository() : super(rootBundle);
  static final _meta = QuranMeta.fromJson(jsonDecode(_read('meta.json')) as Map<String, dynamic>);
  static String _read(String f) => _cache[f]!;
  static final Map<String, String> _cache = {};

  static Future<void> preload() async {
    for (final f in [
      'meta.json', 'quran_uthmani.json', 'SOURCES.json', 'similar.json',
      for (final l in ['de', 'en', 'sq', 'it', 'tr']) 'translations/$l.json',
    ]) {
      _cache[f] = await rootBundle.loadString('assets/quran/$f');
    }
    _cache['morphology.json'] = await rootBundle.loadString('assets/quran/morphology.json');
    for (final id in ['jalalayn_ar', 'mukhtasar_ar', 'mukhtasar_en', 'mukhtasar_it', 'mukhtasar_tr']) {
      _cache['tafsir/$id'] = await rootBundle.loadString('assets/tafsir/$id.json');
    }
  }

  static String verse(int s, int a) => ((jsonDecode(_cache['quran_uthmani.json']!) as List)[s - 1] as List)[a - 1] as String;

  List<List<String>> _table(String f) => [
        for (final s in jsonDecode(_cache[f]!) as List) [for (final v in s as List) v as String],
      ];

  @override
  Future<QuranMeta> meta() async => _meta;
  @override
  Future<List<List<String>>> arabic() async => _table('quran_uthmani.json');
  @override
  Future<List<List<String>>> translation(String lang) async => _table('translations/$lang.json');
  @override
  Future<Map<String, dynamic>> sources() async => jsonDecode(_cache['SOURCES.json']!) as Map<String, dynamic>;
  @override
  Future<Map<String, dynamic>> similar() async => jsonDecode(_cache['similar.json']!) as Map<String, dynamic>;
  @override
  Future<String> morphologyJson() async => _cache['morphology.json']!;
  @override
  Future<T> decode<T>(T Function(String) parse, String raw) async => parse(raw);
  @override
  Future<String> tafsirJson(String id) async => _cache['tafsir/$id']!;
}

/// Microphone stand-in: records nothing, returns the path it was given.
class _FakeRecorder implements StudioRecorder {
  String? path;
  @override
  Future<bool> hasPermission() async => true;
  @override
  Future<void> start(String p) async => path = p;
  @override
  Future<String?> stop() async => path;
  @override
  Future<void> dispose() async {}
}

/// Content loaded up-front for the same reason.
class _TestContentRepository extends ContentRepository {
  _TestContentRepository() : super(rootBundle);
  static final Map<String, String> _cache = {};
  static Future<void> preload() async {
    for (final f in ['duas.json', 'hadith.json', 'lessons.json', 'nawawi.json', 'prophets.json', 'SOURCES.json']) {
      _cache[f] = await rootBundle.loadString('assets/content/$f');
    }
  }

  @override
  Future<ContentLibrary> load() async => ContentLibrary.fromJson(
        duas: jsonDecode(_cache['duas.json']!) as Map<String, dynamic>,
        hadith: jsonDecode(_cache['hadith.json']!) as Map<String, dynamic>,
        lessons: jsonDecode(_cache['lessons.json']!) as List<dynamic>,
        nawawi: jsonDecode(_cache['nawawi.json']!) as List<dynamic>,
        prophets: jsonDecode(_cache['prophets.json']!) as List<dynamic>,
      );

  @override
  Future<Map<String, dynamic>> sources() async => jsonDecode(_cache['SOURCES.json']!) as Map<String, dynamic>;
}

Future<void> pumpApp(WidgetTester tester, Map<String, Object> prefsValues, {List<Override> extra = const []}) async {
  SharedPreferences.setMockInitialValues(prefsValues);
  final prefs = await SharedPreferences.getInstance();
  tester.view.physicalSize = const Size(412 * 2, 915 * 2);
  tester.view.devicePixelRatio = 2;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(ProviderScope(
    overrides: [
      sharedPrefsProvider.overrideWithValue(prefs),
      clockProvider.overrideWithValue(() => DateTime(2026, 12, 3, 21, 30)),
      quranRepositoryProvider.overrideWithValue(_TestQuranRepository()),
      contentRepositoryProvider.overrideWithValue(_TestContentRepository()),
      ...extra,
    ],
    child: const SirajApp(),
  ));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

const _location = '{"name":"Mönchengladbach","lat":51.1805,"lng":6.4428,"source":"city"}';

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting();
    await _TestQuranRepository.preload();
    await _TestContentRepository.preload();
  });

  for (final theme in SirajThemeId.values) {
    testWidgets('home renders and all five tabs navigate in ${theme.name}', (tester) async {
      await pumpApp(tester, {
        PrefKeys.theme: theme.name,
        PrefKeys.locale: 'de',
        PrefKeys.profileName: 'Amit',
        PrefKeys.prayerLocation: _location,
      });
      if (theme == SirajThemeId.night) {
        // NIGHT design puts the name on its own line under the greeting.
        expect(find.text('Assalamu Alaikum,'), findsOneWidget);
        expect(find.text('Amit'), findsOneWidget);
      } else {
        expect(find.text('Assalamu Alaikum, Amit'), findsOneWidget);
      }
      expect(find.text('Nächstes Gebet'), findsOneWidget);
      // 21:30 on 3 Dec in Mönchengladbach: Isha has passed in local test time
      // or not depending on TZ, but a next prayer is always shown.
      expect(find.text('Ayat des Tages'), findsOneWidget);
      final ctx = tester.element(find.byType(Scaffold).first);
      expect(Theme.of(ctx).extension<SirajTokens>()!.id, theme);

      for (final (label, expected) in [
        ('QURAN', 'Suren'),
        ('GEBET', 'Sonnenaufgang'),
        ('LERNEN', 'Beten lernen'),
        ('PROFIL', 'Persönlich'),
        ('HOME', 'Ayat des Tages'),
      ]) {
        await tester.tap(find.text(label));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 600));
        expect(find.text(expected), findsWidgets, reason: 'tab $label');
      }
      expect(tester.takeException(), isNull);
    });
  }

  for (final pro in [false, true]) {
    testWidgets('home: logo reads ${pro ? 'SIRAJ Pro' : 'SIRAJ'} and opens Pro; profile has no Pro entry', (tester) async {
      await pumpApp(tester, {PrefKeys.locale: 'de', PrefKeys.prayerLocation: _location},
          extra: [isProProvider.overrideWithValue(pro)]);
      final mark = tester.widget<Text>(find.byKey(const ValueKey('sirajWordmark')));
      expect(mark.textSpan!.toPlainText(), pro ? 'SIRAJ Pro' : 'SIRAJ');

      await tester.tap(find.text('PROFIL'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.text('Persönlich'), findsWidgets);
      expect(find.byIcon(Icons.workspace_premium_outlined), findsNothing);
      expect(find.byIcon(Icons.workspace_premium), findsNothing);

      await tester.tap(find.text('HOME'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      await tester.tap(find.byKey(const ValueKey('homeLogo')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
      expect(find.byType(ProScreen), findsOneWidget);
      expect(find.text('PROFIL'), findsOneWidget, reason: 'Pro opens inside the HOME tab');
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('without location the dashboard asks for one (no fake times)', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    expect(find.text('Standort festlegen'), findsOneWidget);
    expect(find.text('Nächstes Gebet'), findsNothing);
  });

  testWidgets('Arabic locale lays out right-to-left', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'ar', PrefKeys.prayerLocation: _location});
    expect(find.text('السلام عليكم'), findsOneWidget);
    final ctx = tester.element(find.text('السلام عليكم'));
    expect(Directionality.of(ctx), TextDirection.rtl);
  });

  for (final lang in ['sq', 'en', 'it', 'tr']) {
    testWidgets('UI is translated to $lang', (tester) async {
      await pumpApp(tester, {PrefKeys.locale: lang, PrefKeys.prayerLocation: _location});
      expect(find.text('Nächstes Gebet'), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('tasbih counts on tap and persists', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    await tester.tap(find.text('LERNEN'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.text('Tasbih-Zähler'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    final ring = find.bySemanticsLabel(RegExp('Zählen, aktuell'));
    expect(ring, findsOneWidget);
    for (var i = 0; i < 5; i++) {
      await tester.tap(ring);
      await tester.pump(const Duration(milliseconds: 200));
    }
    final prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString(PrefKeys.tasbih)!)['count'], 5);
  });

  testWidgets('theme can be switched from the settings screen', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    await tester.tap(find.text('PROFIL'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.text('Design'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.tap(find.text('Nacht'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(PrefKeys.theme), 'night');
    final ctx = tester.element(find.byType(Scaffold).first);
    expect(Theme.of(ctx).extension<SirajTokens>()!.id, SirajThemeId.night);
  });

  final de = lookupAppLocalizations(const Locale('de'));

  Future<void> settle(WidgetTester tester, [int frames = 4]) async {
    for (var i = 0; i < frames; i++) {
      await tester.pump(const Duration(milliseconds: 300));
    }
  }

  /// Scrolls [f] into the middle of the screen (clear of the floating nav) and taps it.
  Future<void> tapVisible(WidgetTester tester, Finder f) async {
    await tester.ensureVisible(f.first);
    await settle(tester, 2);
    final y = tester.getCenter(f.first).dy;
    if (y > 700) {
      await tester.drag(find.byType(Scrollable).first, Offset(0, 450 - y));
      await settle(tester, 2);
    }
    await tester.tap(f.first);
    await settle(tester);
  }

  Future<void> openLearnTile(WidgetTester tester, String label) async {
    await tester.tap(find.text('LERNEN'));
    await settle(tester);
    await tapVisible(tester, find.text(label));
  }

  testWidgets('duas: categories open, every dua shows its source and can be favourited', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    await openLearnTile(tester, de.duasTitle);
    expect(find.text('Morgen & Abend'), findsOneWidget);
    await tester.tap(find.text('Schlafen & Aufwachen'));
    await settle(tester);
    expect(find.textContaining('Sahih'), findsWidgets);
    await tester.tap(find.byTooltip(de.addFavorite).first);
    await settle(tester);
    final prefs = await SharedPreferences.getInstance();
    expect((jsonDecode(prefs.getString(PrefKeys.learn)!)['favoriteDuas'] as List), isNotEmpty);
    expect(tester.takeException(), isNull);
  });

  testWidgets('lesson: wudu steps can be ticked off and show the scholar-review notice', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    await tester.tap(find.text('LERNEN'));
    await settle(tester);
    await tapVisible(tester, find.textContaining('Wudu'));
    await tester.tap(find.byType(Checkbox).first);
    await settle(tester);
    final prefs = await SharedPreferences.getInstance();
    expect((jsonDecode(prefs.getString(PrefKeys.learn)!)['completed'] as Map)['wudu'], [0]);
    expect(find.text('1 von 8'), findsOneWidget);
    for (var i = 0; i < 20 && find.textContaining(de.reviewPending).evaluate().isEmpty; i++) {
      await tester.dragFrom(const Offset(206, 500), const Offset(0, -400));
      await settle(tester, 1);
    }
    expect(find.textContaining(de.reviewPending), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('ramadan center renders with suhoor/iftar from the saved location', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de', PrefKeys.prayerLocation: _location});
    await tester.tap(find.text('LERNEN'));
    await settle(tester);
    await tester.scrollUntilVisible(find.text(de.ramadanCenter), 300, scrollable: find.byType(Scrollable).first);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -250));
    await settle(tester);
    await tester.tap(find.text(de.ramadanCenter));
    await settle(tester);
    expect(find.textContaining('1448'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('kids mode locks navigation and needs the parent PIN to exit', (tester) async {
    const salt = 'test-salt';
    await pumpApp(tester, {
      PrefKeys.locale: 'de',
      PrefKeys.kids: jsonEncode({'active': true, 'pinHash': hashPin('1234', salt), 'salt': salt}),
    });
    await settle(tester);
    expect(find.text(de.kidsAlphabet), findsOneWidget);
    expect(find.text('PROFIL'), findsNothing); // main navigation not reachable

    Future<void> exitWith(String pin) async {
      await tester.scrollUntilVisible(find.text(de.kidsExit), 300, scrollable: find.byType(Scrollable).last);
      await tester.tap(find.text(de.kidsExit));
      await settle(tester);
      await tester.enterText(find.byType(TextField).last, pin);
      await tester.tap(find.text(de.ok));
      await settle(tester);
    }

    await exitWith('9999');
    expect(find.text(de.kidsAlphabet), findsOneWidget);
    var prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString(PrefKeys.kids)!)['active'], isTrue);
    await exitWith('1234');
    prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString(PrefKeys.kids)!)['active'], isFalse);
    expect(find.text('PROFIL'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('SIRAJ AI cites sources or admits it has none', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    await openLearnTile(tester, de.moduleAi);
    await settle(tester, 10);
    await tester.enterText(find.byType(TextField), 'Rezept für Pizza');
    await tester.tap(find.byTooltip(de.aiAsk));
    await settle(tester);
    expect(find.text(de.aiNoAnswer), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Wie mache ich Wudu?');
    await tester.tap(find.byTooltip(de.aiAsk));
    await settle(tester);
    expect(find.text(de.aiFoundSources), findsWidgets);
    expect(find.textContaining('Wudu'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('account screen is honest when no backend is configured', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    await tester.tap(find.text('PROFIL'));
    await settle(tester);
    expect(find.text(de.accountOffline), findsOneWidget);
    await tester.tap(find.text(de.accountTitle));
    await settle(tester);
    expect(find.text(de.accountNotConfigured), findsOneWidget);
    expect(find.byType(TextField), findsNothing); // no fake sign-in form
    expect(tester.takeException(), isNull);
  });
  testWidgets('ayah of the day can be shared with a chosen background colour', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de', PrefKeys.theme: 'natural'});
    await tester.tap(find.byTooltip(de.shareAyah));
    await settle(tester);
    expect(find.text(de.shareAsImage), findsOneWidget);
    expect(find.text(de.shareAsText), findsOneWidget);
    expect(find.text(de.backgroundColor), findsOneWidget);
    await tester.tap(find.byTooltip(de.bgNight));
    await settle(tester);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(PrefKeys.shareBackground), 'night');
    expect(tester.takeException(), isNull);
  });

  for (final (lang, step) in [
    ('sq', 'Laji duart tri herë.'),
    ('it', 'Lava le mani tre volte.'),
    ('tr', 'Elleri üç kez yıka.'),
    ('ar', 'اغسل الكفين ثلاث مرات.'),
  ]) {
    testWidgets('wudu lesson is fully translated to $lang', (tester) async {
      await pumpApp(tester, {PrefKeys.locale: lang, PrefKeys.theme: 'heritage'});
      final l = lookupAppLocalizations(Locale(lang));
      // HERITAGE home has a Wudu tile; it sits below the fold, so scroll it into view.
      await tester.dragUntilVisible(find.text(l.moduleWudu), find.byType(Scrollable).first, const Offset(0, -200));
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -150));
      await settle(tester);
      await tester.tap(find.text(l.moduleWudu));
      await settle(tester);
      expect(find.text(step), findsOneWidget);
      expect(find.text(l.contentFallbackNote), findsNothing);
      expect(tester.takeException(), isNull);
    });
  }

  void go(WidgetTester tester, String route) {
    ProviderScope.containerOf(tester.element(find.byType(SirajApp))).read(routerProvider).go(route);
  }

  testWidgets('hifz: add a range, review a verse, and the schedule is saved', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.hifz);
    await settle(tester);
    expect(find.text(de.hifzEmpty), findsOneWidget);
    await tester.tap(find.text(de.hifzAdd));
    await settle(tester);
    // Default surah is 114 (An-Nas); take verses 1–3.
    await tester.enterText(find.widgetWithText(TextField, de.hifzFrom), '1');
    await tester.enterText(find.widgetWithText(TextField, de.hifzTo), '3');
    await settle(tester, 2);
    await tester.tap(find.widgetWithText(FilledButton, de.hifzAdd).last);
    await settle(tester);
    expect(find.text(de.hifzDue(3)), findsOneWidget);
    var prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString(PrefKeys.hifz)!)['ranges'], ['114:1-3']);

    await tester.tap(find.text(de.hifzStartReview));
    await settle(tester);
    expect(find.text(de.hifzSurahStart), findsOneWidget);
    await tester.tap(find.text(de.hifzReveal));
    await settle(tester);
    // The revealed verse is the verified text of 114:1.
    expect(find.textContaining(_TestQuranRepository.verse(114, 1)), findsWidgets);
    await tester.tap(find.text(de.recallGood));
    await settle(tester);
    prefs = await SharedPreferences.getInstance();
    final card = (jsonDecode(prefs.getString(PrefKeys.hifz)!)['cards'] as Map)['114:1'] as Map;
    expect(card['i'], 1);
    expect(card['d'], '2026-12-04');
    expect(tester.takeException(), isNull);
  });

  testWidgets('hifz test asks questions built from the memorised verses', (tester) async {
    await pumpApp(tester, {
      PrefKeys.locale: 'de',
      PrefKeys.hifz: jsonEncode({'ranges': ['112:1-4'], 'cards': {}}),
    });
    go(tester, Routes.hifzTest);
    await settle(tester);
    expect(
      find.text(de.hifzQuestionNext).evaluate().isNotEmpty ||
          find.text(de.hifzQuestionSurah).evaluate().isNotEmpty ||
          find.text(de.hifzQuestionWord).evaluate().isNotEmpty,
      isTrue,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('ayah tools: a private note is saved and translations are compared', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.surah(1));
    await settle(tester, 6);
    await tester.tap(find.byTooltip(de.ayahTools).first);
    await settle(tester);
    expect(find.text(de.ayahToolsTitle('1:1')), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, 'Mit Bismillah beginnen');
    await tester.tap(find.text(de.save));
    await settle(tester);
    final prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString(PrefKeys.ayahNotes)!)['1:1']['t'], 'Mit Bismillah beginnen');
    await tester.tap(find.text(de.compareTranslations));
    await settle(tester);
    expect(find.textContaining('Bubenheim'), findsWidgets);
    await tester.ensureVisible(find.textContaining(de.similarVerses));
    await settle(tester, 2);
    await tester.tap(find.textContaining(de.similarVerses));
    await settle(tester);
    expect(find.text(de.openVerse), findsOneWidget); // 1:1 is contained in 27:30
    expect(find.textContaining('An-Naml'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('prayer diary: marking a prayer persists and feeds the qada counter', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de', PrefKeys.prayerLocation: _location});
    go(tester, Routes.prayerLog);
    await settle(tester);
    expect(find.text(de.prayerLogPrivacy), findsOneWidget);
    await tester.tap(find.text(de.markMissed).first); // Fajr
    await settle(tester);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(PrefKeys.prayerLog), contains('"2026-12-03"'));
    await tester.scrollUntilVisible(find.text(de.prayerQadaOpen(1)), 300, scrollable: find.byType(Scrollable).first);
    expect(find.text(de.prayerQadaOpen(1)), findsOneWidget);
    // Earlier missed prayers are entered in a dialog and added to the count.
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -200)); // clear the floating navigation
    await settle(tester, 2);
    await tester.tap(find.text(de.prayerQadaOpen(1)));
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, '5');
    await tester.tap(find.text(de.save));
    await settle(tester);
    expect(find.text(de.prayerQadaOpen(6)), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('khatm plan: start for 30 days, mark the portion, card on the Quran tab updates', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.khatm);
    await settle(tester);
    await tester.tap(find.text(de.khatmStart));
    await settle(tester);
    await tester.tap(find.text(de.icsDaysValue(30)));
    await settle(tester, 2);
    expect(find.text(de.khatmPerDay(21)), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, de.khatmStart).last);
    await settle(tester);
    expect(find.text(de.khatmToday(1, 21)), findsOneWidget);
    await tester.tap(find.text(de.khatmMarkDone));
    await settle(tester);
    expect(find.text(de.khatmTodayDone), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString(PrefKeys.khatm)!)['progress'], {'2026-12-03': 21});
    go(tester, Routes.quran);
    await settle(tester);
    expect(find.text(de.khatmTodayDone), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('hifz: "hide every second word" shows only original words', (tester) async {
    await pumpApp(tester, {
      PrefKeys.locale: 'de',
      PrefKeys.hifz: jsonEncode({'ranges': ['112:1-4'], 'cards': {'112:1': {'d': '2026-12-01', 'i': 0, 'e': 2.5, 'r': 0, 'l': 0}}}),
    });
    go(tester, Routes.hifzReview);
    await settle(tester);
    await tester.tap(find.text(de.hifzHideAlternate));
    await settle(tester);
    final words = _TestQuranRepository.verse(112, 1).split(' ');
    final rich = tester.widgetList<RichText>(find.byType(RichText)).map((r) => r.text.toPlainText()).firstWhere((s) => s.contains('⋯⋯'));
    expect(rich, '${words[0]} ⋯⋯ ${words[2]} ⋯⋯');
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getBool(PrefKeys.hifzHideMode), isTrue);
    expect(tester.takeException(), isNull);
  });

  testWidgets('profile: journal entry, debt and donation are saved privately', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    await tester.tap(find.text('PROFIL'));
    await settle(tester);
    expect(find.text(de.personalSection), findsOneWidget);

    await tester.tap(find.text(de.journalTitle));
    await settle(tester);
    await tester.tap(find.text(de.journalNew));
    await settle(tester);
    await tester.enterText(find.byType(TextField), 'Heute an Geduld gedacht');
    await tester.tap(find.text(de.journalLinkAyah));
    await tester.tap(find.text(de.save));
    await settle(tester);
    expect(find.text('Heute an Geduld gedacht'), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    final entry = (jsonDecode(prefs.getString(PrefKeys.journal)!)['entries'] as List).single as Map;
    expect(entry['a'], ayahOfTheDay(DateTime(2026, 12, 3)).key);

    go(tester, Routes.debts);
    await settle(tester);
    await tester.tap(find.text(de.debtAdd));
    await settle(tester);
    await tester.enterText(find.widgetWithText(TextField, de.debtPerson), 'Yusuf');
    await tester.enterText(find.widgetWithText(TextField, de.debtAmount), '120,50');
    await tester.tap(find.text(de.save));
    await settle(tester);
    expect(find.text('Yusuf'), findsOneWidget);
    await tester.scrollUntilVisible(find.text(de.debtRepay), 200, scrollable: find.byType(Scrollable).first);
    await settle(tester, 2);
    await tester.tap(find.text(de.debtRepay));
    await settle(tester);
    await tester.enterText(find.byType(TextField).last, '20,50');
    await tester.tap(find.text(de.save).last);
    await settle(tester);
    final debt = (jsonDecode(prefs.getString(PrefKeys.debts)!)['debts'] as List).single as Map;
    expect((debt['amt'], debt['paid'], debt['toMe']), (120.5, 20.5, true));

    go(tester, Routes.sadaqah);
    await settle(tester);
    await tester.tap(find.text(de.sadaqahAdd));
    await settle(tester);
    await tester.enterText(find.widgetWithText(TextField, de.debtAmount), '25');
    await tester.tap(find.text(de.sadaqahReceipt));
    await tester.tap(find.text(de.save));
    await settle(tester);
    final don = (jsonDecode(prefs.getString(PrefKeys.sadaqah)!)['donations'] as List).single as Map;
    expect((don['amt'], don['rc']), (25.0, true));
    expect(find.text(de.sadaqahExport), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('prayer tab offers the calendar export with options', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de', PrefKeys.prayerLocation: _location});
    await tester.tap(find.text('GEBET'));
    await settle(tester);
    await tester.scrollUntilVisible(find.text(de.icsTitle), 300, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text(de.icsTitle));
    await settle(tester);
    expect(find.text(de.icsShare), findsOneWidget);
    expect(find.text(de.icsDaysValue(30)), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('hifz groups: tapping a group revises only that group', (tester) async {
    await pumpApp(tester, {
      PrefKeys.locale: 'de',
      PrefKeys.hifz: jsonEncode({
        'ranges': ['112:1-4'],
        'cards': {
          '112:1': {'d': '2026-12-01', 'i': 0, 'e': 2.5, 'r': 0, 'l': 0},
          '112:3': {'d': '2026-12-02', 'i': 25, 'e': 2.5, 'r': 5, 'l': 0},
        },
      }),
    });
    go(tester, Routes.hifz);
    await settle(tester);
    expect(find.text('${de.hifzManzil} · 1/1'), findsOneWidget);
    await tester.tap(find.text('${de.hifzManzil} · 1/1'));
    await settle(tester);
    expect(find.text(de.surahRef('Al-Ikhlas', 112, 3)), findsOneWidget);
    await tester.tap(find.text(de.hifzReveal));
    await settle(tester);
    await tester.tap(find.text(de.recallGood));
    await settle(tester);
    expect(find.text(de.hifzSessionDone(1)), findsOneWidget); // 112:1 (sabaq) was not part of it
    expect(tester.takeException(), isNull);
  });

  testWidgets('hifz reminder can be switched on with a time', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.notifications);
    await settle(tester);
    await tester.scrollUntilVisible(find.text(de.hifzReminderTitle), 300, scrollable: find.byType(Scrollable).first);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -200));
    await settle(tester, 2);
    await tester.tap(find.text(de.hifzReminderTitle));
    await settle(tester);
    final prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString(PrefKeys.notifications)!)['hifz'], 1200);
    expect(find.text(de.hifzReminderTime), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('dua memorisation: add a dua, reveal it verbatim, rate it', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    await openLearnTile(tester, de.duasTitle);
    expect(find.text(de.duaMemoEmpty), findsOneWidget);
    await tester.tap(find.byType(SirajCard).at(3)); // first category tile
    await settle(tester);
    await tester.tap(find.byTooltip(de.duaMemoAdd).first);
    await settle(tester);
    final prefs = await SharedPreferences.getInstance();
    final id = (jsonDecode(prefs.getString(PrefKeys.duaMemo)!) as Map).keys.single;
    go(tester, Routes.duaMemo);
    await settle(tester);
    expect(find.text(de.duaMemoPrompt), findsOneWidget);
    await tester.tap(find.text(de.hifzReveal));
    await settle(tester);
    expect(find.byTooltip(de.duaMemoRemove), findsOneWidget); // the full dua card is shown
    await tester.scrollUntilVisible(find.text(de.recallGood), 300, scrollable: find.byType(Scrollable).first);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -300)); // clear the floating navigation
    await settle(tester, 2);
    await tester.tap(find.text(de.recallGood));
    await settle(tester);
    expect((jsonDecode(prefs.getString(PrefKeys.duaMemo)!) as Map)[id]['d'], '2026-12-04');
    expect(find.text(de.hifzSessionDone(1)), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('habits: add a suggestion and tick today', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.habits);
    await settle(tester);
    expect(find.text(de.habitsEmpty), findsOneWidget);
    await tester.tap(find.text(de.habitSugMorning));
    await settle(tester);
    expect(find.text(de.habitSummary(0, 0)), findsOneWidget);
    await tester.tap(find.byType(Checkbox).last); // today is the last column
    await settle(tester);
    expect(find.text(de.habitSummary(1, 1)), findsOneWidget);
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(PrefKeys.habits), contains('2026-12-03'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('Islamic calendar offers the calendar export', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.calendar);
    await settle(tester);
    await tester.scrollUntilVisible(find.text(de.calendarExport), 300, scrollable: find.byType(Scrollable).first);
    expect(find.text(de.calendarExport), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
  // ---- Quran study (wave 4) ----

  testWidgets('learn tab: study plan card and Quran study section', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    await tester.tap(find.text('LERNEN'));
    await settle(tester);
    expect(find.text(de.planTitle), findsOneWidget);
    expect(find.text(de.sectionQuranStudy), findsOneWidget);
    for (final x in [de.challengeTitle, de.wordStudyTitle, de.topicsTitle, de.journeysTitle, de.studioTitle]) {
      expect(find.text(x), findsWidgets);
    }
    await tester.tap(find.text(de.planTitle));
    await settle(tester);
    expect(find.text(de.planToday), findsOneWidget);
    expect(find.text(de.hifzNothingDue), findsOneWidget);
    expect(find.text(de.planNoData), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('word study: add the most frequent word, revise it, quiz runs', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.words);
    await settle(tester, 6);
    final allah = String.fromCharCodes(const [1575, 1604, 1604, 1617, 1614, 1607]); // as in the corpus
    expect(find.text(allah), findsOneWidget);
    await tester.tap(find.byTooltip(de.wordDeckAdd).first);
    await settle(tester);
    final prefs = await SharedPreferences.getInstance();
    final deck = jsonDecode(prefs.getString(PrefKeys.wordDeck)!) as Map;
    expect(deck.keys.single, '$allah|أله');
    go(tester, Routes.wordReview);
    await settle(tester, 6);
    expect(find.text(de.wordReviewPrompt), findsOneWidget);
    await tester.tap(find.text(de.hifzReveal));
    await settle(tester);
    expect(find.text('${de.wordRoot}: أ ل ه'), findsOneWidget);
    await tester.scrollUntilVisible(find.text(de.recallGood), 300, scrollable: find.byType(Scrollable).first);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
    await settle(tester, 2);
    await tester.tap(find.text(de.recallGood));
    await settle(tester);
    expect((jsonDecode(prefs.getString(PrefKeys.wordDeck)!) as Map)['$allah|أله']['d'], '2026-12-04');
    expect(prefs.getString(PrefKeys.studyLog), contains('words'));
    go(tester, Routes.wordQuiz);
    await settle(tester, 6);
    expect(find.byType(OutlinedButton), findsWidgets);
    await tester.tap(find.byType(OutlinedButton).first);
    await settle(tester);
    expect(find.text(de.next), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('verse words: lemma, root and grammar per word', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.ayahWords(112, 1));
    await settle(tester, 6);
    expect(find.textContaining('${de.wordRoot}: ق و ل'), findsOneWidget);
    expect(find.text(de.gImperative), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('topic finder: patience lists verses with the not-a-ruling note', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.topics);
    await settle(tester, 4);
    await tester.tap(find.text(de.topicPatience));
    await settle(tester, 6);
    expect(find.textContaining('ص ب ر'), findsWidgets);
    expect(find.text(de.topicsNotRuling), findsOneWidget);
    expect(find.text(de.surahRef('Al-Baqarah', 2, 45)), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('tafsir comparison shows editions verbatim with authors', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.tafsir(1, 1));
    await settle(tester, 6);
    expect(find.text('Al-Mukhtasar in Interpreting the Noble Quran'), findsOneWidget);
    expect(find.text(de.tafsirNoOwnLanguage), findsOneWidget);
    final en = (jsonDecode(_TestQuranRepository._cache['tafsir/mukhtasar_en']!) as List)[0][0] as String;
    await tester.scrollUntilVisible(find.text(en), 300, scrollable: find.byType(Scrollable).first);
    expect(find.text(en), findsOneWidget);
    await tester.scrollUntilVisible(find.text('تفسير الجلالين'), 300, scrollable: find.byType(Scrollable).first);
    expect(find.text('تفسير الجلالين'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('surah journey: section with tafsir, reflection and quiz; completing saves progress', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.journey(112));
    await settle(tester, 6);
    await tester.tap(find.text(de.journeySection(1)));
    await settle(tester, 6);
    expect(find.text(de.journeyStep1), findsOneWidget);
    await tester.scrollUntilVisible(find.text(de.journeyTafsirOn('112:1')), 300, scrollable: find.byType(Scrollable).first);
    expect(find.text(de.journeyTafsirOn('112:1')), findsOneWidget);
    await tester.scrollUntilVisible(find.text(de.journeyMarkDone), 400, scrollable: find.byType(Scrollable).first);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
    await settle(tester, 2);
    await tester.tap(find.text(de.journeyMarkDone));
    await settle(tester);
    final prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString(PrefKeys.journeys)!)['112']['d'], [0]);
    expect(tester.takeException(), isNull);
  });

  testWidgets('hifz exam: choose question type, answer, see result line', (tester) async {
    await pumpApp(tester, {
      PrefKeys.locale: 'de',
      PrefKeys.hifz: jsonEncode({'ranges': ['67:1-30'], 'cards': {}}),
    });
    go(tester, Routes.hifzExam);
    await settle(tester, 4);
    for (final k in [de.examKindNext, de.examKindSurah, de.examKindWord, de.examKindStart, de.examKindOrder]) {
      await tester.tap(find.text(k));
      await tester.pump();
    }
    await tester.scrollUntilVisible(find.text(de.examStart), 300, scrollable: find.byType(Scrollable).first);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
    await settle(tester, 2);
    await tester.tap(find.text(de.examStart));
    await settle(tester);
    expect(find.text(de.examQEnd), findsOneWidget);
    await tapVisible(tester, find.byType(SirajCard).at(1));
    expect(find.text(de.next), findsOneWidget);
    expect(find.text(de.hifzCorrect).evaluate().length + find.text(de.hifzWrong).evaluate().length, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('daily challenge: five questions, an answer shows its source', (tester) async {
    await pumpApp(tester, {PrefKeys.locale: 'de'});
    go(tester, Routes.challenge);
    await settle(tester, 8);
    final prefs = await SharedPreferences.getInstance();
    final s = jsonDecode(prefs.getString(PrefKeys.challenge)!) as Map;
    expect(s['day'], '2026-12-03');
    expect((s['today'] as List).length, 5);
    await tapVisible(tester, find.byType(OutlinedButton));
    await tester.scrollUntilVisible(find.textContaining('${de.sourceLabel}: '), 300, scrollable: find.byType(Scrollable).first);
    expect(find.textContaining('${de.sourceLabel}: '), findsOneWidget);
    expect((jsonDecode(prefs.getString(PrefKeys.challenge)!)['answers'] as Map).length, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('audio studio: mark a range and record own recitation (fake microphone)', (tester) async {
    final dir = Directory.systemTemp.createTempSync('siraj_rec');
    Directory('${dir.path}/recitations').createSync();
    addTearDown(() => dir.deleteSync(recursive: true));
    final rec = _FakeRecorder();
    await pumpApp(tester, {PrefKeys.locale: 'de'}, extra: [
      studioRecorderProvider.overrideWithValue(() => rec),
      recordingBaseDirProvider.overrideWithValue(() async => dir.path),
    ]);
    go(tester, Routes.audioStudio(112, 1));
    await settle(tester, 6);
    await tester.tap(find.text(de.studioMark));
    await settle(tester);
    final prefs = await SharedPreferences.getInstance();
    expect(jsonDecode(prefs.getString(PrefKeys.audioMarks)!)['marks'], [
      {'s': 112, 'f': 1, 't': 1, 'r': 3, 'c': 1},
    ]);
    await tester.scrollUntilVisible(find.text(de.studioRecordStart(112, 1, 1)), 300, scrollable: find.byType(Scrollable).first);
    await tester.drag(find.byType(Scrollable).first, const Offset(0, -300));
    await settle(tester, 2);
    await tester.tap(find.text(de.studioRecordStart(112, 1, 1)));
    await settle(tester);
    expect(rec.path, startsWith('${dir.path}/recitations/112_1-1_'));
    await tester.tap(find.text(de.studioRecordStop));
    await settle(tester);
    expect(find.byTooltip(de.studioCompare), findsOneWidget);
    expect(find.text(de.studioNoVerdict), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
