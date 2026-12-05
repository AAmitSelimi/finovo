import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:siraj/core/backend/supabase_config.dart';
import 'package:siraj/core/design/siraj_tokens.dart';
import 'package:siraj/core/theme/theme_controller.dart';
import 'package:siraj/features/account/account_screen.dart' show isValidEmail;
import 'package:siraj/features/account/sync_mapping.dart';
import 'package:siraj/features/ai/knowledge_index.dart';
import 'package:siraj/features/content/content_models.dart';
import 'package:siraj/features/home/ayah_share.dart';
import 'package:siraj/features/kids/kids_data.dart';
import 'package:siraj/features/kids/kids_quiz.dart';
import 'package:siraj/features/kids/kids_state.dart';
import 'package:siraj/features/notifications/notification_settings.dart';
import 'package:siraj/features/prayer/domain/prayer_models.dart';
import 'package:siraj/features/quran/audio/reciters.dart';
import 'package:siraj/features/quran/data/quran_user_state.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';
import 'package:siraj/features/quran/domain/quran_search.dart';
import 'package:siraj/features/ramadan/ramadan_logic.dart';
import 'package:siraj/features/tasbih/tasbih_controller.dart';

Object? _json(String path) => jsonDecode(File(path).readAsStringSync());
List<List<String>> _table(String path) => [
      for (final s in _json(path)! as List) [for (final v in s as List) v as String],
    ];

void main() {
  final meta = QuranMeta.fromJson(_json('assets/quran/meta.json')! as Map<String, dynamic>);
  final lib = ContentLibrary.fromJson(
    duas: _json('assets/content/duas.json')! as Map<String, dynamic>,
    hadith: _json('assets/content/hadith.json')! as Map<String, dynamic>,
    lessons: _json('assets/content/lessons.json')! as List<dynamic>,
    nawawi: _json('assets/content/nawawi.json')! as List<dynamic>,
    prophets: _json('assets/content/prophets.json')! as List<dynamic>,
  );
  bool validAyah(int s, int a) => s >= 1 && s <= 114 && a >= 1 && a <= meta.surah(s).ayahCount;

  group('religious content integrity', () {
    test('content assets match their recorded SHA-256 checksums', () {
      final sources = _json('assets/content/SOURCES.json')! as Map<String, dynamic>;
      final sums = sources['checksums'] as Map<String, dynamic>;
      expect(sums.keys, containsAll(['duas.json', 'hadith.json', 'lessons.json', 'nawawi.json', 'prophets.json']));
      for (final e in sums.entries) {
        final digest = sha256.convert(File('assets/content/${e.key}').readAsBytesSync()).toString();
        expect(digest, e.value, reason: '${e.key} was modified outside the content pipeline');
      }
    });

    test('every hadith dua is a verbatim excerpt of its cited hadith', () {
      final hadithDuas = lib.duas.where((d) => d.kind == DuaKind.hadith).toList();
      expect(hadithDuas, hasLength(32));
      for (final d in hadithDuas) {
        final h = lib.hadith[d.ref];
        expect(h, isNotNull, reason: '${d.id}: missing source ${d.ref}');
        // Only invisible RLM direction marks (U+200F) are dropped; every visible character is verbatim.
        // A passage that is not recited (e.g. the Prophet's ﷺ explanation inside the tashahhud hadith)
        // is left out as ' … '; every remaining part is verbatim and in the original order.
        final src = h!.ar.replaceAll('\u200f', '');
        var from = 0;
        for (final part in d.ar!.split(' … ')) {
          final at = src.indexOf(part, from);
          expect(at, greaterThanOrEqualTo(0), reason: '${d.id}: Arabic not found verbatim (in order) in ${d.ref}');
          from = at + part.length;
        }
      }
    });

    test('every Quran dua, lesson reference and prophet reference points to a real ayah', () {
      for (final d in lib.duas.where((d) => d.kind == DuaKind.quran)) {
        expect(d.ayahs, isNotEmpty);
        for (final (s, a) in d.ayahs) {
          expect(validAyah(s, a), isTrue, reason: '${d.id} -> $s:$a');
        }
      }
      for (final l in lib.lessons) {
        for (final part in [l.intro, ...l.steps, ...l.madhab]) {
          for (final r in part.refs) {
            switch (r) {
              case QuranRef(:final surah, :final ayah):
                expect(validAyah(surah, ayah), isTrue, reason: '${l.id} -> $surah:$ayah');
              case HadithRef(:final key):
                expect(lib.hadith.containsKey(key), isTrue, reason: '${l.id} -> $key');
            }
          }
          if (part.dua != null) expect(lib.dua(part.dua!), isNotNull, reason: '${l.id} -> dua ${part.dua}');
        }
      }
      expect(lib.prophets, hasLength(25));
      for (final p in lib.prophets) {
        expect(validAyah(p.surah, p.ayah), isTrue, reason: p.id);
      }
    });

    test('ten dua categories, all non-empty; Ramadan duas available', () {
      expect(lib.categories.where((c) => c.id != 'ramadan'), hasLength(10));
      for (final c in lib.categories) {
        expect(lib.duasIn(c.id), isNotEmpty, reason: c.id);
      }
      expect(lib.duasIn('ramadan'), isNotEmpty);
    });
  });

  group('ramadan & zakat', () {
    test('Ramadan 1448 range is 29 or 30 consecutive days', () {
      final r = ramadanFor(DateTime(2026, 12, 3));
      expect(r.hijriYear, 1448);
      expect(r.days.length, inInclusiveRange(29, 30));
      for (var i = 1; i < r.days.length; i++) {
        expect(r.days[i].difference(r.days[i - 1]).inDays, 1);
      }
      // Umm al-Qura: 1 Ramadan 1448 ≈ 8 Feb 2027 (±1 day for sighting differences).
      expect(r.days.first.difference(DateTime(2027, 2, 8)).inDays.abs(), lessThanOrEqualTo(1));
    });

    test('zakat: 2.5% above the nisab, nothing below, honest when prices missing', () {
      final due = calculateZakat(const ZakatInput(cash: 10000, goldPricePerGram: 80));
      expect(due.nisab, closeTo(85 * 80, 1e-9));
      expect(due.due, isTrue);
      expect(due.amount, closeTo(250, 1e-9));
      final below = calculateZakat(const ZakatInput(cash: 5000, goldPricePerGram: 80));
      expect(below.due, isFalse);
      expect(below.amount, 0);
      final debts = calculateZakat(const ZakatInput(cash: 10000, debts: 20000, goldPricePerGram: 80));
      expect(debts.netAssets, 0);
      final missing = calculateZakat(const ZakatInput(cash: 10000));
      expect(missing.missingPrice, isTrue);
      expect(missing.due, isFalse);
      final silver = calculateZakat(const ZakatInput(cash: 1000, silverPricePerGram: 1, nisabBasis: NisabBasis.silver));
      expect(silver.nisab, 595);
      expect(silver.due, isTrue);
    });
  });

  group('adhan notification planner', () {
    const loc = SavedLocation(name: 'MG', latitude: 51.1805, longitude: 6.4428, source: LocationSource.city);
    test('disabled master switch plans nothing', () {
      expect(planNotifications(location: loc, prayerSettings: const PrayerSettings(), settings: const NotificationSettings(), now: DateTime(2026, 12, 3, 12)), isEmpty);
    });

    test('plans future prayers only, reminders before, unique ids, sunrise off by default', () {
      final now = DateTime(2026, 12, 3, 12);
      final plan = planNotifications(
        location: loc,
        prayerSettings: const PrayerSettings(),
        settings: const NotificationSettings(enabled: true, alerts: {PrayerName.isha: PrayerAlert(reminderMinutes: 10)}),
        now: now,
      );
      expect(plan, isNotEmpty);
      expect(plan.every((p) => p.time.isAfter(now)), isTrue);
      expect(plan.map((p) => p.id).toSet().length, plan.length);
      expect(plan.any((p) => p.prayer == PrayerName.sunrise), isFalse);
      expect(plan.length, lessThanOrEqualTo(60));
      final ishaMain = plan.firstWhere((p) => p.prayer == PrayerName.isha && p.reminderMinutes == 0);
      final ishaRem = plan.firstWhere((p) => p.prayer == PrayerName.isha && p.reminderMinutes == 10);
      expect(ishaMain.time.difference(ishaRem.time).inMinutes, 10);
      for (var i = 1; i < plan.length; i++) {
        expect(!plan[i].time.isBefore(plan[i - 1].time), isTrue);
      }
    });
  });

  group('quran search & audio', () {
    final arabic = _table('assets/quran/quran_uthmani.json');
    final de = _table('assets/quran/translations/de.json');

    test('direct references are parsed and validated', () {
      expect(parseReference('2:255', meta), const AyahRef(2, 255));
      expect(parseReference('2 255', meta), const AyahRef(2, 255));
      expect(parseReference('2:287', meta), isNull);
      expect(parseReference('115:1', meta), isNull);
    });

    test('Arabic search ignores diacritics; translation search is case-insensitive', () {
      final ar = searchQuran('الله لا اله الا هو الحي القيوم', arabic: arabic);
      expect(ar.map((h) => h.ref), contains(const AyahRef(2, 255)));
      final t = searchQuran('THRON', arabic: arabic, translation: de);
      expect(t, isNotEmpty);
      expect(t.every((h) => h.field == SearchField.translation), isTrue);
      expect(searchQuran('ab', arabic: arabic), isEmpty);
    });

    test('reciter URLs follow the EveryAyah SSSAAA scheme; playlist repeats', () {
      expect(ayahAudioUrl(reciters.first, 2, 255).toString(), 'https://everyayah.com/data/Alafasy_128kbps/002255.mp3');
      expect(reciterById('unknown').id, 'alafasy');
      expect(buildPlaylist(112, 3, 4, 2), [(112, 3), (112, 3), (112, 4), (112, 4)]);
      expect(buildPlaylist(1, 1, 7, 99).length, 70);
    });
  });

  group('SIRAJ AI (source-bound)', () {
    final index = KnowledgeIndex(buildDocs(lib: lib, lang: 'de', translation: _table('assets/quran/translations/de.json')));

    test('answers wudu questions from the wudu lesson, with differences between madhabs', () {
      final a = answer(index, lib, 'Wie mache ich Wudu?');
      expect(a.knowledge, isNotEmpty);
      expect(a.knowledge.first.doc.lessonId ?? a.knowledge.first.doc.id, contains('wudu'));
      expect(a.knowledge.every((h) => h.doc.kind != DocKind.ayah), isTrue);
      expect(answer(index, lib, 'Was bricht das Fasten?').knowledge.first.doc.id, 'fasting');
      expect(answer(index, lib, 'Dua vor dem Schlafen').knowledge.first.doc.id, 'before_sleep');
    });

    test('says "I don\'t know" instead of inventing for unrelated questions', () {
      // "morgen" (tomorrow) must not pull in morning duas; unknown words count against a match.
      for (final q in ['Wie ist der Bitcoin-Kurs morgen?', 'Wer gewinnt die Fußball-WM?', 'Rezept für Pizza']) {
        final a = answer(index, lib, q);
        expect(a.knowledge, isEmpty, reason: q);
        expect(a.ayahs, isEmpty, reason: q);
      }
    });

    test('every returned passage comes from the bundled library', () {
      final ids = {for (final d in index.docs) d.id};
      for (final q in ['Fasten Ramadan', 'Zakat Nisab', 'Bittgebet vor dem Schlafen', 'Gebet Niederwerfung']) {
        final a = answer(index, lib, q);
        for (final h in [...a.knowledge, ...a.ayahs]) {
          expect(ids, contains(h.doc.id));
        }
      }
    });
  });

  group('children\'s mode', () {
    test('PIN must be 4–6 digits and is stored salted & hashed', () {
      expect(isValidPin('1234'), isTrue);
      expect(isValidPin('123'), isFalse);
      expect(isValidPin('12a4'), isFalse);
      expect(isValidPin('1234567'), isFalse);
      final h = hashPin('1234', 'salt');
      expect(h, isNot(contains('1234')));
      expect(h, hashPin('1234', 'salt'));
      expect(h, isNot(hashPin('1234', 'other')));
    });

    test('quiz questions are generated from data and always answerable', () {
      final quiz = generateQuiz(meta: meta, prophets: lib.prophets, count: 12, seed: 7);
      expect(quiz, hasLength(12));
      expect(arabicAlphabet, hasLength(28));
      for (final q in quiz) {
        expect(q.options.toSet().length, q.options.length);
        expect(q.answer, inInclusiveRange(0, q.options.length - 1));
        if (q.kind == QuizKind.ayahCount) {
          final s = meta.surahs.firstWhere((s) => s.transliteration == q.prompt);
          expect(q.options[q.answer], '${s.ayahCount}');
        }
      }
    });
  });

  group('account sync mapping', () {
    test('enum labels match the Postgres enums', () {
      expect(snakeCase(CalcMethod.muslimWorldLeague.name), 'muslim_world_league');
      expect(snakeCase(CalcMethod.moonsightingCommittee.name), 'moonsighting_committee');
      expect(snakeCase(HighLatRule.seventhOfTheNight.name), 'seventh_of_the_night');
      expect(snakeCase(AutoThemeMode.prayerTimes.name), 'prayer_times');
      for (final m in CalcMethod.values) {
        expect(enumFromSnake(CalcMethod.values, snakeCase(m.name)), m);
      }
    });

    test('ayah ids round-trip through the 1-based global mushaf position', () {
      expect(ayahDbId(meta, const AyahRef(1, 1)), 1);
      expect(ayahDbId(meta, const AyahRef(2, 255)), 262);
      expect(ayahDbId(meta, const AyahRef(114, 6)), 6236);
      for (final id in [1, 7, 8, 262, 3000, 6236]) {
        expect(ayahDbId(meta, ayahFromDbId(meta, id)!), id);
      }
      expect(ayahFromDbId(meta, 0), isNull);
      expect(ayahFromDbId(meta, 6237), isNull);
    });

    test('rows carry the owner id, rounded coordinates and only valid refs', () {
      final loc = const SavedLocation(name: 'MG', latitude: 51.180549, longitude: 6.442812, source: LocationSource.gps);
      final p = prayerSettingsRow('u', const PrayerSettings(method: CalcMethod.ummAlQura, adjustments: {PrayerName.fajr: 2}), loc);
      expect(p['method'], 'umm_al_qura');
      expect(p['latitude'], 51.181);
      expect(p['longitude'], 6.443);
      expect(p['adjustments'], {'fajr': 2});
      final t = DateTime.utc(2026, 1, 1);
      final b = bookmarkRows('u', meta, {'2:255': t, 'bogus': t});
      expect(b, [{'user_id': 'u', 'ayah_id': 262, 'created_at': '2026-01-01T00:00:00.000Z'}]);
      final f = favoriteRows('u', {'1:1': t}, {'sayyid_istighfar'});
      expect(f.map((r) => '${r['kind']}:${r['item_ref']}'), ['ayah:1:1', 'dua:sayyid_istighfar']);
      final prefs = preferencesRow(
        uid: 'u',
        language: 'de',
        theme: const ThemeSettings(selected: SirajThemeId.heritage, auto: AutoThemeMode.prayerTimes),
        quran: const QuranUserState(fontSize: 99),
        dashboardHidden: const [],
        hijriOffset: 5,
      );
      expect(prefs['theme'], 'heritage');
      expect(prefs['auto_theme'], 'prayer_times');
      expect(prefs['quran_font_size'], 44);
      expect(prefs['hijri_offset'], 2);
    });

    test('merging never loses local data and keeps the earliest timestamp', () {
      final early = DateTime(2025);
      final late = DateTime(2026);
      final m = mergeRefTimes({'1:1': late, '2:2': late}, {'1:1': early, '3:3': late});
      expect(m, {'1:1': early, '2:2': late, '3:3': late});
      final local = [TasbihSession(dhikrId: 'a', count: 33, target: 33, endedAt: DateTime.utc(2026, 1, 1))];
      final merged = mergeTasbih(local, [
        {'dhikr_id': 'a', 'count': 33, 'target': 33, 'ended_at': '2026-01-01T00:00:00Z'}, // duplicate
        {'dhikr_id': 'b', 'count': 10, 'target': 0, 'ended_at': '2026-01-02T00:00:00Z'},
        {'dhikr_id': 'c', 'count': 'x', 'ended_at': 'nope'}, // malformed -> ignored
      ]);
      expect(merged.map((s) => s.dhikrId), ['a', 'b']);
      final favs = favoritesFromRows([
        {'kind': 'ayah', 'item_ref': '2:255', 'created_at': '2026-01-01T00:00:00Z'},
        {'kind': 'ayah', 'item_ref': 'x'},
        {'kind': 'dua', 'item_ref': 'sayyid_istighfar'},
      ]);
      expect(favs.ayahs.keys, ['2:255']);
      expect(favs.duas, {'sayyid_istighfar'});
      final ps = prayerSettingsFromRow({'method': 'moonsighting_committee', 'asr': 'hanafi', 'high_lat': 'bogus', 'adjustments': {'isha': 99}});
      expect(ps.method, CalcMethod.moonsightingCommittee);
      expect(ps.asr, AsrMethod.hanafi);
      expect(ps.highLatRule, HighLatRule.twilightAngle);
      expect(ps.adjustments[PrayerName.isha], 30);
    });

    test('backend config requires https URL and a key; emails are validated', () {
      expect(SupabaseConfig.isConfigured, isFalse); // tests run without dart-defines
      expect(SupabaseConfig.isValid('https://abc.supabase.co', 'x' * 40), isTrue);
      expect(SupabaseConfig.isValid('http://abc.supabase.co', 'x' * 40), isFalse);
      expect(SupabaseConfig.isValid('https://abc.supabase.co', ''), isFalse);
      expect(isValidEmail('a@b.de'), isTrue);
      expect(isValidEmail('a@b'), isFalse);
    });
  });
  test('every lesson text exists in all six app languages', () {
    final lessons = _json('assets/content/lessons.json')! as List;
    var count = 0;
    void check(Map m, String where) {
      for (final lang in ['de', 'en', 'ar', 'sq', 'it', 'tr']) {
        expect((m[lang] as String?)?.trim(), isNotEmpty, reason: '$where [$lang]');
      }
      count++;
    }
    for (final l in lessons.cast<Map>()) {
      check(l['title'] as Map, '${l['id']} title');
      check(l['intro'] as Map, '${l['id']} intro');
      for (final x in [...l['steps'] as List, ...(l['madhab'] as List? ?? const [])]) {
        check(x as Map, '${l['id']} step');
      }
    }
    expect(count, 80);
  });

  test('shared verse text contains the verbatim Quran text and reference', () {
    final arabic = _table('assets/quran/quran_uthmani.json');
    final verse = arabic[93][5];
    final text = ayahShareText(arabic: verse, translation: 'Gewiss, mit der Erschwernis ist Erleichterung.', reference: 'Sure Ash-Sharh (94:6)');
    expect(text.startsWith(verse), isTrue);
    expect(text, contains('94:6'));
    expect(ShareBackground.fromName('night'), ShareBackground.night);
    expect(ShareBackground.fromName(null), ShareBackground.emerald);
    for (final b in ShareBackground.values) {
      // Text colour must contrast with the background (WCAG AA for large text).
      final l1 = b.color.computeLuminance(), l2 = b.foreground.computeLuminance();
      final ratio = (l1 > l2 ? l1 + 0.05 : l2 + 0.05) / (l1 > l2 ? l2 + 0.05 : l1 + 0.05);
      expect(ratio, greaterThan(3), reason: b.name);
    }
  });
}
