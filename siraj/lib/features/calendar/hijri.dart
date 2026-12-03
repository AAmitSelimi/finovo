import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hijri/hijri_calendar.dart';

import '../../core/clock.dart';
import '../../core/storage/prefs.dart';

class HijriDate {
  const HijriDate(this.day, this.month, this.year);
  final int day;
  final int month;
  final int year;
}

/// Converts with the Umm al-Qura tables (hijri package). [offsetDays]
/// lets users align with local moon sighting (−2 … +2).
HijriDate toHijri(DateTime date, {int offsetDays = 0}) {
  final h = HijriCalendar.fromDate(
      DateTime(date.year, date.month, date.day).add(Duration(days: offsetDays)));
  return HijriDate(h.hDay, h.hMonth, h.hYear);
}

const _monthsLatin = [
  'Muharram', 'Safar', 'Rabīʿ al-Awwal', 'Rabīʿ ath-Thānī', 'Jumādā al-Ūlā',
  'Jumādā al-Ākhira', 'Rajab', 'Shaʿbān', 'Ramaḍān', 'Shawwāl', 'Dhū al-Qaʿda',
  'Dhū al-Ḥijja',
];
const _monthsArabic = [
  'مُحَرَّم', 'صَفَر', 'رَبِيع الأَوَّل', 'رَبِيع الآخِر', 'جُمَادَى الأُولَى',
  'جُمَادَى الآخِرَة', 'رَجَب', 'شَعْبَان', 'رَمَضَان', 'شَوَّال', 'ذُو القَعْدَة',
  'ذُو الحِجَّة',
];
const _monthsTurkish = [
  'Muharrem', 'Safer', 'Rebiülevvel', 'Rebiülahir', 'Cemaziyelevvel', 'Cemaziyelahir',
  'Recep', 'Şaban', 'Ramazan', 'Şevval', 'Zilkade', 'Zilhicce',
];
const _monthsAlbanian = [
  'Muharrem', 'Safer', 'Rebiul Evvel', 'Rebiul Ahir', 'Xhumadel Ula', 'Xhumadel Ahire',
  'Rexheb', 'Shaban', 'Ramazan', 'Sheval', 'Dhul Kade', 'Dhul Hixhe',
];

String hijriMonthName(int month, String lang) {
  final list = switch (lang) {
    'ar' => _monthsArabic,
    'tr' => _monthsTurkish,
    'sq' => _monthsAlbanian,
    _ => _monthsLatin,
  };
  return list[(month - 1).clamp(0, 11)];
}

String formatHijri(HijriDate h, String lang) {
  final suffix = lang == 'ar' ? 'هـ' : 'AH';
  final dot = lang == 'de' ? '.' : '';
  return '${h.day}$dot ${hijriMonthName(h.month, lang)} ${h.year} $suffix';
}

class HijriOffsetController extends Notifier<int> {
  @override
  int build() => (ref.watch(sharedPrefsProvider).getInt(PrefKeys.hijriOffset) ?? 0).clamp(-2, 2);

  Future<void> set(int v) async {
    state = v.clamp(-2, 2);
    await ref.read(sharedPrefsProvider).setInt(PrefKeys.hijriOffset, state);
  }
}

final hijriOffsetProvider = NotifierProvider<HijriOffsetController, int>(HijriOffsetController.new);

final todayHijriProvider = Provider<HijriDate>(
    (ref) => toHijri(ref.watch(todayProvider), offsetDays: ref.watch(hijriOffsetProvider)));
