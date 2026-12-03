import 'islamic_calendar.dart';

String _date(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}${d.month.toString().padLeft(2, '0')}${d.day.toString().padLeft(2, '0')}';

String _esc(String s) => s.replaceAll(r'\', r'\\').replaceAll(';', r'\;').replaceAll(',', r'\,').replaceAll('\n', r'\n');

/// All-day events for the generally agreed Islamic days of the Hijri years
/// [fromYear]..[fromYear + years - 1], with the user's Hijri offset applied.
/// [note] is added as the description (e.g. that local moon sighting can
/// shift a date by a day).
String islamicDaysIcs({
  required int fromYear,
  required int years,
  required int offsetDays,
  required String Function(IslamicDay) title,
  required String note,
  required DateTime stamp,
}) {
  final u = stamp.toUtc();
  final st = '${_date(u)}T${u.hour.toString().padLeft(2, '0')}${u.minute.toString().padLeft(2, '0')}${u.second.toString().padLeft(2, '0')}Z';
  final lines = ['BEGIN:VCALENDAR', 'VERSION:2.0', 'PRODID:-//SIRAJ//Islamic calendar//EN', 'CALSCALE:GREGORIAN', 'METHOD:PUBLISH'];
  for (var y = fromYear; y < fromYear + years; y++) {
    for (final (day, g) in importantDays(y, offsetDays: offsetDays)) {
      lines.addAll([
        'BEGIN:VEVENT',
        'UID:siraj-${day.name}-$y@siraj.app',
        'DTSTAMP:$st',
        'DTSTART;VALUE=DATE:${_date(g)}',
        'DTEND;VALUE=DATE:${_date(g.add(const Duration(days: 1)))}',
        'SUMMARY:${_esc('${title(day)} $y')}',
        'DESCRIPTION:${_esc(note)}',
        'TRANSP:TRANSPARENT',
        'END:VEVENT',
      ]);
    }
  }
  lines.add('END:VCALENDAR');
  return '${lines.join('\r\n')}\r\n';
}
