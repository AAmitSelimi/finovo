import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/l10n/locale_controller.dart';
import '../domain/prayer_models.dart';

String prayerLabel(BuildContext context, PrayerName p) {
  final l = context.l10n;
  return switch (p) {
    PrayerName.fajr => l.prayerFajr,
    PrayerName.sunrise => l.prayerSunrise,
    PrayerName.dhuhr => l.prayerDhuhr,
    PrayerName.asr => l.prayerAsr,
    PrayerName.maghrib => l.prayerMaghrib,
    PrayerName.isha => l.prayerIsha,
  };
}

/// 24h clock time in the current locale (Latin digits for consistency).
String formatTime(BuildContext context, DateTime t) =>
    DateFormat.Hm(context.langCode == 'ar' ? 'en' : context.langCode).format(t);

/// "1 Std. 14 Min." style countdown text.
String formatCountdown(BuildContext context, Duration d) {
  final l = context.l10n;
  final totalMin = (d.inSeconds / 60).ceil();
  final h = totalMin ~/ 60;
  final m = totalMin % 60;
  return h > 0 ? l.durationHm(h, m) : l.durationM(m);
}

String calcMethodLabel(BuildContext context, CalcMethod m) {
  final l = context.l10n;
  return switch (m) {
    CalcMethod.muslimWorldLeague => l.methodMwl,
    CalcMethod.turkey => l.methodTurkey,
    CalcMethod.egyptian => l.methodEgypt,
    CalcMethod.karachi => l.methodKarachi,
    CalcMethod.ummAlQura => l.methodUmmAlQura,
    CalcMethod.northAmerica => l.methodIsna,
    CalcMethod.moonsightingCommittee => l.methodMoonsighting,
    CalcMethod.dubai => l.methodDubai,
    CalcMethod.kuwait => l.methodKuwait,
    CalcMethod.qatar => l.methodQatar,
    CalcMethod.singapore => l.methodSingapore,
  };
}
