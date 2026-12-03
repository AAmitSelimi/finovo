import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/prefs.dart';
import '../domain/quran_models.dart';

/// A private reflection on one ayah. Stored only on this device (included in
/// the GDPR export, removed by "delete all data"); never shared or synced.
class AyahNote {
  const AyahNote(this.text, this.updatedAt);
  final String text;
  final DateTime updatedAt;
}

class AyahNotesController extends Notifier<Map<String, AyahNote>> {
  @override
  Map<String, AyahNote> build() {
    final raw = readJson(ref.watch(sharedPrefsProvider), PrefKeys.ayahNotes) ?? const {};
    final out = <String, AyahNote>{};
    for (final e in raw.entries) {
      final v = e.value;
      if (AyahRef.parse(e.key) == null || v is! Map) continue;
      final text = v['t'], at = DateTime.tryParse('${v['at']}');
      if (text is String && text.trim().isNotEmpty && at != null) out[e.key] = AyahNote(text, at);
    }
    return out;
  }

  Future<void> _save(Map<String, AyahNote> next) async {
    state = next;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.ayahNotes, {
      for (final e in next.entries) e.key: {'t': e.value.text, 'at': e.value.updatedAt.toIso8601String()},
    });
  }

  Future<void> setNote(AyahRef r, String text, {DateTime? now}) {
    final next = {...state};
    if (text.trim().isEmpty) {
      next.remove(r.key);
    } else {
      next[r.key] = AyahNote(text.trim(), now ?? DateTime.now());
    }
    return _save(next);
  }
}

final ayahNotesProvider = NotifierProvider<AyahNotesController, Map<String, AyahNote>>(AyahNotesController.new);
