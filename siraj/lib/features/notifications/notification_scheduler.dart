import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/clock.dart';
import '../../core/l10n/locale_controller.dart';
import '../hifz/hifz_state.dart';
import '../prayer/data/prayer_providers.dart';
import '../prayer/domain/prayer_models.dart';
import 'notification_service.dart';
import 'notification_settings.dart';

String prayerName(AppLocalizations l, PrayerName p) => switch (p) {
      PrayerName.fajr => l.prayerFajr,
      PrayerName.sunrise => l.prayerSunrise,
      PrayerName.dhuhr => l.prayerDhuhr,
      PrayerName.asr => l.prayerAsr,
      PrayerName.maghrib => l.prayerMaghrib,
      PrayerName.isha => l.prayerIsha,
    };

/// Keeps scheduled notifications in sync with location, calculation
/// settings, notification settings and language. Re-plans once a day.
final notificationSchedulerProvider = Provider<void>((ref) {
  final settings = ref.watch(notificationSettingsProvider);
  final loc = ref.watch(locationProvider);
  final prayerSettings = ref.watch(prayerSettingsProvider);
  final chosen = ref.watch(localeProvider);
  final hifzDue = settings.hifzReminder == null ? const <DateTime>[] : [for (final c in ref.watch(hifzProvider).cards.values) c.due];
  ref.watch(todayProvider);
  final now = ref.read(clockProvider)();
  final svc = ref.read(notificationServiceProvider);
  if (!NotificationService.supported) return;
  final hasHifz = settings.hifzReminder != null;
  if (!settings.enabled || (loc == null && !hasHifz)) {
    // Only touch the plugin if the user ever enabled notifications.
    if (ref.read(_everEnabledProvider)) svc.cancelAll().catchError((Object e) => debugPrint('notifications: $e'));
    return;
  }
  ref.read(_everEnabledProvider.notifier).mark();
  final lang = resolveAppLocale(chosen, ui.PlatformDispatcher.instance.locales).languageCode;
  final l = lookupAppLocalizations(ui.Locale(lang));
  final plan = [
    if (loc != null) ...planNotifications(location: loc, prayerSettings: prayerSettings, settings: settings, now: now),
    if (hasHifz) ...planHifzReminders(dueDates: hifzDue, minuteOfDay: settings.hifzReminder!, now: now),
  ]..sort((a, b) => a.time.compareTo(b.time));
  svc.schedule(plan.take(60).toList(), (n) {
    final p = n.prayer;
    if (p == null) return (title: l.hifzTitle, body: l.notifHifzBody(n.hifzDue ?? 0));
    final end = n.endsAt;
    return (
      title: prayerName(l, p),
      body: end != null
          ? l.notifEndBody(prayerName(l, p), '${end.hour.toString().padLeft(2, '0')}:${end.minute.toString().padLeft(2, '0')}')
          : n.reminderMinutes > 0
              ? l.notifReminderBody(prayerName(l, p), n.reminderMinutes)
              : l.notifPrayerBody(prayerName(l, p), loc?.name ?? ''),
    );
  }).catchError((Object e) {
    debugPrint('notifications: $e');
    return 0;
  });
});

class _EverEnabled extends Notifier<bool> {
  @override
  bool build() => false;
  void mark() => state = true;
}

final _everEnabledProvider = NotifierProvider<_EverEnabled, bool>(_EverEnabled.new);
