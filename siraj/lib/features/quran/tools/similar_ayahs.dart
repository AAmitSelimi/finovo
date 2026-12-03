import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/quran_repository.dart';
import '../domain/quran_models.dart';

/// Near-identical ayahs (mutashabihat), precomputed from the verified text by
/// tool/build_similar_ayahs.py. Only references are stored.
final similarAyahsProvider = FutureProvider<Map<String, List<AyahRef>>>((ref) async {
  final raw = await ref.watch(quranRepositoryProvider).similar();
  return {
    for (final e in raw.entries) e.key: [for (final k in e.value as List) AyahRef.parse(k as String)!],
  };
});

final _marks = RegExp('[ؐ-ًؚ-ٰٟۖ-ۭـ࣓-ࣿ]');

/// Normalised form of one Arabic word, for comparison only (never displayed).
String normalizeArabicWord(String w) => w
    .replaceAll(_marks, '')
    .replaceAll('ٱ', 'ا')
    .replaceAll('آ', 'ا')
    .replaceAll('أ', 'ا')
    .replaceAll('إ', 'ا')
    .replaceAll('ى', 'ي')
    .replaceAll('ة', 'ه');

/// One word of the original verified text and whether it differs from the
/// compared ayah. Joining all [text]s with single spaces gives the original.
class DiffWord {
  const DiffWord(this.text, this.differs);
  final String text;
  final bool differs;
}

/// Marks the words of [a] that are not part of the longest common word
/// sequence with [b]. The words themselves are never changed.
List<DiffWord> diffWords(String a, String b) {
  final wa = a.split(' ').where((w) => w.isNotEmpty).toList();
  final wb = b.split(' ').where((w) => w.isNotEmpty).toList();
  final na = [for (final w in wa) normalizeArabicWord(w)];
  final nb = [for (final w in wb) normalizeArabicWord(w)];
  final n = na.length, m = nb.length;
  final dp = List.generate(n + 1, (_) => List<int>.filled(m + 1, 0));
  for (var i = n - 1; i >= 0; i--) {
    for (var j = m - 1; j >= 0; j--) {
      dp[i][j] = na[i] == nb[j] ? dp[i + 1][j + 1] + 1 : (dp[i + 1][j] >= dp[i][j + 1] ? dp[i + 1][j] : dp[i][j + 1]);
    }
  }
  final same = List<bool>.filled(n, false);
  var i = 0, j = 0;
  while (i < n && j < m) {
    if (na[i] == nb[j]) {
      same[i] = true;
      i++;
      j++;
    } else if (dp[i + 1][j] >= dp[i][j + 1]) {
      i++;
    } else {
      j++;
    }
  }
  return [for (var k = 0; k < n; k++) DiffWord(wa[k], !same[k])];
}
