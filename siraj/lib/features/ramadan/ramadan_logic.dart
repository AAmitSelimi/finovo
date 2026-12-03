import '../calendar/hijri.dart';

/// Gregorian date range of Ramadan for the given Hijri year (Umm al-Qura
/// tables + user offset). Local moon sighting may differ by a day; users
/// adjust this with the Hijri offset setting.
class RamadanRange {
  const RamadanRange(this.hijriYear, this.days);
  final int hijriYear;

  /// Gregorian date (midnight) of each Ramadan day, index 0 = 1 Ramadan.
  final List<DateTime> days;

  DateTime get start => days.first;
  DateTime get end => days.last;
  DateTime get eidAlFitr => DateTime(end.year, end.month, end.day + 1);

  /// 0-based day index if [date] is in Ramadan, else null.
  int? indexOf(DateTime date) {
    final d = DateTime(date.year, date.month, date.day);
    for (var i = 0; i < days.length; i++) {
      if (days[i] == d) return i;
    }
    return null;
  }
}

/// Finds the Ramadan that is current or next relative to [today].
RamadanRange ramadanFor(DateTime today, {int offsetDays = 0}) {
  final base = DateTime(today.year, today.month, today.day);
  final h = toHijri(base, offsetDays: offsetDays);
  // If Ramadan of this Hijri year is over, use next year's.
  final year = h.month > 9 ? h.year + 1 : h.year;
  // Search forward from (at most) ~355 days before to find 1 Ramadan.
  var d = base.subtract(const Duration(days: 40));
  for (var i = 0; i < 420; i++) {
    final x = toHijri(d, offsetDays: offsetDays);
    if (x.year == year && x.month == 9 && x.day == 1) break;
    d = DateTime(d.year, d.month, d.day + 1);
  }
  final days = <DateTime>[];
  var cur = d;
  while (true) {
    final x = toHijri(cur, offsetDays: offsetDays);
    if (x.month != 9 || x.year != year) break;
    days.add(cur);
    cur = DateTime(cur.year, cur.month, cur.day + 1);
  }
  return RamadanRange(year, days);
}

enum FastStatus { fasted, missed, excused }

/// Zakat on wealth (al-mal): 2.5% of net zakatable assets once they reach
/// the nisab and a lunar year has passed. Nisab: 85 g gold / 595 g silver.
class ZakatInput {
  const ZakatInput({
    this.cash = 0,
    this.goldGrams = 0,
    this.silverGrams = 0,
    this.goldPricePerGram = 0,
    this.silverPricePerGram = 0,
    this.tradeGoods = 0,
    this.receivables = 0,
    this.debts = 0,
    this.nisabBasis = NisabBasis.gold,
  });
  final double cash, goldGrams, silverGrams, goldPricePerGram, silverPricePerGram, tradeGoods, receivables, debts;
  final NisabBasis nisabBasis;
}

enum NisabBasis { gold, silver }

class ZakatResult {
  const ZakatResult({required this.netAssets, required this.nisabGold, required this.nisabSilver, required this.nisab, required this.due, required this.amount, required this.missingPrice});
  final double netAssets, nisabGold, nisabSilver, nisab, amount;
  final bool due;

  /// The nisab could not be computed because the metal price is 0.
  final bool missingPrice;
}

const nisabGoldGrams = 85.0;
const nisabSilverGrams = 595.0;
const zakatRate = 0.025;

ZakatResult calculateZakat(ZakatInput i) {
  double nn(double v) => v.isFinite && v > 0 ? v : 0;
  final assets = nn(i.cash) + nn(i.goldGrams) * nn(i.goldPricePerGram) + nn(i.silverGrams) * nn(i.silverPricePerGram) + nn(i.tradeGoods) + nn(i.receivables);
  final net = (assets - nn(i.debts)).clamp(0, double.infinity).toDouble();
  final nGold = nisabGoldGrams * nn(i.goldPricePerGram);
  final nSilver = nisabSilverGrams * nn(i.silverPricePerGram);
  final nisab = i.nisabBasis == NisabBasis.gold ? nGold : nSilver;
  final missing = nisab <= 0;
  final due = !missing && net >= nisab;
  return ZakatResult(
    netAssets: net,
    nisabGold: nGold,
    nisabSilver: nSilver,
    nisab: nisab,
    due: due,
    amount: due ? net * zakatRate : 0,
    missingPrice: missing,
  );
}
