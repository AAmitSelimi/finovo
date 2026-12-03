import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/features/calendar/islamic_calendar.dart';
import 'package:siraj/features/calendar/islamic_ics.dart';
import 'package:siraj/features/content/content_models.dart';
import 'package:siraj/features/hifz/hifz_state.dart';
import 'package:siraj/features/learn/dua_memo.dart';
import 'package:siraj/features/notifications/notification_settings.dart';
import 'package:siraj/features/personal/habits.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';

Future<ProviderContainer> _container() async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final c = ProviderContainer(overrides: [sharedPrefsProvider.overrideWithValue(prefs)]);
  addTearDown(c.dispose);
  return c;
}

void main() {
  final today = DateTime(2026, 12, 3);

  test('hifz groups: sabaq = never recalled, manzil = held three weeks, sabqi = in between', () {
    final s = HifzState(ranges: const [HifzRange(112, 1, 4)], cards: {
      '112:1': HifzCard(due: today),
      '112:2': HifzCard(due: today, interval: 3, reps: 2),
      '112:3': HifzCard(due: today, interval: 25, reps: 5),
      '112:4': HifzCard(due: today.add(const Duration(days: 9)), interval: 9, reps: 3),
    });
    expect(hifzGroupOf(s.cards['112:1']!), HifzGroup.sabaq);
    expect(hifzGroupOf(s.cards['112:2']!), HifzGroup.sabqi);
    expect(hifzGroupOf(s.cards['112:3']!), HifzGroup.manzil);
    expect(s.dueIn(today, HifzGroup.sabqi), [const AyahRef(112, 2)]);
    expect(s.dueIn(today, null).length, 3);
    expect(s.groupCounts(), {HifzGroup.sabaq: 1, HifzGroup.sabqi: 2, HifzGroup.manzil: 1});
  });

  group('hifz reminder', () {
    test('only on days with due verses, at the chosen time, never in the past', () {
      final now = DateTime(2026, 12, 3, 21, 0); // after today's 20:00
      final plan = planHifzReminders(
        dueDates: [DateTime(2026, 12, 1), DateTime(2026, 12, 5), DateTime(2026, 12, 5)],
        minuteOfDay: 20 * 60,
        now: now,
      );
      // 4 Dec: 1 due (the overdue one); 5 Dec onward: 3 due. Today 20:00 has passed.
      expect(plan.first.time, DateTime(2026, 12, 4, 20));
      expect(plan.first.hifzDue, 1);
      expect(plan[1].time, DateTime(2026, 12, 5, 20));
      expect(plan[1].hifzDue, 3);
      expect(plan.length, 6);
      expect(plan.every((n) => n.prayer == null && n.id >= 9000), isTrue);
      expect(planHifzReminders(dueDates: const [], minuteOfDay: 600, now: now), isEmpty);
    });

    test('setting survives JSON and other changes', () {
      var s = const NotificationSettings(enabled: true).withHifzReminder(19 * 60 + 30);
      s = s.copyWith(endWarnings: {});
      final back = NotificationSettings.fromJson(jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>);
      expect(back.hifzReminder, 1170);
      expect(NotificationSettings.fromJson(const {'hifz': 5000}).hifzReminder, isNull);
      expect(back.withHifzReminder(null).hifzReminder, isNull);
    });
  });

  test('Islamic days calendar file: all-day events matching the in-app calendar', () {
    final ics = islamicDaysIcs(
      fromYear: 1448,
      years: 3,
      offsetDays: 1,
      title: (d) => d.name,
      note: 'Umm al-Qura; sighting may differ, by a day',
      stamp: DateTime.utc(2026, 12, 3),
    );
    expect('BEGIN:VEVENT'.allMatches(ics).length, 18);
    final fitr = gregorianOf(1448, 10, 1, offsetDays: 1);
    String d(DateTime x) => '${x.year}${x.month.toString().padLeft(2, '0')}${x.day.toString().padLeft(2, '0')}';
    expect(ics, contains('DTSTART;VALUE=DATE:${d(fitr)}'));
    expect(ics, contains('SUMMARY:eidAlFitr 1448'));
    expect(ics, contains(r'DESCRIPTION:Umm al-Qura\; sighting may differ\, by a day'));
    expect(ics.split('\r\n').where((l) => l.startsWith('UID:')).toSet().length, 18);
  });

  test('dua memorisation: toggle, due list in library order, review schedules the next date', () async {
    final c = await _container();
    final ctl = c.read(duaMemoProvider.notifier);
    const lib = [
      Dua(id: 'a', category: 'x', also: [], kind: DuaKind.hadith, repeat: 1),
      Dua(id: 'b', category: 'x', also: [], kind: DuaKind.hadith, repeat: 1),
    ];
    await ctl.toggle('b', today);
    await ctl.toggle('a', today);
    expect(dueDuas(c.read(duaMemoProvider), lib, today), ['a', 'b']);
    await ctl.review('a', Recall.good, today);
    expect(dueDuas(c.read(duaMemoProvider), lib, today), ['b']);
    expect(c.read(duaMemoProvider)['a']!.due, DateTime(2026, 12, 4));
    await ctl.toggle('b', today); // remove
    expect(c.read(duaMemoProvider).keys, ['a']);
    final prefs = await SharedPreferences.getInstance();
    expect((jsonDecode(prefs.getString(PrefKeys.duaMemo)!) as Map).keys, ['a']);
  });

  test('habits: days done without streaks, removing a habit removes its history', () async {
    final c = await _container();
    final ctl = c.read(habitsProvider.notifier);
    await ctl.add('  Siwak ', today);
    await ctl.add('', today); // ignored
    final id = c.read(habitsProvider).habits.single.id;
    expect(c.read(habitsProvider).habits.single.name, 'Siwak');
    for (final back in [0, 1, 3, 10]) {
      await ctl.toggle(id, today.subtract(Duration(days: back)));
    }
    await ctl.toggle(id, today.subtract(const Duration(days: 1))); // un-tick
    var s = c.read(habitsProvider);
    expect(s.daysDone(id, today, 7), 2);
    expect(s.daysDone(id, today, 30), 3);
    final back = HabitsState.fromJson(jsonDecode(jsonEncode(s.toJson())) as Map<String, dynamic>);
    expect(back.daysDone(id, today, 30), 3);
    await ctl.remove(id);
    s = c.read(habitsProvider);
    expect(s.habits, isEmpty);
    expect(s.toJson()['log'], isEmpty);
  });
}
