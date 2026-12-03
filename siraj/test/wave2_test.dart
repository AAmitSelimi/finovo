import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/features/hifz/hifz_state.dart';
import 'package:siraj/features/personal/personal_records.dart';
import 'package:siraj/features/personal/personal_screens.dart';
import 'package:siraj/features/prayer/domain/prayer_calculator.dart';
import 'package:siraj/features/prayer/domain/prayer_ics.dart';
import 'package:siraj/features/prayer/domain/prayer_models.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';
import 'package:siraj/features/quran/khatm/khatm_plan.dart';

Future<ProviderContainer> _container() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final c = ProviderContainer(overrides: [sharedPrefsProvider.overrideWithValue(prefs)]);
  addTearDown(c.dispose);
  return c;
}

void main() {
  final day1 = DateTime(2026, 12, 3);
  DateTime d(int n) => day1.add(Duration(days: n));

  group('khatm plan', () {
    test('splits the remaining pages over the remaining days', () {
      final p = KhatmPlan(start: day1, target: d(29)); // 30 days
      final t = p.today(day1);
      expect((t.fromPage, t.toPage), (1, 21)); // ceil(604 / 30)
      expect(p.daysLeft(day1), 30);
      // Reading the portion completes today; tomorrow starts at page 22.
      final p2 = p.withProgress(day1, 21);
      expect(p2.today(day1).complete, isTrue);
      expect(p2.today(d(1)).fromPage, 22);
      expect(p2.today(d(1)).toPage, 22 + (583 / 29).ceil() - 1);
    });

    test('re-plans after missed days and catches up after the target date', () {
      final p = KhatmPlan(start: day1, target: d(29)).withProgress(day1, 21);
      // Nine days missed: 583 pages left for 20 days.
      final t = p.today(d(10));
      expect(t.fromPage, 22);
      expect(t.pages, (583 / 20).ceil());
      // After the target date everything left is due "today".
      expect(p.overdue(d(40)), isTrue);
      expect(p.today(d(40)).toPage, 604);
      expect(p.withProgress(d(40), 604).finished, isTrue);
      expect(p.withProgress(d(40), 604).overdue(d(40)), isFalse);
    });

    test('controller: continue an earlier khatm, progress never goes backwards, undo, persistence', () async {
      final c = await _container();
      final ctl = c.read(khatmProvider.notifier);
      await ctl.start(day1, d(9), alreadyRead: 304); // 300 pages left in 10 days
      var p = c.read(khatmProvider)!;
      expect(p.today(day1).fromPage, 305);
      expect(p.today(day1).pages, 30);
      await ctl.readUpTo(day1, 320);
      await ctl.readUpTo(day1, 310); // ignored
      p = c.read(khatmProvider)!;
      expect(p.pagesDone, 320);
      final prefs = await SharedPreferences.getInstance();
      expect(KhatmPlan.fromJson(jsonDecode(prefs.getString(PrefKeys.khatm)!) as Map<String, dynamic>)!.pagesDone, 320);
      await ctl.undoToday(day1);
      expect(c.read(khatmProvider)!.pagesDone, 304);
      await ctl.stop();
      expect(c.read(khatmProvider), isNull);
      expect(prefs.getString(PrefKeys.khatm), isNull);
    });
  });

  test('hifz exercise hides every second word and never alters the visible words', () {
    const verse = 'قُلْ هُوَ ٱللَّهُ أَحَدٌ';
    final m = alternateWordMask(verse);
    expect(m, ['قُلْ', null, 'ٱللَّهُ', null]);
    final words = verse.split(' ');
    for (final (i, w) in m.indexed) {
      if (w != null) expect(w, words[i]);
    }
  });

  group('prayer times calendar file', () {
    const loc = SavedLocation(name: 'Mönchengladbach', latitude: 51.1805, longitude: 6.4428, source: LocationSource.city);
    const ps = PrayerSettings();
    test('one event per selected prayer and day, at the calculated times', () {
      final ics = prayerTimesIcs(
        location: loc,
        settings: ps,
        from: day1,
        days: 3,
        minutes: 15,
        title: (p) => p == PrayerName.asr ? 'Asr, kurz; bitte' : p.name,
        stamp: DateTime.utc(2026, 12, 3, 12),
      );
      expect(ics, startsWith('BEGIN:VCALENDAR\r\n'));
      expect(ics, endsWith('END:VCALENDAR\r\n'));
      expect('BEGIN:VEVENT'.allMatches(ics).length, 15);
      expect(ics, contains(r'SUMMARY:Asr\, kurz\; bitte'));
      final fajr = PrayerCalculator.forDay(loc, ps, day1)[PrayerName.fajr].toUtc();
      String f(DateTime u) =>
          '${u.year}${u.month.toString().padLeft(2, '0')}${u.day.toString().padLeft(2, '0')}T${u.hour.toString().padLeft(2, '0')}${u.minute.toString().padLeft(2, '0')}${u.second.toString().padLeft(2, '0')}Z';
      expect(ics, contains('DTSTART:${f(fajr)}'));
      expect(ics, contains('DTEND:${f(fajr.add(const Duration(minutes: 15)))}'));
      // UIDs are unique, so re-importing updates instead of duplicating.
      final uids = RegExp(r'UID:(\S+)').allMatches(ics).map((m) => m[1]).toList();
      expect(uids.toSet().length, uids.length);
    });

    test('only the selected prayers are exported', () {
      final ics = prayerTimesIcs(
        location: loc,
        settings: ps,
        from: day1,
        days: 2,
        minutes: 10,
        prayers: {PrayerName.dhuhr, PrayerName.asr},
        title: (_) => 'Busy',
        stamp: day1,
      );
      expect('BEGIN:VEVENT'.allMatches(ics).length, 4);
      expect(ics, isNot(contains('siraj-fajr')));
    });
  });

  group('personal records', () {
    test('amounts accept comma or dot and reject nonsense', () {
      expect(parseAmount('12,50'), 12.5);
      expect(parseAmount(' 1 000.5 '), 1000.5);
      expect(parseAmount('0'), isNull);
      expect(parseAmount('abc'), isNull);
    });

    test('debts: partial and full repayment, totals per currency, persistence', () async {
      final c = await _container();
      final ctl = c.read(debtsProvider.notifier);
      await ctl.put(Debt(id: 'a', owedToMe: true, person: 'Ali', amount: 100, currency: 'EUR', date: day1, due: d(5)));
      await ctl.put(Debt(id: 'b', owedToMe: true, person: 'Sara', amount: 50, currency: 'CHF', date: day1));
      await ctl.put(Debt(id: 'c', owedToMe: false, person: 'Bank', amount: 20, currency: 'EUR', date: day1));
      await ctl.repay('a', 30);
      var a = c.read(debtsProvider).firstWhere((x) => x.id == 'a');
      expect(a.outstanding, 70);
      expect(a.status, DebtStatus.open);
      expect(a.overdue(d(6)), isTrue);
      expect(openTotals(c.read(debtsProvider), owedToMe: true), {'EUR': 70, 'CHF': 50});
      expect(openTotals(c.read(debtsProvider), owedToMe: false), {'EUR': 20});
      await ctl.repay('a', 500); // capped at the amount
      a = c.read(debtsProvider).firstWhere((x) => x.id == 'a');
      expect(a.status, DebtStatus.repaid);
      expect(a.paid, 100);
      await ctl.setStatus('b', DebtStatus.forgiven);
      expect(openTotals(c.read(debtsProvider), owedToMe: true), isEmpty);
      final prefs = await SharedPreferences.getInstance();
      final back = [for (final j in (jsonDecode(prefs.getString(PrefKeys.debts)!)['debts'] as List)) Debt.fromJson(j)!];
      expect(back.map((x) => (x.id, x.status)).toSet(), {('a', DebtStatus.repaid), ('b', DebtStatus.forgiven), ('c', DebtStatus.open)});
    });

    test('sadaqah: year totals and a CSV with quoted fields', () async {
      final c = await _container();
      final ctl = c.read(sadaqahProvider.notifier);
      await ctl.put(Donation(id: '1', date: DateTime(2026, 3, 1), amount: 50, currency: 'EUR', recipient: 'Moschee "Al-Nur"', receipt: true));
      await ctl.put(Donation(id: '2', date: DateTime(2026, 5, 1), amount: 20, currency: 'EUR', note: 'bar; Ramadan'));
      await ctl.put(Donation(id: '3', date: DateTime(2025, 5, 1), amount: 99, currency: 'EUR'));
      final t = yearTotals(c.read(sadaqahProvider), 2026);
      expect(t.all, {'EUR': 70});
      expect(t.withReceipt, {'EUR': 50});
      final csv = donationsCsv(c.read(sadaqahProvider), 2026).split('\n');
      expect(csv.length, 3);
      expect(csv[1], '2026-03-01;50.00;EUR;"Moschee ""Al-Nur""";yes;""');
      expect(csv[2], '2026-05-01;20.00;EUR;"";no;"bar; Ramadan"');
      expect(utf8Bom('ä').take(3), [0xEF, 0xBB, 0xBF]);
    });

    test('journal: newest first, empty text deletes, linked ayah kept', () async {
      final c = await _container();
      final ctl = c.read(journalProvider.notifier);
      await ctl.put(JournalEntry(id: 'x', at: d(0), text: 'Erster Gedanke', ayah: const AyahRef(94, 6)));
      await ctl.put(JournalEntry(id: 'y', at: d(1), text: 'Zweiter'));
      expect(c.read(journalProvider).map((e) => e.id), ['y', 'x']);
      expect(c.read(journalProvider).last.ayah, const AyahRef(94, 6));
      await ctl.put(JournalEntry(id: 'y', at: d(1), text: '   '));
      expect(c.read(journalProvider).map((e) => e.id), ['x']);
      final prefs = await SharedPreferences.getInstance();
      expect(exportAllLocalData(prefs).keys, contains('journal')); // included in the GDPR export
    });
  });
}
