import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:siraj/features/quran/domain/quran_models.dart';

/// Guards the canonical Quran text: any change to a bundled Quran file breaks
/// these tests. Never "fix" a failure here by updating the checksum unless
/// the asset was regenerated from the verified upstream source with
/// tool/build_quran_assets.py.
void main() {
  final dir = Directory('assets/quran');
  final sources = jsonDecode(File('${dir.path}/SOURCES.json').readAsStringSync()) as Map<String, dynamic>;
  final checksums = (sources['checksums'] as Map).cast<String, String>();
  final meta = QuranMeta.fromJson(jsonDecode(File('${dir.path}/meta.json').readAsStringSync()) as Map<String, dynamic>);

  test('every Quran asset matches its recorded SHA-256 checksum', () {
    expect(checksums.keys, containsAll(['quran_uthmani.json', 'meta.json', 'transliteration_en.json']));
    for (final lang in quranTranslationLanguages) {
      expect(checksums.keys, contains('translations/$lang.json'));
    }
    for (final e in checksums.entries) {
      final digest = sha256.convert(File('${dir.path}/${e.key}').readAsBytesSync()).toString();
      expect(digest, e.value, reason: '${e.key} was modified');
    }
  });

  test('structure: 114 surahs, 6236 ayat, 30 juz, 604 pages', () {
    expect(meta.surahs.length, 114);
    expect(meta.surahs.fold<int>(0, (a, s) => a + s.ayahCount), QuranMeta.totalAyahs);
    expect(meta.juzStarts.length, 30);
    expect(meta.pageStarts.length, 604);
    expect(meta.sajdas.length, 15);
  });

  test('Arabic, transliteration and all translations align verse-by-verse', () {
    final files = ['quran_uthmani.json', 'transliteration_en.json', for (final l in quranTranslationLanguages) 'translations/$l.json'];
    for (final f in files) {
      final table = jsonDecode(File('${dir.path}/$f').readAsStringSync()) as List;
      expect(table.length, 114, reason: f);
      for (var i = 0; i < 114; i++) {
        final verses = table[i] as List;
        expect(verses.length, meta.surahs[i].ayahCount, reason: '$f surah ${i + 1}');
        expect(verses.every((v) => v is String && v.trim().isNotEmpty), isTrue, reason: '$f surah ${i + 1}');
      }
    }
  });

  test('page and juz lookup', () {
    expect(meta.pageOf(const AyahRef(1, 1)), 1);
    expect(meta.pageOf(const AyahRef(2, 1)), 2);
    expect(meta.pageOf(const AyahRef(114, 6)), 604);
    expect(meta.juzOf(const AyahRef(1, 1)), 1);
    expect(meta.juzOf(const AyahRef(2, 141)), 1);
    expect(meta.juzOf(const AyahRef(2, 142)), 2);
    expect(meta.juzOf(const AyahRef(78, 1)), 30);
    expect(meta.juzOf(const AyahRef(114, 6)), 30);
    expect(meta.globalIndex(const AyahRef(114, 6)), 6235);
    expect(meta.isValid(const AyahRef(1, 8)), isFalse);
    expect(meta.isValid(const AyahRef(115, 1)), isFalse);
  });

  test('all ayah-of-the-day references exist', () {
    for (final r in ayahOfTheDayRefs) {
      expect(meta.isValid(r), isTrue, reason: r.key);
    }
    expect(ayahOfTheDay(DateTime(2026, 12, 3)), isIn(ayahOfTheDayRefs));
  });
}
