import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/widgets/components.dart';
import '../../calendar/hijri.dart';
import '../data/prayer_providers.dart';
import '../domain/prayer_models.dart';
import 'prayer_labels.dart';

class PrayerSettingsScreen extends ConsumerWidget {
  const PrayerSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(prayerSettingsProvider);
    final ctl = ref.read(prayerSettingsProvider.notifier);
    final textTheme = Theme.of(context).textTheme;
    final hijriOffset = ref.watch(hijriOffsetProvider);

    return SirajPage(
      title: l.prayerSettingsTitle,
      showBack: true,
      children: [
        SectionHeader(l.calculationMethod, icon: Icons.calculate_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: RadioGroup<CalcMethod>(
            groupValue: s.method,
            onChanged: (m) => m == null ? null : ctl.update(s.copyWith(method: m)),
            child: Column(children: [
              for (final m in CalcMethod.values)
                RadioListTile<CalcMethod>(value: m, title: Text(calcMethodLabel(context, m))),
            ]),
          ),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.calculationMethodNote, style: textTheme.bodySmall),
        const SizedBox(height: SirajSpace.xl),
        SectionHeader(l.asrCalculation, icon: Icons.wb_cloudy_outlined),
        const SizedBox(height: SirajSpace.s),
        SegmentedButton<AsrMethod>(
          segments: [
            ButtonSegment(value: AsrMethod.standard, label: Text(l.asrStandard)),
            ButtonSegment(value: AsrMethod.hanafi, label: Text(l.asrHanafi)),
          ],
          selected: {s.asr},
          onSelectionChanged: (v) => ctl.update(s.copyWith(asr: v.first)),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.asrNote, style: textTheme.bodySmall),
        const SizedBox(height: SirajSpace.xl),
        SectionHeader(l.highLatitudeRule, icon: Icons.public),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: RadioGroup<HighLatRule>(
            groupValue: s.highLatRule,
            onChanged: (r) => r == null ? null : ctl.update(s.copyWith(highLatRule: r)),
            child: Column(children: [
              RadioListTile(value: HighLatRule.twilightAngle, title: Text(l.highLatTwilight)),
              RadioListTile(value: HighLatRule.middleOfTheNight, title: Text(l.highLatMiddle)),
              RadioListTile(value: HighLatRule.seventhOfTheNight, title: Text(l.highLatSeventh)),
            ]),
          ),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.highLatitudeNote, style: textTheme.bodySmall),
        const SizedBox(height: SirajSpace.xl),
        SectionHeader(l.adjustments, icon: Icons.more_time),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: const EdgeInsets.symmetric(vertical: SirajSpace.s),
          child: Column(children: [
            for (final p in PrayerName.values)
              _AdjustRow(
                label: prayerLabel(context, p),
                value: s.adjustments[p] ?? 0,
                onChanged: (v) => ctl.update(s.copyWith(adjustments: {...s.adjustments, p: v})),
              ),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.adjustmentsNote, style: textTheme.bodySmall),
        const SizedBox(height: SirajSpace.xl),
        SectionHeader(l.hijriAdjustment, icon: Icons.calendar_month_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: const EdgeInsets.symmetric(vertical: SirajSpace.s),
          child: _AdjustRow(
            label: formatHijri(ref.watch(todayHijriProvider), context.langCode),
            value: hijriOffset,
            min: -2,
            max: 2,
            unit: l.daysShort,
            onChanged: (v) => ref.read(hijriOffsetProvider.notifier).set(v),
          ),
        ),
      ],
    );
  }
}

class _AdjustRow extends StatelessWidget {
  const _AdjustRow({
    required this.label,
    required this.value,
    required this.onChanged,
    this.min = -30,
    this.max = 30,
    this.unit,
  });
  final String label;
  final int value;
  final int min;
  final int max;
  final String? unit;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: SirajSpace.l),
      child: Row(children: [
        Expanded(child: Text(label, style: Theme.of(context).textTheme.titleSmall)),
        IconButton(
          tooltip: l.decrease,
          onPressed: value > min ? () => onChanged(value - 1) : null,
          icon: const Icon(Icons.remove_circle_outline),
        ),
        SizedBox(
          width: 64,
          child: Text(
            '${value > 0 ? '+' : ''}$value ${unit ?? l.minutesShort}',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(color: value == 0 ? t.textSecondary : t.primary),
          ),
        ),
        IconButton(
          tooltip: l.increase,
          onPressed: value < max ? () => onChanged(value + 1) : null,
          icon: const Icon(Icons.add_circle_outline),
        ),
      ]),
    );
  }
}
