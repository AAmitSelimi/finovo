import 'prayer_calculator.dart';
import 'prayer_models.dart';

String _utc(DateTime t) {
  final u = t.toUtc();
  String two(int v) => v.toString().padLeft(2, '0');
  return '${u.year.toString().padLeft(4, '0')}${two(u.month)}${two(u.day)}T${two(u.hour)}${two(u.minute)}${two(u.second)}Z';
}

/// Escapes text for an iCalendar TEXT value (RFC 5545 §3.3.11).
String _esc(String s) => s.replaceAll(r'\', r'\\').replaceAll(';', r'\;').replaceAll(',', r'\,').replaceAll('\n', r'\n');

/// Builds an iCalendar file with one event per fard prayer for [days] days
/// starting at [from]. [title] gives the event title per prayer (e.g. the
/// prayer name, or a neutral "Busy"). Only the selected prayers are included.
String prayerTimesIcs({
  required SavedLocation location,
  required PrayerSettings settings,
  required DateTime from,
  required int days,
  required int minutes,
  required String Function(PrayerName) title,
  Set<PrayerName>? prayers,
  required DateTime stamp,
}) {
  final include = prayers ?? fardPrayers.toSet();
  final lines = <String>[
    'BEGIN:VCALENDAR',
    'VERSION:2.0',
    'PRODID:-//SIRAJ//Prayer times//EN',
    'CALSCALE:GREGORIAN',
    'METHOD:PUBLISH',
  ];
  for (var i = 0; i < days; i++) {
    final day = DateTime(from.year, from.month, from.day + i);
    final t = PrayerCalculator.forDay(location, settings, day);
    for (final p in fardPrayers) {
      if (!include.contains(p)) continue;
      final start = t[p];
      lines.addAll([
        'BEGIN:VEVENT',
        'UID:siraj-${p.name}-${_utc(start)}@siraj.app',
        'DTSTAMP:${_utc(stamp)}',
        'DTSTART:${_utc(start)}',
        'DTEND:${_utc(start.add(Duration(minutes: minutes)))}',
        'SUMMARY:${_esc(title(p))}',
        'TRANSP:OPAQUE',
        'END:VEVENT',
      ]);
    }
  }
  lines.add('END:VCALENDAR');
  return '${lines.join('\r\n')}\r\n';
}
