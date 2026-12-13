// Renders the real app screens used for the Google Play listing.
// Only runs when STORE_DIR is set:
//   STORE_DIR=/path flutter test test/store_screenshots_test.dart
// tool/build_store_assets.py then adds the captions.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/app.dart';
import 'package:siraj/core/clock.dart';
import 'package:siraj/core/router/app_router.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/features/content/content_repository.dart';
import 'package:siraj/features/learn/prayer_guide.dart';
import 'package:siraj/features/pro/pro_entitlement.dart';
import 'package:siraj/features/quran/data/quran_repository.dart';

import 'support/test_repos.dart';

const _location = '{"name":"Mönchengladbach","lat":51.1805,"lng":6.4428,"source":"city"}';

Future<void> _font(String family, String f) async {
  final l = FontLoader(family)..addFont(Future.value(ByteData.sublistView(File(f).readAsBytesSync())));
  await l.load();
}

/// App theme per shot; must match THEMES in tool/build_store_assets.py.
const _themes = ['natural', 'night', 'heritage', 'natural', 'night', 'heritage', 'natural', 'night'];

/// (file name, route, Pro on)
final _shots = <(String, String, bool)>[
  ('1_home', Routes.home, false),
  ('2_quran', Routes.surah(1), false),
  ('3_prayer', Routes.prayer, false),
  ('4_guide', Routes.prayerGuide, false),
  ('5_duas', Routes.duaCategory('prayer'), false),
  ('6_tafsir', Routes.tafsir(2, 255), false),
  ('7_privacy', Routes.privacy, false),
  ('8_pro', Routes.pro, true),
];

void main() {
  final dir = Platform.environment['STORE_DIR'];
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting();
    await TestQuranRepository.preload();
    await TestContentRepository.preload();
  });

  for (final lang in ['de', 'en']) {
    // Shot 1 shows the home screen in all three designs: two extra renders.
    final all = [
      for (final (i, (name, route, pro)) in _shots.indexed) (name, route, pro, _themes[i]),
      ('x_home_night', Routes.home, false, 'night'),
      ('x_home_heritage', Routes.home, false, 'heritage'),
    ];
    for (final (name, route, pro, theme) in all) {
      testWidgets('store $lang $name', (tester) async {
        if (dir == null) return;
        await tester.runAsync(() async {
          await _font('NunitoSans', 'assets/fonts/NunitoSans-Variable.ttf');
          await _font('Cormorant', 'assets/fonts/CormorantGaramond-Variable.ttf');
          await _font('Amiri', 'assets/fonts/Amiri-Regular.ttf');
          await _font('AmiriQuran', 'assets/fonts/AmiriQuran-Regular.ttf');
          await _font('NotoNaskhArabic', 'assets/fonts/NotoNaskhArabic-Variable.ttf');
          await _font('MaterialIcons', '/opt/flutter-sdk/flutter/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf');
        });
        SharedPreferences.setMockInitialValues(
            {PrefKeys.locale: lang, PrefKeys.prayerLocation: _location, PrefKeys.theme: theme});
        final prefs = await SharedPreferences.getInstance();
        tester.view.physicalSize = const Size(412 * 2.625, 800 * 2.625);
        tester.view.devicePixelRatio = 2.625;
        addTearDown(tester.view.reset);
        final key = GlobalKey();
        await tester.pumpWidget(RepaintBoundary(
          key: key,
          child: ProviderScope(
            overrides: [
              sharedPrefsProvider.overrideWithValue(prefs),
              clockProvider.overrideWithValue(() => DateTime(2026, 12, 3, 10, 30)),
              quranRepositoryProvider.overrideWithValue(TestQuranRepository()),
              contentRepositoryProvider.overrideWithValue(TestContentRepository()),
              isProProvider.overrideWithValue(pro),
            ],
            child: const SirajApp(),
          ),
        ));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 500));
        if (route != Routes.home) {
          GoRouter.of(tester.element(find.byType(Navigator).first)).push(route);
          await tester.pump();
          await tester.pump(const Duration(seconds: 1));
        }
        if (name == '4_guide') {
          final s = guideSteps(2);
          for (var i = 0; i < s.indexOf(const GuideStep(GuideKind.ruku, 1)); i++) {
            await tester.tap(find.byKey(const ValueKey('next')));
            await tester.pump(const Duration(milliseconds: 400));
          }
        }
        if (name == '8_pro') {
          // Show the feature menu (this test build has no billing server).
          await tester.drag(find.byType(Scrollable).first, const Offset(0, -330));
          await tester.pump(const Duration(milliseconds: 600));
        }
        for (final e in find.byType(Image).evaluate()) {
          await tester.runAsync(() => precacheImage((e.widget as Image).image, e));
        }
        await tester.pump(const Duration(milliseconds: 500));
        final b = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final img = await tester.runAsync(() => b.toImage(pixelRatio: 2.625));
        final bytes = await tester.runAsync(() => img!.toByteData(format: ui.ImageByteFormat.png));
        File('$dir/${lang}_$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
        expect(tester.takeException(), isNull);
      });
    }
  }
}
