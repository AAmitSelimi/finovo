import '../../core/design/siraj_tokens.dart';
import '../../core/theme/theme_controller.dart';
import '../prayer/domain/prayer_models.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';
import '../tasbih/tasbih_controller.dart';

/// Pure mapping between local state and the Supabase tables in
/// `supabase/migrations/20261203000000_siraj_schema.sql`. No I/O here, so
/// every rule is unit-tested (test/sync_mapping_test.dart).

/// `muslimWorldLeague` -> `muslim_world_league` (Postgres enum labels).
String snakeCase(String camel) =>
    camel.replaceAllMapped(RegExp('[A-Z]'), (m) => '_${m[0]!.toLowerCase()}');

T? enumFromSnake<T extends Enum>(List<T> values, Object? snake) {
  for (final v in values) {
    if (snakeCase(v.name) == snake) return v;
  }
  return null;
}

/// DB `ayahs.id` is the 1-based global position in the mushaf.
int ayahDbId(QuranMeta meta, AyahRef r) => meta.globalIndex(r) + 1;

AyahRef? ayahFromDbId(QuranMeta meta, int id) {
  if (id < 1 || id > QuranMeta.totalAyahs) return null;
  var rest = id;
  for (final s in meta.surahs) {
    if (rest <= s.ayahCount) return AyahRef(s.number, rest);
    rest -= s.ayahCount;
  }
  return null;
}

/// Coordinates are stored rounded to 3 decimals (~100 m) – data minimisation.
double roundCoord(double v) => (v * 1000).round() / 1000;

Map<String, dynamic> userRow(String uid, String displayName) => {
      'id': uid,
      'display_name': displayName.trim().isEmpty ? null : displayName.trim(),
    };

Map<String, dynamic> preferencesRow({
  required String uid,
  required String? language,
  required ThemeSettings theme,
  required QuranUserState quran,
  required List<String> dashboardHidden,
  required int hijriOffset,
}) =>
    {
      'user_id': uid,
      'language': language,
      'theme': theme.selected.name,
      'auto_theme': snakeCase(theme.auto.name),
      'quran_translation': quran.translation,
      'quran_font_size': quran.fontSize.round().clamp(20, 44),
      'show_transliteration': quran.showTransliteration,
      'dashboard_hidden': dashboardHidden,
      'hijri_offset': hijriOffset.clamp(-2, 2),
    };

Map<String, dynamic> prayerSettingsRow(String uid, PrayerSettings s, SavedLocation? loc) => {
      'user_id': uid,
      'method': snakeCase(s.method.name),
      'asr': s.asr.name,
      'high_lat': snakeCase(s.highLatRule.name),
      'adjustments': {for (final e in s.adjustments.entries) e.key.name: e.value},
      'location_name': loc?.name,
      'latitude': loc == null ? null : roundCoord(loc.latitude),
      'longitude': loc == null ? null : roundCoord(loc.longitude),
      'location_source': loc?.source.name,
    };

List<Map<String, dynamic>> bookmarkRows(String uid, QuranMeta meta, Map<String, DateTime> bookmarks) => [
      for (final e in bookmarks.entries)
        if (AyahRef.parse(e.key) case final r?)
          {'user_id': uid, 'ayah_id': ayahDbId(meta, r), 'created_at': e.value.toUtc().toIso8601String()},
    ];

Map<String, dynamic> readingProgressRow(String uid, QuranMeta meta, QuranUserState q) => {
      'user_id': uid,
      'last_ayah_id': q.lastRead == null ? null : ayahDbId(meta, q.lastRead!),
    };

/// Ayah favourites use "s:a", dua favourites the stable dua id from assets.
List<Map<String, dynamic>> favoriteRows(String uid, Map<String, DateTime> ayahFavs, Set<String> duaFavs) => [
      for (final e in ayahFavs.entries)
        if (AyahRef.parse(e.key) != null)
          {'user_id': uid, 'kind': 'ayah', 'item_ref': e.key, 'created_at': e.value.toUtc().toIso8601String()},
      for (final d in duaFavs) {'user_id': uid, 'kind': 'dua', 'item_ref': d},
    ];

List<Map<String, dynamic>> tasbihRows(String uid, List<TasbihSession> history) => [
      for (final h in history)
        {
          'user_id': uid,
          'dhikr_id': h.dhikrId,
          'count': h.count,
          'target': h.target,
          'ended_at': h.endedAt.toUtc().toIso8601String(),
        },
    ];

/// Union of local and remote entries; the earlier timestamp wins so the
/// "bookmarked since" date never jumps forward.
Map<String, DateTime> mergeRefTimes(Map<String, DateTime> local, Map<String, DateTime> remote) {
  final out = {...local};
  for (final e in remote.entries) {
    final l = out[e.key];
    if (l == null || e.value.isBefore(l)) out[e.key] = e.value;
  }
  return out;
}

Map<String, DateTime> bookmarksFromRows(QuranMeta meta, List<dynamic> rows) => {
      for (final r in rows)
        if (r is Map && r['ayah_id'] is int)
          if (ayahFromDbId(meta, r['ayah_id'] as int) case final ref?)
            ref.key: DateTime.tryParse('${r['created_at']}')?.toLocal() ?? DateTime.now(),
    };

({Map<String, DateTime> ayahs, Set<String> duas}) favoritesFromRows(List<dynamic> rows) {
  final ayahs = <String, DateTime>{};
  final duas = <String>{};
  for (final r in rows) {
    if (r is! Map) continue;
    final ref = '${r['item_ref']}';
    if (r['kind'] == 'ayah' && AyahRef.parse(ref) != null) {
      ayahs[ref] = DateTime.tryParse('${r['created_at']}')?.toLocal() ?? DateTime.now();
    } else if (r['kind'] == 'dua' && ref.isNotEmpty) {
      duas.add(ref);
    }
  }
  return (ayahs: ayahs, duas: duas);
}

/// Sessions not yet present locally (matched by dhikr + end time).
List<TasbihSession> mergeTasbih(List<TasbihSession> local, List<dynamic> rows) {
  String key(String d, DateTime t) => '$d@${t.toUtc().millisecondsSinceEpoch ~/ 1000}';
  final seen = {for (final h in local) key(h.dhikrId, h.endedAt)};
  final out = [...local];
  for (final r in rows) {
    if (r is! Map) continue;
    final t = DateTime.tryParse('${r['ended_at']}');
    final d = r['dhikr_id'];
    final c = r['count'];
    if (t == null || d is! String || c is! int) continue;
    if (seen.add(key(d, t))) {
      out.add(TasbihSession(dhikrId: d, count: c, target: (r['target'] as int?) ?? 0, endedAt: t.toLocal()));
    }
  }
  out.sort((a, b) => a.endedAt.compareTo(b.endedAt));
  return out;
}

PrayerSettings prayerSettingsFromRow(Map<String, dynamic> r) {
  final adj = <PrayerName, int>{};
  if (r['adjustments'] case final Map m) {
    for (final e in m.entries) {
      final p = PrayerName.values.asNameMap()[e.key];
      if (p != null && e.value is int) adj[p] = (e.value as int).clamp(-30, 30);
    }
  }
  return PrayerSettings(
    method: enumFromSnake(CalcMethod.values, r['method']) ?? CalcMethod.muslimWorldLeague,
    asr: enumFromSnake(AsrMethod.values, r['asr']) ?? AsrMethod.standard,
    highLatRule: enumFromSnake(HighLatRule.values, r['high_lat']) ?? HighLatRule.twilightAngle,
    adjustments: adj,
  );
}

SirajThemeId? themeFromRow(Map<String, dynamic> r) => SirajThemeId.values.asNameMap()[r['theme']];
