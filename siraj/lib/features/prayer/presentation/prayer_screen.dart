import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../../../core/clock.dart';
import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/components.dart';
import '../data/prayer_providers.dart';
import '../domain/prayer_calculator.dart';
import '../domain/prayer_models.dart';
import 'prayer_ics_sheet.dart';
import 'prayer_labels.dart';

/// GEBET tab: today's (or any day's) prayer times, location and Qibla.
class PrayerScreen extends ConsumerStatefulWidget {
  const PrayerScreen({super.key});

  @override
  ConsumerState<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends ConsumerState<PrayerScreen> {
  int _dayOffset = 0;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final loc = ref.watch(locationProvider);
    final settings = ref.watch(prayerSettingsProvider);
    final today = ref.watch(todayProvider);
    final now = ref.watch(minuteProvider);
    final next = ref.watch(nextPrayerProvider);

    if (loc == null) {
      return SirajPage(title: l.navPrayer, children: [
        SirajCard(
          child: InfoState(
            icon: Icons.location_on_outlined,
            title: l.setLocationTitle,
            body: l.setLocationBody,
            action: FilledButton.icon(
              onPressed: () => context.go(Routes.prayerLocation),
              icon: const Icon(Icons.my_location),
              label: Text(l.setLocationAction),
            ),
          ),
        ),
      ]);
    }

    final day = DateTime(today.year, today.month, today.day + _dayOffset);
    final times = PrayerCalculator.forDay(loc, settings, day);
    final lang = context.langCode;

    return SirajPage(
      title: l.navPrayer,
      actions: [
        IconButton(
          tooltip: l.notificationsTitle,
          onPressed: () => context.go(Routes.notifications),
          icon: const Icon(Icons.notifications_outlined),
        ),
        IconButton(
          tooltip: l.prayerSettingsTitle,
          onPressed: () => context.go(Routes.prayerSettings),
          icon: const Icon(Icons.tune),
        ),
      ],
      children: [
        SirajCard(
          onTap: () => context.go(Routes.prayerLocation),
          padding: const EdgeInsets.symmetric(horizontal: SirajSpace.l, vertical: SirajSpace.m),
          child: Row(children: [
            Icon(Icons.place_outlined, color: t.primary),
            const SizedBox(width: SirajSpace.s),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(loc.name, style: textTheme.titleMedium),
                Text('${calcMethodLabel(context, settings.method)} · ${settings.asr == AsrMethod.hanafi ? l.asrHanafi : l.asrStandard}',
                    style: textTheme.bodySmall),
              ]),
            ),
            Text(l.change, style: textTheme.labelLarge?.copyWith(color: t.primary)),
          ]),
        ),
        const SizedBox(height: SirajSpace.l),
        if (next != null)
          SirajCard(
            color: t.heroBackground,
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.nextPrayer, style: textTheme.labelMedium?.copyWith(color: t.heroMuted)),
                  Text(prayerLabel(context, next.prayer), style: textTheme.headlineLarge?.copyWith(color: t.heroForeground)),
                  Text(l.inDuration(formatCountdown(context, next.time.difference(now))),
                      style: textTheme.bodyMedium?.copyWith(color: t.heroMuted)),
                ]),
              ),
              Text(formatTime(context, next.time), style: textTheme.displaySmall?.copyWith(color: t.heroForeground)),
            ]),
          ),
        const SizedBox(height: SirajSpace.l),
        Row(children: [
          IconButton(
            tooltip: l.previousDay,
            onPressed: () => setState(() => _dayOffset--),
            icon: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_right : Icons.chevron_left),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _dayOffset = 0),
              child: Text(
                _dayOffset == 0 ? '${l.today} · ${DateFormat.MMMMEEEEd(lang).format(day)}' : DateFormat.yMMMMEEEEd(lang).format(day),
                textAlign: TextAlign.center,
                style: textTheme.titleSmall,
              ),
            ),
          ),
          IconButton(
            tooltip: l.nextDay,
            onPressed: () => setState(() => _dayOffset++),
            icon: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right),
          ),
        ]),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: const EdgeInsets.symmetric(vertical: SirajSpace.s),
          child: Column(children: [
            for (final p in PrayerName.values)
              _PrayerRow(
                prayer: p,
                time: times[p],
                highlighted: _dayOffset == 0 && next != null && next.prayer == p && _same(next.time, day),
                isSunrise: p == PrayerName.sunrise,
              ),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.prayerTimesNote, style: textTheme.bodySmall),
        const SizedBox(height: SirajSpace.l),
        SirajCard(
          onTap: () => context.push(Routes.prayerLog),
          child: Row(children: [
            Icon(Icons.event_available_outlined, color: t.primary, size: 30),
            const SizedBox(width: SirajSpace.m),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.prayerLogTitle, style: textTheme.titleMedium),
                Text(l.prayerLogDesc, style: textTheme.bodySmall),
              ]),
            ),
            const CircleChevron(),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        SirajCard(
          onTap: () => showPrayerIcsSheet(context),
          child: Row(children: [
            Icon(Icons.calendar_month_outlined, color: t.primary, size: 30),
            const SizedBox(width: SirajSpace.m),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.icsTitle, style: textTheme.titleMedium),
                Text(l.icsNeutralDesc, style: textTheme.bodySmall),
              ]),
            ),
            const CircleChevron(),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        SirajCard(
          onTap: () => context.go(Routes.qibla),
          child: Row(children: [
            Icon(Icons.explore_outlined, color: t.primary, size: 30),
            const SizedBox(width: SirajSpace.m),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l.qiblaTitle, style: textTheme.titleMedium),
                Text(l.qiblaBearing(PrayerCalculator.qibla(loc).toStringAsFixed(1)), style: textTheme.bodySmall),
              ]),
            ),
            const CircleChevron(),
          ]),
        ),
      ],
    );
  }

  static bool _same(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;
}

class _PrayerRow extends StatelessWidget {
  const _PrayerRow({required this.prayer, required this.time, required this.highlighted, required this.isSunrise});
  final PrayerName prayer;
  final DateTime time;
  final bool highlighted;
  final bool isSunrise;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final textTheme = Theme.of(context).textTheme;
    final fg = highlighted ? t.heroChipText : (isSunrise ? t.textSecondary : t.textPrimary);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: SirajSpace.s, vertical: 2),
      padding: const EdgeInsets.symmetric(horizontal: SirajSpace.m, vertical: SirajSpace.m),
      decoration: BoxDecoration(
        color: highlighted ? t.heroChip : Colors.transparent,
        borderRadius: BorderRadius.circular(SirajRadius.s),
      ),
      child: Row(children: [
        Icon(
          switch (prayer) {
            PrayerName.fajr => Icons.wb_twilight,
            PrayerName.sunrise => Icons.wb_sunny_outlined,
            PrayerName.dhuhr => Icons.light_mode_outlined,
            PrayerName.asr => Icons.wb_cloudy_outlined,
            PrayerName.maghrib => Icons.nights_stay_outlined,
            PrayerName.isha => Icons.dark_mode_outlined,
          },
          color: highlighted ? fg : t.primary,
          size: 22,
        ),
        const SizedBox(width: SirajSpace.m),
        Expanded(child: Text(prayerLabel(context, prayer), style: textTheme.titleMedium?.copyWith(color: fg))),
        Text(formatTime(context, time), style: textTheme.titleLarge?.copyWith(color: fg)),
      ]),
    );
  }
}
