import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/widgets/components.dart';
import 'hijri.dart';
import 'islamic_calendar.dart';
import 'islamic_ics.dart';

/// Hijri month view with Gregorian dates and the year's important days.
class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});
  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  int _delta = 0;

  String _dayName(IslamicDay d) {
    final l = context.l10n;
    return switch (d) {
      IslamicDay.newYear => l.islamicNewYear,
      IslamicDay.ashura => l.dayOfAshura,
      IslamicDay.ramadan => l.ramadanBegins,
      IslamicDay.eidAlFitr => l.eidAlFitr,
      IslamicDay.arafah => l.dayOfArafah,
      IslamicDay.eidAlAdha => l.eidAlAdha,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    final lang = context.langCode;
    final tt = Theme.of(context).textTheme;
    final offset = ref.watch(hijriOffsetProvider);
    final today = ref.watch(todayProvider);
    final h = toHijri(today, offsetDays: offset);
    final (year, month) = addHijriMonths(h.year, h.month, _delta);
    final days = hijriMonthDays(year, month, offsetDays: offset);
    final lead = (days.first.$2.weekday - DateTime.monday) % 7; // Monday first
    final weekdays = [for (var i = 0; i < 7; i++) DateFormat.E(lang).format(DateTime(2024, 1, 1 + i))];
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final upcoming = importantDays(year, offsetDays: offset);

    return SirajPage(
      title: l.islamicCalendar,
      showBack: true,
      children: [
        SirajCard(
          child: Column(children: [
            Row(children: [
              IconButton(
                tooltip: l.previousMonth,
                onPressed: () => setState(() => _delta--),
                icon: Icon(rtl ? Icons.chevron_right : Icons.chevron_left),
              ),
              Expanded(
                child: Column(children: [
                  Text('${hijriMonthName(month, lang)} $year', style: tt.titleLarge, textAlign: TextAlign.center),
                  Text(
                    '${DateFormat.yMMMd(lang).format(days.first.$2)} – ${DateFormat.yMMMd(lang).format(days.last.$2)}',
                    style: tt.bodySmall?.copyWith(color: t.textSecondary),
                    textAlign: TextAlign.center,
                  ),
                ]),
              ),
              IconButton(
                tooltip: l.nextMonth,
                onPressed: () => setState(() => _delta++),
                icon: Icon(rtl ? Icons.chevron_left : Icons.chevron_right),
              ),
            ]),
            const SizedBox(height: SirajSpace.s),
            GridView.count(
              crossAxisCount: 7,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 0.82,
              children: [
                for (final w in weekdays)
                  Center(child: Text(w, style: tt.labelSmall?.copyWith(color: t.textSecondary))),
                for (var i = 0; i < lead; i++) const SizedBox.shrink(),
                for (final (d, g) in days)
                  _DayCell(
                    hijriDay: d,
                    gregorian: g,
                    isToday: g == today,
                    special: islamicDayDates.values.contains((month, d)),
                  ),
              ],
            ),
          ]),
        ),
        const SizedBox(height: SirajSpace.l),
        SectionHeader(l.importantDays(year), icon: Icons.event_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (final (d, g) in upcoming)
              ListTile(
                leading: Icon(Icons.star_outline, color: t.gold),
                title: Text(_dayName(d)),
                subtitle: Text(DateFormat.yMMMMEEEEd(lang).format(g)),
              ),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        OutlinedButton.icon(
          onPressed: () {
            final ics = islamicDaysIcs(
              fromYear: h.year,
              years: 3,
              offsetDays: offset,
              title: _dayName,
              note: l.calendarNote,
              stamp: ref.read(clockProvider)(),
            );
            SharePlus.instance.share(ShareParams(
              files: [XFile.fromData(Uint8List.fromList(utf8.encode(ics)), mimeType: 'text/calendar', name: 'siraj-islamic-days.ics')],
              fileNameOverrides: ['siraj-islamic-days.ics'],
            ));
          },
          icon: const Icon(Icons.event_available_outlined),
          label: Text(l.calendarExport),
        ),
        const SizedBox(height: SirajSpace.m),
        Text(l.calendarNote, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
      ],
    );
  }
}

class _DayCell extends StatelessWidget {
  const _DayCell({required this.hijriDay, required this.gregorian, required this.isToday, required this.special});
  final int hijriDay;
  final DateTime gregorian;
  final bool isToday;
  final bool special;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final fg = isToday ? t.onPrimary : t.textPrimary;
    return Container(
      margin: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: isToday ? t.primary : (special ? t.accentSoft : null),
        borderRadius: BorderRadius.circular(SirajRadius.s),
        border: special && !isToday ? Border.all(color: t.gold) : null,
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Text('$hijriDay', style: tt.titleSmall?.copyWith(color: fg, fontWeight: FontWeight.w700)),
        Text('${gregorian.day}', style: tt.labelSmall?.copyWith(color: isToday ? fg : t.textSecondary)),
      ]),
    );
  }
}
