import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/core/clock.dart';
import 'package:siraj/core/design/siraj_theme.dart';
import 'package:siraj/core/design/siraj_tokens.dart';
import 'package:siraj/core/l10n/locale_controller.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/core/theme/theme_controller.dart';
import 'package:siraj/features/calendar/hijri.dart';
import 'package:siraj/features/quran/data/quran_user_state.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';
import 'package:siraj/features/tasbih/tasbih_controller.dart';

Future<ProviderContainer> makeContainer([Map<String, Object> initial = const {}]) async {
  SharedPreferences.setMockInitialValues(initial);
  final prefs = await SharedPreferences.getInstance();
  final c = ProviderContainer(overrides: [
    sharedPrefsProvider.overrideWithValue(prefs),
    clockProvider.overrideWithValue(() => DateTime(2026, 12, 3, 21, 30)),
  ]);
  addTearDown(c.dispose);
  return c;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('themes', () {
    test('all three themes build a complete ThemeData with tokens', () {
      for (final id in SirajThemeId.values) {
        final theme = buildSirajTheme(SirajTokens.of(id));
        expect(theme.extension<SirajTokens>()!.id, id);
        expect(theme.useMaterial3, isTrue);
      }
      expect(SirajTokens.night.isDark, isTrue);
      expect(SirajTokens.natural.isDark, isFalse);
    });

    test('resolveTheme honours automatic modes', () {
      const s = ThemeSettings(selected: SirajThemeId.heritage);
      expect(resolveTheme(settings: s, platformBrightness: Brightness.dark, isNightByPrayerTimes: true), SirajThemeId.heritage);
      final sys = s.copyWith(auto: AutoThemeMode.system);
      expect(resolveTheme(settings: sys, platformBrightness: Brightness.dark, isNightByPrayerTimes: null), SirajThemeId.night);
      expect(resolveTheme(settings: sys, platformBrightness: Brightness.light, isNightByPrayerTimes: null), SirajThemeId.heritage);
      final pt = s.copyWith(auto: AutoThemeMode.prayerTimes);
      expect(resolveTheme(settings: pt, platformBrightness: Brightness.light, isNightByPrayerTimes: true), SirajThemeId.night);
      expect(resolveTheme(settings: pt, platformBrightness: Brightness.dark, isNightByPrayerTimes: false), SirajThemeId.heritage);
      expect(resolveTheme(settings: pt, platformBrightness: Brightness.dark, isNightByPrayerTimes: null), SirajThemeId.heritage);
    });

    test('selected theme and auto mode persist', () async {
      final c = await makeContainer();
      expect(c.read(themeSettingsProvider).selected, SirajThemeId.natural);
      await c.read(themeSettingsProvider.notifier).select(SirajThemeId.night);
      await c.read(themeSettingsProvider.notifier).setAuto(AutoThemeMode.system);
      final prefs = c.read(sharedPrefsProvider);
      expect(prefs.getString(PrefKeys.theme), 'night');
      final c2 = ProviderContainer(overrides: [sharedPrefsProvider.overrideWithValue(prefs)]);
      addTearDown(c2.dispose);
      expect(c2.read(themeSettingsProvider).selected, SirajThemeId.night);
      expect(c2.read(themeSettingsProvider).auto, AutoThemeMode.system);
    });

    test('corrupt stored theme falls back to Natural', () async {
      final c = await makeContainer({PrefKeys.theme: 'pink'});
      expect(c.read(themeSettingsProvider).selected, SirajThemeId.natural);
    });
  });

  group('locale', () {
    test('device locale resolution with German fallback', () {
      expect(resolveAppLocale(null, const [Locale('fr'), Locale('sq')]).languageCode, 'sq');
      expect(resolveAppLocale(null, const [Locale('fr')]).languageCode, 'de');
      expect(resolveAppLocale(const Locale('ar'), const [Locale('de')]).languageCode, 'ar');
    });
  });

  group('quran user state', () {
    test('bookmarks, last read and settings persist', () async {
      final c = await makeContainer();
      final ctl = c.read(quranUserProvider.notifier);
      await ctl.toggleBookmark(const AyahRef(94, 6));
      await ctl.setLastRead(const AyahRef(2, 255));
      await ctl.setFontSize(100);
      expect(c.read(quranUserProvider).bookmarks.keys, ['94:6']);
      expect(c.read(quranUserProvider).fontSize, QuranUserState.maxFont);
      final back = QuranUserState.fromJson(c.read(quranUserProvider).toJson());
      expect(back.lastRead, const AyahRef(2, 255));
      await ctl.toggleBookmark(const AyahRef(94, 6));
      expect(c.read(quranUserProvider).bookmarks, isEmpty);
    });

    test('translation language resolution', () {
      const auto = QuranUserState();
      expect(auto.translationFor('de'), 'de');
      expect(auto.translationFor('ar'), isNull);
      expect(const QuranUserState(translation: 'none').translationFor('de'), isNull);
      expect(const QuranUserState(translation: 'sq').translationFor('ar'), 'sq');
    });
  });

  group('tasbih', () {
    test('counts, detects target, records daily stats and history', () async {
      final c = await makeContainer();
      final ctl = c.read(tasbihProvider.notifier);
      await ctl.setTarget(3);
      expect(await ctl.increment(), isFalse);
      expect(await ctl.increment(), isFalse);
      expect(await ctl.increment(), isTrue);
      expect(await ctl.increment(), isFalse);
      expect(c.read(tasbihProvider).daily['2026-12-03'], 4);
      await ctl.reset();
      final s = c.read(tasbihProvider);
      expect(s.count, 0);
      expect(s.history.single.count, 4);
      expect(s.daily['2026-12-03'], 4);
      await ctl.reset();
      expect(c.read(tasbihProvider).history.length, 1, reason: 'empty sessions are not stored');
    });

    test('selecting a dhikr closes the session and applies its default target', () async {
      final c = await makeContainer();
      final ctl = c.read(tasbihProvider.notifier);
      await ctl.increment();
      await ctl.selectDhikr(dhikrById('astaghfirullah'));
      final s = c.read(tasbihProvider);
      expect(s.dhikrId, 'astaghfirullah');
      expect(s.target, 100);
      expect(s.history.first.dhikrId, 'subhanallah');
    });
  });

  group('GDPR', () {
    test('export contains only SIRAJ data and delete removes it', () async {
      final c = await makeContainer({'other.app': 'x'});
      await c.read(tasbihProvider.notifier).increment();
      await c.read(themeSettingsProvider.notifier).select(SirajThemeId.heritage);
      final prefs = c.read(sharedPrefsProvider);
      final export = exportAllLocalData(prefs);
      expect(export.keys, containsAll(['theme', 'tasbih']));
      expect(export.keys, isNot(contains('other.app')));
      expect((export['tasbih'] as Map)['count'], 1);
      await deleteAllLocalData(prefs);
      expect(prefs.getKeys(), {'other.app'});
    });
  });

  test('hijri conversion is stable and offset applies', () {
    final h = toHijri(DateTime(2026, 12, 3));
    expect(h.year, 1448);
    final plus = toHijri(DateTime(2026, 12, 3), offsetDays: 1);
    expect(plus.day == h.day + 1 || plus.day == 1, isTrue);
    expect(hijriMonthName(9, 'de'), 'Ramaḍān');
    expect(hijriMonthName(9, 'tr'), 'Ramazan');
  });
}
