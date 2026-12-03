import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

import 'notification_settings.dart';

/// Text of a notification, resolved by the caller in the UI language.
typedef NotificationText = ({String title, String body});

/// Schedules prayer notifications locally on the device (no server, no
/// push token). Not available on web.
class NotificationService {
  NotificationService([FlutterLocalNotificationsPlugin? plugin]) : _plugin = plugin ?? FlutterLocalNotificationsPlugin();
  final FlutterLocalNotificationsPlugin _plugin;
  bool _ready = false;

  static bool get supported => !kIsWeb && (defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS);

  Future<void> init() async {
    if (_ready || !supported) return;
    tzdata.initializeTimeZones();
    try {
      final info = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(info.identifier));
    } catch (_) {
      // Falls back to UTC offsets computed from DateTime (still correct
      // because we pass absolute instants).
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
        iOS: DarwinInitializationSettings(requestAlertPermission: false, requestBadgePermission: false, requestSoundPermission: false),
      ),
    );
    _ready = true;
  }

  /// Asks the OS for permission (call only after a user action).
  Future<bool> requestPermission() async {
    if (!supported) return false;
    await init();
    if (defaultTargetPlatform == TargetPlatform.android) {
      final a = _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
      final ok = await a?.requestNotificationsPermission() ?? false;
      if (ok && !(await a?.canScheduleExactNotifications() ?? true)) {
        await a?.requestExactAlarmsPermission();
      }
      return ok;
    }
    final ios = _plugin.resolvePlatformSpecificImplementation<IOSFlutterLocalNotificationsPlugin>();
    return await ios?.requestPermissions(alert: true, sound: true, badge: false) ?? false;
  }

  /// Replaces all pending notifications with [plan].
  Future<int> schedule(List<PlannedNotification> plan, NotificationText Function(PlannedNotification) text) async {
    if (!supported) return 0;
    await init();
    await _plugin.cancelAll();
    var exact = true;
    if (defaultTargetPlatform == TargetPlatform.android) {
      exact = await _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.canScheduleExactNotifications() ?? false;
    }
    for (final n in plan) {
      final tx = text(n);
      await _plugin.zonedSchedule(
        id: n.id,
        scheduledDate: tz.TZDateTime.from(n.time, tz.local),
        title: tx.title,
        body: tx.body,
        androidScheduleMode: exact ? AndroidScheduleMode.exactAllowWhileIdle : AndroidScheduleMode.inexactAllowWhileIdle,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            n.prayer == null ? 'hifz' : (n.sound ? 'prayer_times' : 'prayer_times_silent'),
            n.prayer == null ? 'Hifz' : (n.sound ? 'Gebetszeiten' : 'Gebetszeiten (lautlos)'),
            importance: Importance.high,
            priority: Priority.high,
            playSound: n.sound,
            category: AndroidNotificationCategory.reminder,
          ),
          iOS: DarwinNotificationDetails(presentSound: n.sound),
        ),
      );
    }
    return plan.length;
  }

  Future<void> cancelAll() async {
    if (!supported) return;
    await init();
    await _plugin.cancelAll();
  }
}

final notificationServiceProvider = Provider<NotificationService>((ref) => NotificationService());
