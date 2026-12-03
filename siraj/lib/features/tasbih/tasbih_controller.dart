import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/clock.dart';
import '../../core/storage/prefs.dart';

/// A selectable dhikr phrase. [id] keys the localized meaning.
class Dhikr {
  const Dhikr(this.id, this.arabic, this.transliteration, this.defaultTarget);
  final String id;
  final String arabic;
  final String transliteration;
  final int defaultTarget;
}

/// Common dhikr phrases (wording as in the Sunnah collections).
const dhikrList = [
  Dhikr('subhanallah', 'سُبْحَانَ ٱللَّٰهِ', 'Subḥāna-llāh', 33),
  Dhikr('alhamdulillah', 'ٱلْحَمْدُ لِلَّٰهِ', 'Al-ḥamdu li-llāh', 33),
  Dhikr('allahuakbar', 'ٱللَّٰهُ أَكْبَرُ', 'Allāhu akbar', 33),
  Dhikr('lailahaillallah', 'لَا إِلَٰهَ إِلَّا ٱللَّٰهُ', 'Lā ilāha illa-llāh', 100),
  Dhikr('astaghfirullah', 'أَسْتَغْفِرُ ٱللَّٰهَ', 'Astaghfiru-llāh', 100),
  Dhikr('subhanallahwabihamdihi', 'سُبْحَانَ ٱللَّٰهِ وَبِحَمْدِهِ', 'Subḥāna-llāhi wa bi-ḥamdih', 100),
  Dhikr('lahawla', 'لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِٱللَّٰهِ', 'Lā ḥawla wa lā quwwata illā bi-llāh', 100),
  Dhikr('salawat', 'ٱللَّٰهُمَّ صَلِّ عَلَىٰ مُحَمَّدٍ', 'Allāhumma ṣalli ʿalā Muḥammad', 100),
];

Dhikr dhikrById(String id) => dhikrList.firstWhere((d) => d.id == id, orElse: () => dhikrList.first);

class TasbihSession {
  const TasbihSession({required this.dhikrId, required this.count, required this.target, required this.endedAt});
  final String dhikrId;
  final int count;
  final int target;
  final DateTime endedAt;

  Map<String, dynamic> toJson() => {'d': dhikrId, 'c': count, 't': target, 'e': endedAt.toIso8601String()};

  static TasbihSession? fromJson(Object? j) {
    if (j is! Map) return null;
    final e = DateTime.tryParse('${j['e']}');
    if (e == null || j['c'] is! int || j['t'] is! int || j['d'] is! String) return null;
    return TasbihSession(dhikrId: j['d'] as String, count: j['c'] as int, target: j['t'] as int, endedAt: e);
  }
}

class TasbihState {
  const TasbihState({
    this.dhikrId = 'subhanallah',
    this.count = 0,
    this.target = 33,
    this.vibration = true,
    this.daily = const {},
    this.history = const [],
  });

  final String dhikrId;
  final int count;
  final int target;
  final bool vibration;

  /// yyyy-mm-dd -> total count that day
  final Map<String, int> daily;

  /// Most recent first, max [maxHistory].
  final List<TasbihSession> history;

  static const maxHistory = 50;

  bool get targetReached => target > 0 && count >= target;

  TasbihState copyWith({
    String? dhikrId,
    int? count,
    int? target,
    bool? vibration,
    Map<String, int>? daily,
    List<TasbihSession>? history,
  }) =>
      TasbihState(
        dhikrId: dhikrId ?? this.dhikrId,
        count: count ?? this.count,
        target: target ?? this.target,
        vibration: vibration ?? this.vibration,
        daily: daily ?? this.daily,
        history: history ?? this.history,
      );

  Map<String, dynamic> toJson() => {
        'dhikr': dhikrId,
        'count': count,
        'target': target,
        'vibration': vibration,
        'daily': daily,
        'history': [for (final h in history) h.toJson()],
      };

  static TasbihState fromJson(Map<String, dynamic>? j) {
    if (j == null) return const TasbihState();
    final daily = <String, int>{};
    if (j['daily'] is Map) {
      for (final e in (j['daily'] as Map).entries) {
        if (e.value is int) daily['${e.key}'] = e.value as int;
      }
    }
    return TasbihState(
      dhikrId: dhikrById('${j['dhikr']}').id,
      count: (j['count'] as int?)?.clamp(0, 1000000) ?? 0,
      target: (j['target'] as int?)?.clamp(0, 100000) ?? 33,
      vibration: j['vibration'] != false,
      daily: daily,
      history: [
        for (final h in (j['history'] as List?) ?? const []) ?TasbihSession.fromJson(h),
      ],
    );
  }
}

String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class TasbihController extends Notifier<TasbihState> {
  @override
  TasbihState build() => TasbihState.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.tasbih));

  DateTime get _now => ref.read(clockProvider)();

  Future<void> _save(TasbihState s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.tasbih, s.toJson());
  }

  /// Adds one count. Returns true when the target was just reached.
  Future<bool> increment() async {
    final key = dayKey(_now);
    final next = state.copyWith(
      count: state.count + 1,
      daily: {...state.daily, key: (state.daily[key] ?? 0) + 1},
    );
    await _save(next);
    return next.target > 0 && next.count == next.target;
  }

  /// Ends the current session (stored in history if count > 0) and resets.
  Future<void> reset() async {
    final history = state.count > 0
        ? [
            TasbihSession(dhikrId: state.dhikrId, count: state.count, target: state.target, endedAt: _now),
            ...state.history,
          ].take(TasbihState.maxHistory).toList()
        : state.history;
    await _save(state.copyWith(count: 0, history: history));
  }

  Future<void> selectDhikr(Dhikr d) async {
    await reset();
    await _save(state.copyWith(dhikrId: d.id, target: d.defaultTarget));
  }

  Future<void> setTarget(int target) => _save(state.copyWith(target: target.clamp(0, 100000)));

  Future<void> setVibration(bool v) => _save(state.copyWith(vibration: v));

  Future<void> clearHistory() => _save(state.copyWith(history: const [], daily: const {}));
}

final tasbihProvider = NotifierProvider<TasbihController, TasbihState>(TasbihController.new);
