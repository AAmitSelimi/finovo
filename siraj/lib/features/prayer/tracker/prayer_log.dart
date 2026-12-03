import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/prefs.dart';
import '../domain/prayer_models.dart';

/// How the user says they prayed a fard prayer. Private, on this device only.
enum PrayerMark { jamaah, onTime, late, missed }

String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

/// Private prayer diary and qada counter. Nothing here is ranked, shared or
/// synced; it is included in the GDPR export and deleted with all data.
class PrayerLog {
  const PrayerLog({this.days = const {}, this.qadaEarlier = const {}, this.qadaDone = const {}});

  /// day key -> prayer -> mark
  final Map<String, Map<PrayerName, PrayerMark>> days;

  /// Prayers the user owes from before using SIRAJ (entered by the user).
  final Map<PrayerName, int> qadaEarlier;

  /// Prayers made up so far.
  final Map<PrayerName, int> qadaDone;

  PrayerMark? mark(DateTime day, PrayerName p) => days[dayKey(day)]?[p];

  int missedLogged(PrayerName p) => days.values.where((d) => d[p] == PrayerMark.missed).length;

  /// Outstanding qada for [p]: earlier + missed in the diary − made up (never below 0).
  int outstanding(PrayerName p) => ((qadaEarlier[p] ?? 0) + missedLogged(p) - (qadaDone[p] ?? 0)).clamp(0, 1 << 30);

  int get outstandingTotal => fardPrayers.fold(0, (s, p) => s + outstanding(p));

  /// Summary of the [n] days ending on [today]: (prayed, on time incl. jamaah, missed, logged).
  ({int prayed, int onTime, int missed, int logged}) summary(DateTime today, int n) {
    var prayed = 0, onTime = 0, missed = 0, logged = 0;
    for (var i = 0; i < n; i++) {
      final d = days[dayKey(DateTime(today.year, today.month, today.day - i))];
      if (d == null) continue;
      for (final m in d.values) {
        logged++;
        if (m == PrayerMark.missed) {
          missed++;
        } else {
          prayed++;
          if (m != PrayerMark.late) onTime++;
        }
      }
    }
    return (prayed: prayed, onTime: onTime, missed: missed, logged: logged);
  }

  Map<String, dynamic> toJson() => {
        'days': {
          for (final e in days.entries) e.key: {for (final m in e.value.entries) m.key.name: m.value.name},
        },
        'qadaEarlier': {for (final e in qadaEarlier.entries) e.key.name: e.value},
        'qadaDone': {for (final e in qadaDone.entries) e.key.name: e.value},
      };

  static PrayerLog fromJson(Map<String, dynamic>? j) {
    if (j == null) return const PrayerLog();
    final names = PrayerName.values.asNameMap(), marks = PrayerMark.values.asNameMap();
    Map<PrayerName, int> counts(Object? raw) => {
          if (raw is Map)
            for (final e in raw.entries)
              if (names[e.key] != null && e.value is num && (e.value as num) >= 0) names[e.key]!: (e.value as num).toInt(),
        };
    final days = <String, Map<PrayerName, PrayerMark>>{};
    final raw = j['days'];
    if (raw is Map) {
      for (final e in raw.entries) {
        if (DateTime.tryParse('${e.key}') == null || e.value is! Map) continue;
        final m = <PrayerName, PrayerMark>{
          for (final x in (e.value as Map).entries)
            if (names[x.key] != null && marks[x.value] != null) names[x.key]!: marks[x.value]!,
        };
        if (m.isNotEmpty) days['${e.key}'] = m;
      }
    }
    return PrayerLog(days: days, qadaEarlier: counts(j['qadaEarlier']), qadaDone: counts(j['qadaDone']));
  }
}

class PrayerLogController extends Notifier<PrayerLog> {
  @override
  PrayerLog build() => PrayerLog.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.prayerLog));

  Future<void> _save(PrayerLog s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.prayerLog, s.toJson());
  }

  /// Sets (or clears, when [m] is null or equal to the current mark) the mark.
  Future<void> setMark(DateTime day, PrayerName p, PrayerMark? m) {
    final k = dayKey(day);
    final d = {...?state.days[k]};
    if (m == null || d[p] == m) {
      d.remove(p);
    } else {
      d[p] = m;
    }
    final days = {...state.days};
    d.isEmpty ? days.remove(k) : days[k] = d;
    return _save(PrayerLog(days: days, qadaEarlier: state.qadaEarlier, qadaDone: state.qadaDone));
  }

  Future<void> setEarlier(PrayerName p, int n) =>
      _save(PrayerLog(days: state.days, qadaEarlier: {...state.qadaEarlier, p: n.clamp(0, 100000)}, qadaDone: state.qadaDone));

  /// Records one made-up prayer (or undoes one with [delta] = -1).
  Future<void> addDone(PrayerName p, int delta) {
    final next = ((state.qadaDone[p] ?? 0) + delta).clamp(0, 1 << 30);
    if (delta > 0 && state.outstanding(p) == 0) return Future.value();
    return _save(PrayerLog(days: state.days, qadaEarlier: state.qadaEarlier, qadaDone: {...state.qadaDone, p: next}));
  }
}

final prayerLogProvider = NotifierProvider<PrayerLogController, PrayerLog>(PrayerLogController.new);
