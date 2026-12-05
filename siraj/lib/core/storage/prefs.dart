import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Overridden in `main()` with the loaded instance.
final sharedPrefsProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError('sharedPrefsProvider must be overridden'),
);

/// All SIRAJ keys share this prefix so export and deletion can find them.
const kPrefsPrefix = 'siraj.';

abstract final class PrefKeys {
  static const theme = '${kPrefsPrefix}theme';
  static const autoTheme = '${kPrefsPrefix}theme.auto';
  static const locale = '${kPrefsPrefix}locale';
  static const profileName = '${kPrefsPrefix}profile.name';
  static const dashboard = '${kPrefsPrefix}dashboard.hidden';
  static const prayerSettings = '${kPrefsPrefix}prayer.settings';
  static const prayerLocation = '${kPrefsPrefix}prayer.location';
  static const quranState = '${kPrefsPrefix}quran.state';
  static const tasbih = '${kPrefsPrefix}tasbih';
  static const hijriOffset = '${kPrefsPrefix}hijri.offset';
  static const learn = '${kPrefsPrefix}learn';
  static const ramadan = '${kPrefsPrefix}ramadan';
  static const kids = '${kPrefsPrefix}kids';
  static const notifications = '${kPrefsPrefix}notifications';
  static const shareBackground = '${kPrefsPrefix}share.background';
  static const ayahNotes = '${kPrefsPrefix}quran.notes';
  static const hifz = '${kPrefsPrefix}hifz';
  static const prayerLog = '${kPrefsPrefix}prayer.log';
  static const khatm = '${kPrefsPrefix}quran.khatm';
  static const journal = '${kPrefsPrefix}journal';
  static const debts = '${kPrefsPrefix}debts';
  static const sadaqah = '${kPrefsPrefix}sadaqah';
  static const hifzHideMode = '${kPrefsPrefix}hifz.hide';
  static const duaMemo = '${kPrefsPrefix}dua.memo';
  static const habits = '${kPrefsPrefix}habits';
  static const wordDeck = '${kPrefsPrefix}words.deck';
  static const studyLog = '${kPrefsPrefix}study.log';
  static const challenge = '${kPrefsPrefix}challenge';
  static const journeys = '${kPrefsPrefix}journeys';
  static const tafsirEditions = '${kPrefsPrefix}tafsir.editions';
  static const audioMarks = '${kPrefsPrefix}audio.marks';
  static const studyCapacity = '${kPrefsPrefix}study.capacity';
  /// Last server-signed SIRAJ Pro entitlement (see pro_entitlement.dart).
  static const proEntitlement = '${kPrefsPrefix}pro.entitlement';
  static const proConfusions = '${kPrefsPrefix}pro.confusions';
  static const proPalace = '${kPrefsPrefix}pro.palace';
  static const proWeeklyVerse = '${kPrefsPrefix}pro.weekly';
  static const proTimeCapsule = '${kPrefsPrefix}pro.capsule';
  static const proHifzGoal = '${kPrefsPrefix}pro.hifzgoal';
}

/// Reads a JSON map stored under [key]; returns null if absent or corrupt.
Map<String, dynamic>? readJson(SharedPreferences prefs, String key) {
  final raw = prefs.getString(key);
  if (raw == null) return null;
  try {
    final decoded = jsonDecode(raw);
    return decoded is Map<String, dynamic> ? decoded : null;
  } on FormatException {
    return null;
  }
}

Future<void> writeJson(SharedPreferences prefs, String key, Map<String, dynamic> value) =>
    prefs.setString(key, jsonEncode(value));

/// GDPR: every locally stored SIRAJ value, for export.
Map<String, Object?> exportAllLocalData(SharedPreferences prefs) {
  final keys = prefs.getKeys().where((k) => k.startsWith(kPrefsPrefix)).toList()..sort();
  return {
    for (final k in keys)
      k.substring(kPrefsPrefix.length): _decodeIfJson(prefs.get(k)),
  };
}

Object? _decodeIfJson(Object? v) {
  if (v is String && (v.startsWith('{') || v.startsWith('['))) {
    try {
      return jsonDecode(v);
    } on FormatException {
      return v;
    }
  }
  return v;
}

/// GDPR: deletes every locally stored SIRAJ value.
Future<void> deleteAllLocalData(SharedPreferences prefs) async {
  for (final k in prefs.getKeys().where((k) => k.startsWith(kPrefsPrefix)).toList()) {
    await prefs.remove(k);
  }
}
