import 'package:hijri/hijri_calendar.dart';

import 'hijri.dart';

/// Gregorian date of a Hijri date, consistent with [toHijri] for the same
/// [offsetDays] (Umm al-Qura tables).
DateTime gregorianOf(int year, int month, int day, {int offsetDays = 0}) {
  final g = HijriCalendar().hijriToGregorian(year, month, day);
  return DateTime(g.year, g.month, g.day).subtract(Duration(days: offsetDays));
}

int hijriMonthLength(int year, int month) => HijriCalendar().getDaysInMonth(year, month);

/// (year, month) shifted by [delta] months.
(int, int) addHijriMonths(int year, int month, int delta) {
  final i = year * 12 + (month - 1) + delta;
  return (i ~/ 12, i % 12 + 1);
}

/// Days of a Hijri month with their Gregorian dates.
List<(int, DateTime)> hijriMonthDays(int year, int month, {int offsetDays = 0}) {
  final first = gregorianOf(year, month, 1, offsetDays: offsetDays);
  return [
    for (var d = 1; d <= hijriMonthLength(year, month); d++) (d, DateTime(first.year, first.month, first.day + d - 1)),
  ];
}

enum IslamicDay { newYear, ashura, ramadan, eidAlFitr, arafah, eidAlAdha }

/// Fixed Hijri dates of the generally agreed days (no disputed occasions).
const islamicDayDates = {
  IslamicDay.newYear: (1, 1),
  IslamicDay.ashura: (1, 10),
  IslamicDay.ramadan: (9, 1),
  IslamicDay.eidAlFitr: (10, 1),
  IslamicDay.arafah: (12, 9),
  IslamicDay.eidAlAdha: (12, 10),
};

List<(IslamicDay, DateTime)> importantDays(int hijriYear, {int offsetDays = 0}) => [
      for (final e in islamicDayDates.entries)
        (e.key, gregorianOf(hijriYear, e.value.$1, e.value.$2, offsetDays: offsetDays)),
    ];
