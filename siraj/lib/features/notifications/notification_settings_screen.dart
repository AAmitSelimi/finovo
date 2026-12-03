import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/widgets/components.dart';
import '../prayer/domain/prayer_models.dart';
import 'notification_scheduler.dart';
import 'notification_service.dart';
import 'notification_settings.dart';

class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final s = ref.watch(notificationSettingsProvider);
    final ctrl = ref.read(notificationSettingsProvider.notifier);
    final supported = NotificationService.supported;
    return SirajPage(
      title: l.notificationsTitle,
      showBack: true,
      children: [
        if (!supported)
          SirajCard(child: Text(l.notificationsUnsupported, style: tt.bodyMedium))
        else
          SirajCard(
            padding: EdgeInsets.zero,
            child: SwitchListTile(
              value: s.enabled,
              title: Text(l.notificationsEnable),
              subtitle: Text(l.notificationsEnableDesc),
              onChanged: (v) async {
                if (v) {
                  final ok = await ref.read(notificationServiceProvider).requestPermission();
                  if (!ok) {
                    if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.notificationsDenied)));
                    return;
                  }
                }
                await ctrl.setEnabled(v);
              },
            ),
          ),
        const SizedBox(height: SirajSpace.m),
        for (final p in PrayerName.values) ...[
          SirajCard(
            padding: const EdgeInsets.symmetric(horizontal: SirajSpace.m, vertical: SirajSpace.xs),
            child: Column(children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                value: s.alert(p).enabled,
                onChanged: supported ? (v) => ctrl.setAlert(p, s.alert(p).copyWith(enabled: v)) : null,
                title: Text(prayerName(l, p), style: tt.titleMedium),
              ),
              if (s.alert(p).enabled)
                Row(children: [
                  Expanded(
                    child: DropdownButton<int>(
                      isExpanded: true,
                      value: s.alert(p).reminderMinutes,
                      items: [
                        for (final m in PrayerAlert.reminderOptions)
                          DropdownMenuItem(value: m, child: Text(m == 0 ? l.reminderNone : l.reminderBefore(m))),
                      ],
                      onChanged: supported ? (m) => ctrl.setAlert(p, s.alert(p).copyWith(reminderMinutes: m)) : null,
                    ),
                  ),
                  const SizedBox(width: SirajSpace.s),
                  IconButton(
                    tooltip: s.alert(p).sound ? l.soundOn : l.soundOff,
                    onPressed: supported ? () => ctrl.setAlert(p, s.alert(p).copyWith(sound: !s.alert(p).sound)) : null,
                    icon: Icon(s.alert(p).sound ? Icons.volume_up_outlined : Icons.volume_off_outlined),
                  ),
                ]),
              if (endWarningPrayers.contains(p))
                Row(children: [
                  Icon(Icons.hourglass_bottom, size: 18, color: t.textSecondary),
                  const SizedBox(width: SirajSpace.s),
                  Expanded(
                    child: DropdownButton<int>(
                      isExpanded: true,
                      value: s.endWarning(p),
                      items: [
                        for (final m in NotificationSettings.endWarningOptions)
                          DropdownMenuItem(
                            value: m,
                            child: Text(m == 0 ? l.endWarningOff : l.endWarningBefore(m, p == PrayerName.fajr ? l.prayerSunrise : l.sunset)),
                          ),
                      ],
                      onChanged: supported ? (m) => ctrl.setEndWarning(p, m ?? 0) : null,
                    ),
                  ),
                ]),
            ]),
          ),
          const SizedBox(height: SirajSpace.s),
        ],
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            SwitchListTile(
              secondary: const Icon(Icons.psychology_outlined),
              value: s.hifzReminder != null,
              title: Text(l.hifzReminderTitle),
              subtitle: Text(l.hifzReminderDesc),
              onChanged: (v) => ctrl.setHifzReminder(v ? 20 * 60 : null),
            ),
            if (s.hifzReminder != null)
              ListTile(
                leading: const Icon(Icons.schedule),
                title: Text(l.hifzReminderTime),
                trailing: Text(
                  MaterialLocalizations.of(context).formatTimeOfDay(
                    TimeOfDay(hour: s.hifzReminder! ~/ 60, minute: s.hifzReminder! % 60),
                    alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
                  ),
                  style: tt.titleMedium,
                ),
                onTap: () async {
                  final t = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay(hour: s.hifzReminder! ~/ 60, minute: s.hifzReminder! % 60),
                  );
                  if (t != null) await ctrl.setHifzReminder(t.hour * 60 + t.minute);
                },
              ),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        Text(l.notificationsNote, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
      ],
    );
  }
}
