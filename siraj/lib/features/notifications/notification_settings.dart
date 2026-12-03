import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/prefs.dart';
import '../prayer/domain/prayer_calculator.dart';
import '../prayer/domain/prayer_models.dart';

/// Per-prayer notification preferences.
class PrayerAlert {
  const PrayerAlert({this.enabled = true, this.sound = true, this.reminderMinutes = 0});
  final bool enabled;

  /// Play the notification sound (false = silent notification).
  final bool sound;

  /// Extra reminder N minutes before the prayer time (0 = none).
  final int reminderMinutes;

  static const reminderOptions = [0, 5, 10, 15, 20, 30];

  PrayerAlert copyWith({bool? enabled, bool? sound, int? reminderMinutes}) =>
      PrayerAlert(enabled: enabled ?? this.enabled, sound: sound ?? this.sound, reminderMinutes: reminderMinutes ?? this.reminderMinutes);

  Map<String, dynamic> toJson() => {'enabled': enabled, 'sound': sound, 'reminder': reminderMinutes};
  static PrayerAlert fromJson(Object? j) {
    if (j is! Map) return const PrayerAlert();
    final r = j['reminder'];
    return PrayerAlert(
      enabled: j['enabled'] != false,
      sound: j['sound'] != false,
      reminderMinutes: r is int && reminderOptions.contains(r) ? r : 0,
    );
  }
}

/// Prayers whose end of time can be warned about: Fajr ends at sunrise and
/// Asr at sunset – both points on which the schools agree.
const endWarningPrayers = [PrayerName.fajr, PrayerName.asr];

class NotificationSettings {
  const NotificationSettings({this.enabled = false, this.alerts = const {}, this.endWarnings = const {}});

  static const endWarningOptions = [0, 15, 20, 30, 45];

  /// Minutes before the end of the prayer's time to warn (0 / absent = off).
  final Map<PrayerName, int> endWarnings;

  int endWarning(PrayerName p) => endWarnings[p] ?? 0;

  /// Master switch – off until the user opts in (and grants permission).
  final bool enabled;
  final Map<PrayerName, PrayerAlert> alerts;

  PrayerAlert alert(PrayerName p) => alerts[p] ?? (p == PrayerName.sunrise ? const PrayerAlert(enabled: false) : const PrayerAlert());

  NotificationSettings copyWith({bool? enabled, Map<PrayerName, PrayerAlert>? alerts, Map<PrayerName, int>? endWarnings}) =>
      NotificationSettings(enabled: enabled ?? this.enabled, alerts: alerts ?? this.alerts, endWarnings: endWarnings ?? this.endWarnings);

  Map<String, dynamic> toJson() => {
        'enabled': enabled,
        'alerts': {for (final p in PrayerName.values) p.name: alert(p).toJson()},
        'endWarn': {for (final p in endWarningPrayers) p.name: endWarning(p)},
      };

  static NotificationSettings fromJson(Map<String, dynamic>? j) {
    if (j == null) return const NotificationSettings();
    final a = j['alerts'];
    final w = j['endWarn'];
    return NotificationSettings(
      enabled: j['enabled'] == true,
      endWarnings: {
        if (w is Map)
          for (final p in endWarningPrayers)
            if (w[p.name] is int && endWarningOptions.contains(w[p.name])) p: w[p.name] as int,
      },
      alerts: {
        if (a is Map)
          for (final p in PrayerName.values)
            if (a.containsKey(p.name)) p: PrayerAlert.fromJson(a[p.name]),
      },
    );
  }
}

class NotificationSettingsController extends Notifier<NotificationSettings> {
  @override
  NotificationSettings build() =>
      NotificationSettings.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.notifications));

  Future<void> _save(NotificationSettings s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.notifications, s.toJson());
  }

  Future<void> setEnabled(bool v) => _save(state.copyWith(enabled: v));
  Future<void> setAlert(PrayerName p, PrayerAlert a) => _save(state.copyWith(alerts: {...state.alerts, p: a}));
  Future<void> setEndWarning(PrayerName p, int minutes) => _save(state.copyWith(endWarnings: {...state.endWarnings, p: minutes}));
}

final notificationSettingsProvider =
    NotifierProvider<NotificationSettingsController, NotificationSettings>(NotificationSettingsController.new);

/// One notification to schedule.
class PlannedNotification {
  const PlannedNotification({required this.id, required this.time, required this.prayer, required this.reminderMinutes, required this.sound, this.endsAt});

  /// Set for "time is ending" warnings: when the prayer's time ends.
  final DateTime? endsAt;
  final int id;
  final DateTime time;
  final PrayerName prayer;

  /// 0 for the prayer time itself, otherwise minutes before.
  final int reminderMinutes;
  final bool sound;
}

/// Plans notifications for the next [days] days starting at [now]. Pure and
/// deterministic; capped at [max] entries (iOS allows 64 pending).
List<PlannedNotification> planNotifications({
  required SavedLocation location,
  required PrayerSettings prayerSettings,
  required NotificationSettings settings,
  required DateTime now,
  int days = 7,
  int max = 60,
}) {
  if (!settings.enabled) return const [];
  final out = <PlannedNotification>[];
  for (var d = 0; d < days; d++) {
    final date = DateTime(now.year, now.month, now.day + d);
    final times = PrayerCalculator.forDay(location, prayerSettings, date);
    for (final (pi, p) in PrayerName.values.indexed) {
      final a = settings.alert(p);
      if (!a.enabled) continue;
      final t = times[p];
      // id: day(0..99) * 100 + prayer * 10 + (0 main | 1 reminder)
      if (a.reminderMinutes > 0) {
        final r = t.subtract(Duration(minutes: a.reminderMinutes));
        if (r.isAfter(now)) out.add(PlannedNotification(id: d * 100 + pi * 10 + 1, time: r, prayer: p, reminderMinutes: a.reminderMinutes, sound: a.sound));
      }
      if (t.isAfter(now)) out.add(PlannedNotification(id: d * 100 + pi * 10, time: t, prayer: p, reminderMinutes: 0, sound: a.sound));
    }
    for (final p in endWarningPrayers) {
      final m = settings.endWarning(p);
      if (m <= 0) continue;
      final end = times[p == PrayerName.fajr ? PrayerName.sunrise : PrayerName.maghrib];
      final w = end.subtract(Duration(minutes: m));
      // Only warn inside the prayer's own time window.
      if (w.isAfter(now) && w.isAfter(times[p])) {
        out.add(PlannedNotification(id: d * 100 + PrayerName.values.indexOf(p) * 10 + 2, time: w, prayer: p, reminderMinutes: m, sound: true, endsAt: end));
      }
    }
  }
  out.sort((a, b) => a.time.compareTo(b.time));
  return out.take(max).toList();
}
