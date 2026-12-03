import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/prefs.dart';

/// Local learning state: favourite duas, completed lesson steps, beginner mode.
class LearnState {
  const LearnState({this.favoriteDuas = const {}, this.completed = const {}, this.beginner = true});

  final Set<String> favoriteDuas;

  /// lesson id -> indices of completed steps
  final Map<String, Set<int>> completed;

  /// Beginner mode shows transliteration and meaning under Arabic texts.
  final bool beginner;

  double progress(String lessonId, int steps) => steps == 0 ? 0 : ((completed[lessonId]?.length ?? 0) / steps).clamp(0, 1);

  Map<String, dynamic> toJson() => {
        'favoriteDuas': favoriteDuas.toList()..sort(),
        'completed': {for (final e in completed.entries) e.key: e.value.toList()..sort()},
        'beginner': beginner,
      };

  static LearnState fromJson(Map<String, dynamic>? j) {
    if (j == null) return const LearnState();
    final c = <String, Set<int>>{};
    final raw = j['completed'];
    if (raw is Map) {
      for (final e in raw.entries) {
        if (e.value is List) c['${e.key}'] = {for (final i in e.value as List) if (i is int && i >= 0) i};
      }
    }
    return LearnState(
      favoriteDuas: {for (final f in (j['favoriteDuas'] as List? ?? const [])) if (f is String) f},
      completed: c,
      beginner: j['beginner'] != false,
    );
  }
}

class LearnController extends Notifier<LearnState> {
  @override
  LearnState build() => LearnState.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.learn));

  Future<void> _save(LearnState s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.learn, s.toJson());
  }

  Future<void> toggleFavorite(String duaId) {
    final f = {...state.favoriteDuas};
    if (!f.remove(duaId)) f.add(duaId);
    return _save(LearnState(favoriteDuas: f, completed: state.completed, beginner: state.beginner));
  }

  Future<void> toggleStep(String lessonId, int step) {
    final c = {for (final e in state.completed.entries) e.key: {...e.value}};
    final set = c.putIfAbsent(lessonId, () => <int>{});
    if (!set.remove(step)) set.add(step);
    return _save(LearnState(favoriteDuas: state.favoriteDuas, completed: c, beginner: state.beginner));
  }

  Future<void> setBeginner(bool v) => _save(LearnState(favoriteDuas: state.favoriteDuas, completed: state.completed, beginner: v));
}

final learnProvider = NotifierProvider<LearnController, LearnState>(LearnController.new);
