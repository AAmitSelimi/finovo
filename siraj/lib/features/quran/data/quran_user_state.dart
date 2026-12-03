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
  });

  final AyahRef? lastRead;
  final DateTime? lastReadAt;

  /// ayah key -> time bookmarked
  final Map<String, DateTime> bookmarks;

  /// 'auto' (app language), 'none', or a language code.
  final String translation;
  final double fontSize;
  final bool showTransliteration;

  static const minFont = 20.0;
  static const maxFont = 44.0;

  QuranUserState copyWith({
    AyahRef? lastRead,
    DateTime? lastReadAt,
    Map<String, DateTime>? bookmarks,
    String? translation,
    double? fontSize,
    bool? showTransliteration,
  }) =>
      QuranUserState(
        lastRead: lastRead ?? this.lastRead,
        lastReadAt: lastReadAt ?? this.lastReadAt,
        bookmarks: bookmarks ?? this.bookmarks,
        translation: translation ?? this.translation,
        fontSize: fontSize ?? this.fontSize,
        showTransliteration: showTransliteration ?? this.showTransliteration,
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
      };

  static QuranUserState fromJson(Map<String, dynamic>? j) {
    if (j == null) return const QuranUserState();
    final bm = <String, DateTime>{};
    final raw = j['bookmarks'];
    if (raw is Map) {
      for (final e in raw.entries) {
        final t = DateTime.tryParse('${e.value}');
        if (AyahRef.parse('${e.key}') != null && t != null) bm['${e.key}'] = t;
      }
    }
    return QuranUserState(
      lastRead: j['lastRead'] is String ? AyahRef.parse(j['lastRead'] as String) : null,
      lastReadAt: j['lastReadAt'] is String ? DateTime.tryParse(j['lastReadAt'] as String) : null,
      bookmarks: bm,
      translation: (j['translation'] as String?) ?? 'auto',
      fontSize: ((j['fontSize'] as num?)?.toDouble() ?? 28).clamp(minFont, maxFont),
      showTransliteration: j['translit'] == true,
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

  Future<void> setTranslation(String v) => _save(state.copyWith(translation: v));

  Future<void> setFontSize(double v) =>
      _save(state.copyWith(fontSize: v.clamp(QuranUserState.minFont, QuranUserState.maxFont)));

  Future<void> setTransliteration(bool v) => _save(state.copyWith(showTransliteration: v));
}

final quranUserProvider =
    NotifierProvider<QuranUserController, QuranUserState>(QuranUserController.new);
