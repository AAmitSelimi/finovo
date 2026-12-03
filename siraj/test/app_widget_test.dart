import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/app.dart';
import 'package:siraj/core/clock.dart';
import 'package:siraj/core/design/siraj_tokens.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/features/content/content_models.dart';
import 'package:siraj/features/content/content_repository.dart';
import 'package:siraj/features/quran/data/quran_repository.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';

/// Loads Quran assets synchronously from disk-backed rootBundle, avoiding
/// isolate hops that do not run inside the fake-async test zone.
class _TestQuranRepository extends QuranRepository {
  _TestQuranRepository() : super(rootBundle);
  static final _meta = QuranMeta.fromJson(jsonDecode(_read('meta.json')) as Map<String, dynamic>);
  static String _read(String f) => _cache[f]!;
  static final Map<String, String> _cache = {};

  static Future<void> preload() async {
    for (final f in ['meta.json', 'quran_uthmani.json', 'SOURCES.json', 'translations/de.json', 'translations/en.json']) {
      _cache[f] = await rootBundle.loadString('assets/quran/$f');
    }
  }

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

Future<void> pumpApp(WidgetTester tester, Map<String, Object> prefsValues) async {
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
      expect(find.text('Assalamu Alaikum, Amit'), findsOneWidget);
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
        ('PROFIL', 'Datenschutz & Daten'),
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
}
