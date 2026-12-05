import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/core/design/siraj_theme.dart';
import 'package:siraj/core/design/siraj_tokens.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/features/content/content_models.dart';
import 'package:siraj/features/content/content_repository.dart';
import 'package:siraj/features/learn/prayer_animation.dart';
import 'package:siraj/features/learn/prayer_guide.dart';
import 'package:siraj/l10n/app_localizations.dart';

dynamic _j(String f) => jsonDecode(File('assets/content/$f').readAsStringSync());

ContentLibrary _lib() => ContentLibrary.fromJson(
      duas: _j('duas.json') as Map<String, dynamic>,
      hadith: _j('hadith.json') as Map<String, dynamic>,
      lessons: _j('lessons.json') as List<dynamic>,
      nawawi: _j('nawawi.json') as List<dynamic>,
      prophets: _j('prophets.json') as List<dynamic>,
    );

int _count(List<GuideStep> s, GuideKind k) => s.where((x) => x.kind == k).length;

void main() {
  group('guideSteps', () {
    test('rakʿahs per daily prayer', () {
      expect([for (final p in DailyPrayer.values) p.rakat], [2, 4, 4, 3, 4]);
    });

    for (final rakat in [2, 3, 4]) {
      test('$rakat rakʿahs: counts of every movement', () {
        final s = guideSteps(rakat);
        expect(_count(s, GuideKind.takbir), 1);
        expect(_count(s, GuideKind.fatiha), rakat);
        expect(_count(s, GuideKind.surah), 2, reason: 'further verses only in the first two rakʿahs');
        expect(_count(s, GuideKind.ruku), rakat);
        expect(_count(s, GuideKind.itidal), rakat);
        expect(_count(s, GuideKind.sujud), 2 * rakat);
        expect(_count(s, GuideKind.jalsa), rakat);
        expect(_count(s, GuideKind.tashahhud), rakat == 2 ? 1 : 2);
        expect(_count(s, GuideKind.salawat), 1);
        expect(s.sublist(s.length - 4).map((x) => x.kind), [
          GuideKind.tashahhud, GuideKind.salawat, GuideKind.taslimRight, GuideKind.taslimLeft,
        ]);
        expect(s.first.kind, GuideKind.qiyam);
        expect(s.last.rakah, rakat);
      });
    }

    test('first tashahhud comes after the 2nd rakʿah, before standing up again', () {
      final s = guideSteps(4);
      final i = s.indexOf(const GuideStep(GuideKind.tashahhud, 2));
      expect(s[i - 1], const GuideStep(GuideKind.sujud, 2));
      expect(s[i + 1], const GuideStep(GuideKind.fatiha, 3));
    });

    test('every step maps to the verified salah_steps lesson and to a pose', () {
      final lesson = _lib().lesson('salah_steps')!;
      for (final st in guideSteps(4)) {
        expect(st.lessonStep, lessonInRange(lesson.steps.length));
        expect(skeletonOf(st.pose), isNotNull);
      }
      // The lesson duas the guide shows exist with a hadith reference.
      final lib = _lib();
      for (final id in ['opening_baid', 'ruku', 'rising_ruku', 'sujud', 'tashahhud', 'salawat_ibrahimiyya']) {
        expect(lib.dua(id)?.ref, isNotNull, reason: id);
      }
    });
  });

  test('every photo exists; rukuʿ has none (rejected images)', () {
    for (final k in GuideKind.values) {
      final path = guidePhoto(k);
      if (k == GuideKind.ruku) {
        expect(path, isNull);
      } else {
        expect(File(path!).existsSync(), isTrue, reason: path);
      }
    }
  });

  group('screen', () {
    Future<void> pump(WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      final p = await SharedPreferences.getInstance();
      tester.view.physicalSize = const Size(1080, 2400);
      tester.view.devicePixelRatio = 2.6;
      addTearDown(tester.view.reset);
      final lib = _lib();
      await tester.pumpWidget(ProviderScope(
        overrides: [
          sharedPrefsProvider.overrideWithValue(p),
          contentProvider.overrideWith((ref) async => lib),
        ],
        child: MaterialApp(
          theme: buildSirajTheme(SirajTokens.of(SirajThemeId.natural)),
          locale: const Locale('de'),
          supportedLocales: const [Locale('de')],
          localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
          home: const PrayerGuideScreen(),
        ),
      ));
      await tester.pumpAndSettle();
    }

    final de = lookupAppLocalizations(const Locale('de'));

    testWidgets('steps through Fajr with lesson text, dua and rakʿah counter', (tester) async {
      await pump(tester);
      expect(find.text(de.guideStepOf(1, guideSteps(2).length)), findsOneWidget);
      expect(find.text(de.guideRakah(1, 2)), findsOneWidget);
      expect(find.text(de.guidePoseQiyam), findsWidgets);

      // takbir -> fatiha (opening dua from Bukhari 744)
      await tester.tap(find.byKey(const ValueKey('next')));
      await tester.pumpAndSettle();
      expect(find.text(de.guidePoseTakbir), findsWidgets);
      await tester.tap(find.byKey(const ValueKey('next')));
      await tester.pumpAndSettle();
      expect(find.text(de.guideWhatToSay), findsOneWidget);
      expect(find.text(de.guideShowFatiha), findsOneWidget);

      // surah -> ruku: the dua of the ruku (Muslim) is shown
      await tester.tap(find.byKey(const ValueKey('next')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('next')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('stepTitle')), findsOneWidget);
      expect(find.text(de.guidePoseRuku), findsWidgets);
      expect(find.textContaining('Subḥāna rabbiyal-ʿaẓīm'), findsOneWidget);

      // back works
      await tester.tap(find.byKey(const ValueKey('prev')));
      await tester.pumpAndSettle();
      expect(find.text(de.guidePoseSurah), findsWidgets);
    });

    testWidgets('photo view with AI note; rukuʿ falls back to the drawing; toggle to drawing', (tester) async {
      await pump(tester);
      expect(find.byType(Image), findsOneWidget);
      expect(find.text(de.guidePhotoAi), findsOneWidget);
      for (var i = 0; i < 4; i++) {
        await tester.tap(find.byKey(const ValueKey('next')));
        await tester.pumpAndSettle();
      }
      expect(find.text(de.guidePoseRuku), findsWidgets);
      expect(find.byType(Image), findsNothing);
      expect(find.text(de.guidePhotoMissing), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('next')));
      await tester.pumpAndSettle();
      expect(find.byType(Image), findsOneWidget);
      await tester.tap(find.text(de.guideViewDrawing));
      await tester.pumpAndSettle();
      expect(find.byType(Image), findsNothing);
      expect(find.byKey(const ValueKey('photoNote')), findsNothing);
    });

    testWidgets('choosing Maghrib switches to 3 rakʿahs; play advances on its own', (tester) async {
      await pump(tester);
      await tester.tap(find.byKey(const ValueKey('prayer-maghrib')));
      await tester.pumpAndSettle();
      expect(find.text(de.guideRakah(1, 3)), findsOneWidget);
      expect(find.text(de.guideFard(3)), findsOneWidget);

      await tester.tap(find.byKey(const ValueKey('play')));
      await tester.pump();
      await tester.pump(const Duration(seconds: 7));
      await tester.pumpAndSettle();
      expect(find.text(de.guideStepOf(2, guideSteps(3).length)), findsOneWidget);
      // pause stops autoplay
      await tester.tap(find.byKey(const ValueKey('play')));
      await tester.pump(const Duration(seconds: 30));
      await tester.pumpAndSettle();
      expect(find.text(de.guideStepOf(2, guideSteps(3).length)), findsOneWidget);
    });

    testWidgets('later rakʿahs show al-Fatiha only, without the opening dua', (tester) async {
      await pump(tester);
      final s = guideSteps(2);
      final target = s.indexOf(const GuideStep(GuideKind.fatiha, 2));
      for (var i = 0; i < target; i++) {
        await tester.tap(find.byKey(const ValueKey('next')));
        await tester.pumpAndSettle();
      }
      expect(find.text(de.guideRakah(2, 2)), findsOneWidget);
      expect(find.text(de.guideFatihaLater), findsOneWidget);
      expect(find.text(de.guideWhatToSay), findsNothing);
    });
  });
}

Matcher lessonInRange(int n) => allOf(greaterThanOrEqualTo(0), lessThan(n));
