import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../l10n/app_localizations.dart';
import '../storage/prefs.dart';

export '../../l10n/app_localizations.dart';

/// The six app languages, in display order.
const supportedLanguageCodes = ['de', 'ar', 'sq', 'en', 'it', 'tr'];

/// Native names, shown in the language picker regardless of current language.
const languageNativeNames = {
  'de': 'Deutsch',
  'ar': 'العربية',
  'sq': 'Shqip',
  'en': 'English',
  'it': 'Italiano',
  'tr': 'Türkçe',
};

/// null = follow the device language.
class LocaleController extends Notifier<Locale?> {
  @override
  Locale? build() {
    final code = ref.watch(sharedPrefsProvider).getString(PrefKeys.locale);
    return code != null && supportedLanguageCodes.contains(code) ? Locale(code) : null;
  }

  Future<void> set(String? code) async {
    final prefs = ref.read(sharedPrefsProvider);
    if (code == null) {
      state = null;
      await prefs.remove(PrefKeys.locale);
    } else {
      state = Locale(code);
      await prefs.setString(PrefKeys.locale, code);
    }
  }
}

final localeProvider = NotifierProvider<LocaleController, Locale?>(LocaleController.new);

/// Resolves the device locale to one of ours; German is the fallback.
Locale resolveAppLocale(Locale? chosen, List<Locale>? device) {
  if (chosen != null) return chosen;
  for (final l in device ?? const <Locale>[]) {
    if (supportedLanguageCodes.contains(l.languageCode)) return Locale(l.languageCode);
  }
  return const Locale('de');
}

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);
  String get langCode => Localizations.localeOf(this).languageCode;
}
