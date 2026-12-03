import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/quran_models.dart';

typedef VerseTable = List<List<String>>;

List<List<String>> _decodeTable(String raw) => [
      for (final s in jsonDecode(raw) as List) [for (final v in s as List) v as String],
    ];

/// Loads the bundled, verified Quran assets (fully offline).
class QuranRepository {
  QuranRepository(this._bundle);
  final AssetBundle _bundle;

  Future<QuranMeta> meta() async =>
      QuranMeta.fromJson(jsonDecode(await _bundle.loadString('assets/quran/meta.json')) as Map<String, dynamic>);

  Future<VerseTable> _table(String path) async =>
      compute(_decodeTable, await _bundle.loadString(path, cache: false));

  Future<VerseTable> arabic() => _table('assets/quran/quran_uthmani.json');

  Future<VerseTable> transliteration() => _table('assets/quran/transliteration_en.json');

  Future<VerseTable> translation(String lang) {
    assert(quranTranslationLanguages.contains(lang));
    return _table('assets/quran/translations/$lang.json');
  }

  Future<Map<String, dynamic>> sources() async =>
      jsonDecode(await _bundle.loadString('assets/quran/SOURCES.json')) as Map<String, dynamic>;

  /// Near-identical ayahs (references only), see tool/build_similar_ayahs.py.
  Future<Map<String, dynamic>> similar() async =>
      jsonDecode(await _bundle.loadString('assets/quran/similar.json')) as Map<String, dynamic>;

  /// Quranic Arabic Corpus morphology, re-encoded (tool/build_morphology.py).
  Future<String> morphologyJson() => _bundle.loadString('assets/quran/morphology.json', cache: false);

  /// Decodes a large asset off the UI thread.
  Future<T> decode<T>(T Function(String) parse, String raw) => compute(parse, raw);

  /// One bundled tafsir edition (tool/build_tafsir.py), verbatim.
  Future<String> tafsirJson(String id) => _bundle.loadString('assets/tafsir/$id.json', cache: false);
}

final quranRepositoryProvider = Provider<QuranRepository>((ref) => QuranRepository(rootBundle));

final quranMetaProvider =
    FutureProvider<QuranMeta>((ref) => ref.watch(quranRepositoryProvider).meta());

final quranArabicProvider =
    FutureProvider<VerseTable>((ref) => ref.watch(quranRepositoryProvider).arabic());

final quranTransliterationProvider =
    FutureProvider<VerseTable>((ref) => ref.watch(quranRepositoryProvider).transliteration());

final quranTranslationProvider = FutureProvider.family<VerseTable, String>(
    (ref, lang) => ref.watch(quranRepositoryProvider).translation(lang));

final quranSourcesProvider =
    FutureProvider<Map<String, dynamic>>((ref) => ref.watch(quranRepositoryProvider).sources());
