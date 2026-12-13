// Shared by the store screenshot generator (test/store_screenshots_test.dart).
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:siraj/features/content/content_models.dart';
import 'package:siraj/features/content/content_repository.dart';
import 'package:siraj/features/quran/data/quran_repository.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';

/// Loads Quran assets synchronously from disk-backed rootBundle, avoiding
/// isolate hops that do not run inside the fake-async test zone.
class TestQuranRepository extends QuranRepository {
  TestQuranRepository() : super(rootBundle);
  static final _meta = QuranMeta.fromJson(jsonDecode(_read('meta.json')) as Map<String, dynamic>);
  static String _read(String f) => _cache[f]!;
  static final Map<String, String> _cache = {};

  static Future<void> preload() async {
    for (final f in [
      'meta.json', 'quran_uthmani.json', 'SOURCES.json', 'similar.json',
      for (final l in ['de', 'en', 'sq', 'it', 'tr']) 'translations/$l.json',
    ]) {
      _cache[f] = await rootBundle.loadString('assets/quran/$f');
    }
    _cache['morphology.json'] = await rootBundle.loadString('assets/quran/morphology.json');
    for (final id in ['jalalayn_ar', 'mukhtasar_ar', 'mukhtasar_en', 'mukhtasar_it', 'mukhtasar_tr']) {
      _cache['tafsir/$id'] = await rootBundle.loadString('assets/tafsir/$id.json');
    }
  }

  static String verse(int s, int a) => ((jsonDecode(_cache['quran_uthmani.json']!) as List)[s - 1] as List)[a - 1] as String;

  List<List<String>> _table(String f) => [
        for (final s in jsonDecode(_cache[f]!) as List) [for (final v in s as List) v as String],
      ];

  @override
  Future<QuranMeta> meta() async => _meta;
  @override
  Future<List<List<String>>> arabic() async => _table('quran_uthmani.json');
  @override
  Future<List<List<String>>> translation(String lang) async => _table('translations/$lang.json');
  @override
  Future<Map<String, dynamic>> sources() async => jsonDecode(_cache['SOURCES.json']!) as Map<String, dynamic>;
  @override
  Future<Map<String, dynamic>> similar() async => jsonDecode(_cache['similar.json']!) as Map<String, dynamic>;
  @override
  Future<String> morphologyJson() async => _cache['morphology.json']!;
  @override
  Future<T> decode<T>(T Function(String) parse, String raw) async => parse(raw);
  @override
  Future<String> tafsirJson(String id) async => _cache['tafsir/$id']!;
}

/// Content loaded up-front, like the Quran assets.
class TestContentRepository extends ContentRepository {
  TestContentRepository() : super(rootBundle);
  static final Map<String, String> _cache = {};
  static Future<void> preload() async {
    for (final f in ['duas.json', 'hadith.json', 'lessons.json', 'nawawi.json', 'prophets.json', 'SOURCES.json']) {
      _cache[f] = await rootBundle.loadString('assets/content/$f');
    }
  }

  @override
  Future<ContentLibrary> load() async => ContentLibrary.fromJson(
        duas: jsonDecode(_cache['duas.json']!) as Map<String, dynamic>,
        hadith: jsonDecode(_cache['hadith.json']!) as Map<String, dynamic>,
        lessons: jsonDecode(_cache['lessons.json']!) as List<dynamic>,
        nawawi: jsonDecode(_cache['nawawi.json']!) as List<dynamic>,
        prophets: jsonDecode(_cache['prophets.json']!) as List<dynamic>,
      );

  @override
  Future<Map<String, dynamic>> sources() async => jsonDecode(_cache['SOURCES.json']!) as Map<String, dynamic>;
}

