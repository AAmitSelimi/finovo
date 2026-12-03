import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/clock.dart';
import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../data/prayer_providers.dart';
import '../domain/prayer_ics.dart';
import '../domain/prayer_models.dart';
import 'prayer_labels.dart';

Future<void> showPrayerIcsSheet(BuildContext context) => showModalBottomSheet<void>(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const PrayerIcsSheet(),
    );

class PrayerIcsSheet extends ConsumerStatefulWidget {
  const PrayerIcsSheet({super.key});
  @override
  ConsumerState<PrayerIcsSheet> createState() => _PrayerIcsSheetState();
}

class _PrayerIcsSheetState extends ConsumerState<PrayerIcsSheet> {
  int _days = 30;
  int _minutes = 15;
  bool _neutral = true;
  final Set<PrayerName> _prayers = {...fardPrayers};

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final loc = ref.watch(locationProvider);
    final settings = ref.watch(prayerSettingsProvider);

    Future<void> share() async {
      if (loc == null) return;
      final now = ref.read(clockProvider)();
      final ics = prayerTimesIcs(
        location: loc,
        settings: settings,
        from: now,
        days: _days,
        minutes: _minutes,
        prayers: _prayers,
        title: (p) => _neutral ? l.icsBusy : prayerLabel(context, p),
        stamp: now,
      );
      await SharePlus.instance.share(ShareParams(
        files: [XFile.fromData(Uint8List.fromList(utf8.encode(ics)), mimeType: 'text/calendar', name: 'siraj-prayer-times.ics')],
        fileNameOverrides: ['siraj-prayer-times.ics'],
      ));
    }

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(SirajSpace.page, 0, SirajSpace.page, SirajSpace.l),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(l.icsTitle, style: tt.titleLarge),
          const SizedBox(height: 4),
          Text(l.icsDesc, style: tt.bodySmall),
          const SizedBox(height: SirajSpace.m),
          Text(l.icsDays, style: tt.labelLarge),
          Wrap(spacing: 6, children: [
            for (final d in [7, 30, 90, 365])
              ChoiceChip(label: Text(l.icsDaysValue(d)), selected: _days == d, onSelected: (_) => setState(() => _days = d)),
          ]),
          const SizedBox(height: SirajSpace.s),
          Text(l.icsDuration, style: tt.labelLarge),
          Wrap(spacing: 6, children: [
            for (final m in [10, 15, 20, 30])
              ChoiceChip(label: Text(l.icsMinutes(m)), selected: _minutes == m, onSelected: (_) => setState(() => _minutes = m)),
          ]),
          const SizedBox(height: SirajSpace.s),
          Wrap(spacing: 6, children: [
            for (final p in fardPrayers)
              FilterChip(
                label: Text(prayerLabel(context, p)),
                selected: _prayers.contains(p),
                onSelected: (v) => setState(() => v ? _prayers.add(p) : (_prayers.length > 1 ? _prayers.remove(p) : null)),
              ),
          ]),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            value: _neutral,
            onChanged: (v) => setState(() => _neutral = v),
            title: Text(l.icsNeutral),
            subtitle: Text(l.icsNeutralDesc),
          ),
          FilledButton.icon(
            onPressed: loc == null ? null : share,
            icon: const Icon(Icons.event_available_outlined),
            label: Text(l.icsShare),
          ),
          const SizedBox(height: SirajSpace.s),
          Text(loc == null ? l.locationTitle : l.icsNote, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
        ]),
      ),
    );
  }
}
