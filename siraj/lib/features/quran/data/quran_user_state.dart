import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/prefs.dart';
import '../domain/quran_models.dart';

/// Per-user Quran state stored locally (synced to Supabase in Phase 8).
class QuranUserState {
  const QuranUserState({
    this.lastRead,
    this.lastReadAt,
    this.bookmarks = const {},
    this.translation = 'auto',
    this.fontSize = 28,
    this.showTransliteration = false,
    this.favorites = const {},
    this.reciter = 'alafasy',
    this.speed = 1.0,
    this.repeat = 1,
  });

  final AyahRef? lastRead;
  final DateTime? lastReadAt;

  /// ayah key -> time bookmarked
  final Map<String, DateTime> bookmarks;

  /// 'auto' (app language), 'none', or a language code.
  final String translation;
  final double fontSize;
  final bool showTransliteration;

  /// Favourite ayahs (separate from reading bookmarks): key -> time.
  final Map<String, DateTime> favorites;

  /// Audio: reciter id (see reciters.dart), playback speed, repetitions per ayah.
  final String reciter;
  final double speed;
  final int repeat;

  static const minFont = 20.0;
  static const maxFont = 44.0;

  QuranUserState copyWith({
    AyahRef? lastRead,
    DateTime? lastReadAt,
    Map<String, DateTime>? bookmarks,
    String? translation,
    double? fontSize,
    bool? showTransliteration,
    Map<String, DateTime>? favorites,
    String? reciter,
    double? speed,
    int? repeat,
  }) =>
      QuranUserState(
        lastRead: lastRead ?? this.lastRead,
        lastReadAt: lastReadAt ?? this.lastReadAt,
        bookmarks: bookmarks ?? this.bookmarks,
        translation: translation ?? this.translation,
        fontSize: fontSize ?? this.fontSize,
        showTransliteration: showTransliteration ?? this.showTransliteration,
        favorites: favorites ?? this.favorites,
        reciter: reciter ?? this.reciter,
        speed: speed ?? this.speed,
        repeat: repeat ?? this.repeat,
      );

  /// Resolves the translation language for the given app language.
  String? translationFor(String appLang) {
    if (translation == 'none') return null;
    if (translation != 'auto') {
      return quranTranslationLanguages.contains(translation) ? translation : null;
    }
    return quranTranslationLanguages.contains(appLang) ? appLang : null;
  }

  Map<String, dynamic> toJson() => {
        if (lastRead != null) 'lastRead': lastRead!.key,
        if (lastReadAt != null) 'lastReadAt': lastReadAt!.toIso8601String(),
        'bookmarks': {for (final e in bookmarks.entries) e.key: e.value.toIso8601String()},
        'translation': translation,
        'fontSize': fontSize,
        'translit': showTransliteration,
        'favorites': {for (final e in favorites.entries) e.key: e.value.toIso8601String()},
        'reciter': reciter,
        'speed': speed,
        'repeat': repeat,
      };

  static QuranUserState fromJson(Map<String, dynamic>? j) {
    if (j == null) return const QuranUserState();
    Map<String, DateTime> refs(Object? raw) {
      final out = <String, DateTime>{};
      if (raw is Map) {
        for (final e in raw.entries) {
          final t = DateTime.tryParse('${e.value}');
          if (AyahRef.parse('${e.key}') != null && t != null) out['${e.key}'] = t;
        }
      }
      return out;
    }

    final bm = refs(j['bookmarks']);
    return QuranUserState(
      lastRead: j['lastRead'] is String ? AyahRef.parse(j['lastRead'] as String) : null,
      lastReadAt: j['lastReadAt'] is String ? DateTime.tryParse(j['lastReadAt'] as String) : null,
      bookmarks: bm,
      translation: (j['translation'] as String?) ?? 'auto',
      fontSize: ((j['fontSize'] as num?)?.toDouble() ?? 28).clamp(minFont, maxFont),
      showTransliteration: j['translit'] == true,
      favorites: refs(j['favorites']),
      reciter: (j['reciter'] as String?) ?? 'alafasy',
      speed: ((j['speed'] as num?)?.toDouble() ?? 1.0).clamp(0.5, 2.0),
      repeat: ((j['repeat'] as num?)?.toInt() ?? 1).clamp(1, 10),
    );
  }
}

class QuranUserController extends Notifier<QuranUserState> {
  @override
  QuranUserState build() =>
      QuranUserState.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.quranState));

  Future<void> _save(QuranUserState s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.quranState, s.toJson());
  }

  Future<void> setLastRead(AyahRef r) {
    if (state.lastRead == r) return Future.value();
    return _save(state.copyWith(lastRead: r, lastReadAt: DateTime.now()));
  }

  Future<void> toggleBookmark(AyahRef r) {
    final next = {...state.bookmarks};
    if (next.remove(r.key) == null) next[r.key] = DateTime.now();
    return _save(state.copyWith(bookmarks: next));
  }

  Future<void> toggleFavorite(AyahRef r) {
    final next = {...state.favorites};
    if (next.remove(r.key) == null) next[r.key] = DateTime.now();
    return _save(state.copyWith(favorites: next));
  }

  Future<void> setReciter(String id) => _save(state.copyWith(reciter: id));
  Future<void> setSpeed(double v) => _save(state.copyWith(speed: v.clamp(0.5, 2.0)));
  Future<void> setRepeat(int v) => _save(state.copyWith(repeat: v.clamp(1, 10)));

  Future<void> setTranslation(String v) => _save(state.copyWith(translation: v));

  Future<void> setFontSize(double v) =>
      _save(state.copyWith(fontSize: v.clamp(QuranUserState.minFont, QuranUserState.maxFont)));

  Future<void> setTransliteration(bool v) => _save(state.copyWith(showTransliteration: v));
}

final quranUserProvider =
    NotifierProvider<QuranUserController, QuranUserState>(QuranUserController.new);
