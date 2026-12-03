import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/prayer/data/prayer_providers.dart';
import '../design/siraj_tokens.dart';
import '../storage/prefs.dart';

/// Optional automatic theme switching.
enum AutoThemeMode {
  /// Always use the selected theme.
  off,

  /// Use NIGHT while the operating system is in dark mode.
  system,

  /// Use NIGHT from Maghrib until sunrise (requires a prayer location).
  prayerTimes,
}

class ThemeSettings {
  const ThemeSettings({this.selected = SirajThemeId.natural, this.auto = AutoThemeMode.off});
  final SirajThemeId selected;
  final AutoThemeMode auto;

  ThemeSettings copyWith({SirajThemeId? selected, AutoThemeMode? auto}) =>
      ThemeSettings(selected: selected ?? this.selected, auto: auto ?? this.auto);
}

class ThemeController extends Notifier<ThemeSettings> {
  @override
  ThemeSettings build() {
    final prefs = ref.watch(sharedPrefsProvider);
    return ThemeSettings(
      selected: SirajThemeId.values.asNameMap()[prefs.getString(PrefKeys.theme)] ??
          SirajThemeId.natural,
      auto: AutoThemeMode.values.asNameMap()[prefs.getString(PrefKeys.autoTheme)] ??
          AutoThemeMode.off,
    );
  }

  Future<void> select(SirajThemeId id) async {
    state = state.copyWith(selected: id);
    await ref.read(sharedPrefsProvider).setString(PrefKeys.theme, id.name);
  }

  Future<void> setAuto(AutoThemeMode mode) async {
    state = state.copyWith(auto: mode);
    await ref.read(sharedPrefsProvider).setString(PrefKeys.autoTheme, mode.name);
  }
}

final themeSettingsProvider =
    NotifierProvider<ThemeController, ThemeSettings>(ThemeController.new);

/// Pure resolution of the theme to display. Automatic switching only ever
/// swaps to NIGHT; outside the night window the user's choice is kept.
SirajThemeId resolveTheme({
  required ThemeSettings settings,
  required Brightness platformBrightness,
  required bool? isNightByPrayerTimes,
}) {
  switch (settings.auto) {
    case AutoThemeMode.off:
      return settings.selected;
    case AutoThemeMode.system:
      return platformBrightness == Brightness.dark ? SirajThemeId.night : settings.selected;
    case AutoThemeMode.prayerTimes:
      return (isNightByPrayerTimes ?? false) ? SirajThemeId.night : settings.selected;
  }
}

/// Platform brightness, kept up to date by the app root.
class PlatformBrightnessController extends Notifier<Brightness> {
  @override
  Brightness build() =>
      WidgetsBinding.instance.platformDispatcher.platformBrightness;

  void set(Brightness b) => state = b;
}

final platformBrightnessProvider =
    NotifierProvider<PlatformBrightnessController, Brightness>(PlatformBrightnessController.new);

final effectiveThemeProvider = Provider<SirajThemeId>((ref) {
  final settings = ref.watch(themeSettingsProvider);
  return resolveTheme(
    settings: settings,
    platformBrightness: ref.watch(platformBrightnessProvider),
    isNightByPrayerTimes: settings.auto == AutoThemeMode.prayerTimes
        ? ref.watch(isNightByPrayerTimesProvider)
        : null,
  );
});
