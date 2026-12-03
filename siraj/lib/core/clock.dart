import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Injectable clock so time-dependent logic is testable.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// Ticks once per second (used for countdowns only).
final secondTickerProvider = StreamProvider<DateTime>((ref) {
  final now = ref.watch(clockProvider);
  return Stream<DateTime>.periodic(const Duration(seconds: 1), (_) => now());
});

/// Current time truncated to the minute. Only notifies listeners when the
/// minute changes, so the whole app does not rebuild every second.
final minuteProvider = Provider<DateTime>((ref) {
  final t = ref.watch(secondTickerProvider).value ?? ref.watch(clockProvider)();
  return DateTime(t.year, t.month, t.day, t.hour, t.minute);
});

/// Current calendar day (midnight).
final todayProvider = Provider<DateTime>((ref) {
  final t = ref.watch(minuteProvider);
  return DateTime(t.year, t.month, t.day);
});
