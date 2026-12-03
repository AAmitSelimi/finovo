import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/features/hifz/hifz_quiz.dart';
import 'package:siraj/features/hifz/hifz_state.dart';
import 'package:siraj/features/notifications/notification_settings.dart';
import 'package:siraj/features/prayer/domain/prayer_calculator.dart';
import 'package:siraj/features/prayer/domain/prayer_models.dart';
import 'package:siraj/features/prayer/tracker/prayer_log.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';
import 'package:siraj/features/quran/tools/ayah_notes.dart';
import 'package:siraj/features/quran/tools/similar_ayahs.dart';

Object? _json(String path) => jsonDecode(File(path).readAsStringSync());

void main() {
  final meta = QuranMeta.fromJson(_json('assets/quran/meta.json')! as Map<String, dynamic>);
  final arabic = [
    for (final s in _json('assets/quran/quran_uthmani.json')! as List) [for (final v in s as List) v as String],
  ];
  String text(AyahRef r) => arabic[r.surah - 1][r.ayah - 1];
  final similarRaw = _json('assets/quran/similar.json')! as Map<String, dynamic>;
  final similar = {for (final e in similarRaw.entries) e.key: [for (final k in e.value as List) AyahRef.parse(k as String)!]};

  group('similar verses (mutashabihat)', () {
    test('every reference is valid and the relation is symmetric', () {
      expect(similar.length, greaterThan(300));
      for (final e in similar.entries) {
        final a = AyahRef.parse(e.key)!;
        expect(meta.isValid(a), isTrue, reason: e.key);
        for (final b in e.value) {
          expect(meta.isValid(b), isTrue, reason: '$b');
          expect(similar[b.key], contains(a), reason: '$a <-> $b');
          expect(text(a) == text(b), isFalse, reason: 'identical repeats are excluded: $a $b');
        }
      }
    });

    test('finds the classic pair 2:48 / 2:123', () {
      expect(similar['2:48'], contains(const AyahRef(2, 123)));
    });

    test('word diff never changes the verse text', () {
      for (final e in similar.entries.take(80)) {
        final a = text(AyahRef.parse(e.key)!);
        for (final b in e.value) {
          final d = diffWords(a, text(b));
          final r = diffWords(text(b), a);
          expect(d.map((w) => w.text).join(' '), a);
          expect(r.map((w) => w.text).join(' '), text(b));
          // A verse may be contained word for word in a longer one (1:1 in 27:30):
          // then only the longer side shows a difference.
          expect(d.any((w) => w.differs) || r.any((w) => w.differs), isTrue, reason: '${e.key} / $b');
          expect(d.every((w) => w.differs), isFalse);
        }
      }
    });
  });

  group('hifz', () {
    final day = DateTime(2026, 12, 3);
    test('spaced repetition grows intervals and resets on "again"', () {
      var c = HifzCard(due: day);
      c = c.review(Recall.good, day);
      expect(c.interval, 1);
      c = c.review(Recall.good, day);
      expect(c.interval, 3);
      c = c.review(Recall.good, day);
      expect(c.interval, 8); // 3 × 2.5 rounded
      expect(c.due, DateTime(2026, 12, 11));
      final easy = c.review(Recall.easy, day);
      expect(easy.interval, greaterThan(20));
      final again = c.review(Recall.again, day);
      expect(again.interval, 0);
      expect(again.due, day);
      expect(again.lapses, 1);
      expect(again.ease, lessThan(c.ease));
    });

    test('ranges and cards survive a JSON round trip; due list is in mushaf order', () {
      final s = HifzState(ranges: const [HifzRange(114, 1, 6)], cards: {
        '114:2': HifzCard(due: day),
        '114:1': HifzCard(due: day),
        '114:3': HifzCard(due: day.add(const Duration(days: 4)), interval: 4),
      });
      final back = HifzState.fromJson(jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>);
      expect(back.ranges.single.key, '114:1-6');
      expect(back.due(day), [const AyahRef(114, 1), const AyahRef(114, 2)]);
      expect(back.cards['114:3']!.interval, 4);
      expect(HifzRange.parse('2:5-3'), isNull);
    });

    test('adding and removing ranges keeps cards that another range still covers', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final c = ProviderContainer(overrides: [sharedPrefsProvider.overrideWithValue(prefs)]);
      addTearDown(c.dispose);
      final ctl = c.read(hifzProvider.notifier);
      await ctl.addRange(const HifzRange(2, 1, 5), day);
      await ctl.addRange(const HifzRange(2, 4, 7), day);
      expect(c.read(hifzProvider).cards.length, 7);
      await ctl.removeRange(const HifzRange(2, 1, 5));
      expect(c.read(hifzProvider).cards.keys, unorderedEquals(['2:4', '2:5', '2:6', '2:7']));
      expect(jsonDecode(prefs.getString(PrefKeys.hifz)!)['ranges'], ['2:4-7']);
    });

    test('quiz questions use verbatim verse text and the answers are correct', () {
      final qs = buildHifzQuiz(
        arabic: arabic,
        meta: meta,
        ranges: const [HifzRange(2, 40, 50), HifzRange(112, 1, 4)],
        similar: similar,
        count: 12,
        random: Random(7),
      );
      expect(qs.length, 12);
      expect(qs.map((q) => q.kind).toSet().length, greaterThan(1));
      for (final q in qs) {
        expect(q.options.length, 4);
        expect(q.options.toSet().length, 4);
        switch (q.kind) {
          case HifzQuestionKind.nextAyah:
            expect(q.options[q.correct], text(AyahRef(q.ayah.surah, q.ayah.ayah + 1)));
            for (var i = 0; i < 4; i++) {
              expect(q.options[i], text(q.optionRefs[i]));
            }
          case HifzQuestionKind.whichSurah:
            expect(q.options[q.correct], '${q.ayah.surah}');
          case HifzQuestionKind.missingWord:
            expect(q.options[q.correct], text(q.ayah).split(' ')[q.blankIndex!]);
          case HifzQuestionKind.verseStart || HifzQuestionKind.verseEnd || HifzQuestionKind.order:
            fail('not requested by default');
        }
      }
    });
  });

  group('prayer diary', () {
    final today = DateTime(2026, 12, 3);
    test('qada = earlier + missed in the diary − made up, never negative', () async {
      SharedPreferences.setMockInitialValues({});
      final prefs = await SharedPreferences.getInstance();
      final c = ProviderContainer(overrides: [sharedPrefsProvider.overrideWithValue(prefs)]);
      addTearDown(c.dispose);
      final ctl = c.read(prayerLogProvider.notifier);
      await ctl.setMark(today, PrayerName.fajr, PrayerMark.missed);
      await ctl.setMark(today.subtract(const Duration(days: 1)), PrayerName.fajr, PrayerMark.missed);
      await ctl.setMark(today, PrayerName.dhuhr, PrayerMark.jamaah);
      await ctl.setMark(today, PrayerName.asr, PrayerMark.late);
      await ctl.setEarlier(PrayerName.fajr, 3);
      await ctl.addDone(PrayerName.fajr, 1);
      var log = c.read(prayerLogProvider);
      expect(log.outstanding(PrayerName.fajr), 4);
      expect(log.outstanding(PrayerName.isha), 0);
      await ctl.addDone(PrayerName.isha, 1); // nothing owed: ignored
      expect(c.read(prayerLogProvider).qadaDone[PrayerName.isha], isNull);
      final s = log.summary(today, 7);
      expect(s, (prayed: 2, onTime: 1, missed: 2, logged: 4));
      // Tapping the same mark again clears it.
      await ctl.setMark(today, PrayerName.fajr, PrayerMark.missed);
      log = c.read(prayerLogProvider);
      expect(log.mark(today, PrayerName.fajr), isNull);
      final back = PrayerLog.fromJson(jsonDecode(prefs.getString(PrefKeys.prayerLog)!) as Map<String, dynamic>);
      expect(back.outstanding(PrayerName.fajr), 3);
      expect(back.mark(today, PrayerName.dhuhr), PrayerMark.jamaah);
    });
  });

  group('end-of-time warnings', () {
    const loc = SavedLocation(name: 'Mönchengladbach', latitude: 51.1805, longitude: 6.4428, source: LocationSource.city);
    const ps = PrayerSettings();
    test('Fajr warns before sunrise, Asr before sunset, only inside the prayer window', () {
      final now = DateTime(2026, 12, 3, 0, 1);
      final plan = planNotifications(
        location: loc,
        prayerSettings: ps,
        settings: const NotificationSettings(
          enabled: true,
          alerts: {
            PrayerName.fajr: PrayerAlert(enabled: false),
            PrayerName.dhuhr: PrayerAlert(enabled: false),
            PrayerName.asr: PrayerAlert(enabled: false),
            PrayerName.maghrib: PrayerAlert(enabled: false),
            PrayerName.isha: PrayerAlert(enabled: false),
          },
          endWarnings: {PrayerName.fajr: 20, PrayerName.asr: 15},
        ),
        now: now,
        days: 1,
      );
      final t = PrayerCalculator.forDay(loc, ps, now);
      expect(plan.length, 2);
      final fajr = plan.firstWhere((n) => n.prayer == PrayerName.fajr);
      expect(fajr.endsAt, t[PrayerName.sunrise]);
      expect(fajr.time, t[PrayerName.sunrise].subtract(const Duration(minutes: 20)));
      final asr = plan.firstWhere((n) => n.prayer == PrayerName.asr);
      expect(asr.endsAt, t[PrayerName.maghrib]);
      expect(asr.time, t[PrayerName.maghrib].subtract(const Duration(minutes: 15)));
      expect(plan.map((n) => n.id).toSet().length, 2);
    });

    test('settings round trip and default off', () {
      expect(const NotificationSettings().endWarning(PrayerName.fajr), 0);
      final s = NotificationSettings.fromJson(
          jsonDecode(jsonEncode(const NotificationSettings(endWarnings: {PrayerName.asr: 30}).toJson())) as Map<String, dynamic>);
      expect(s.endWarning(PrayerName.asr), 30);
      expect(s.endWarning(PrayerName.fajr), 0);
    });
  });

  test('ayah notes are private, trimmed and removable', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();
    final c = ProviderContainer(overrides: [sharedPrefsProvider.overrideWithValue(prefs)]);
    addTearDown(c.dispose);
    final ctl = c.read(ayahNotesProvider.notifier);
    await ctl.setNote(const AyahRef(94, 6), '  Trost in schweren Zeiten  ');
    expect(c.read(ayahNotesProvider)['94:6']!.text, 'Trost in schweren Zeiten');
    expect(prefs.getString(PrefKeys.ayahNotes), contains('94:6'));
    await ctl.setNote(const AyahRef(94, 6), '   ');
    expect(c.read(ayahNotesProvider), isEmpty);
  });
}
