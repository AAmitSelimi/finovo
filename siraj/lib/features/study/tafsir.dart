import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';
import 'study_widgets.dart';

/// A bundled tafsir edition (verbatim, see tool/build_tafsir.py and
/// SOURCES.json "tafsir").
class TafsirEdition {
  const TafsirEdition(this.id, this.lang, this.name, this.author);
  final String id;
  final String lang;
  final String name;
  final String author;
}

const tafsirEditions = [
  TafsirEdition('mukhtasar_en', 'en', 'Al-Mukhtasar in Interpreting the Noble Quran', 'Tafsir Center for Quranic Studies'),
  TafsirEdition('mukhtasar_it', 'it', 'Al-Mukhtasar (italiano)', 'Tafsir Center for Quranic Studies'),
  TafsirEdition('mukhtasar_tr', 'tr', 'Al-Muhtasar (Türkçe)', 'Tafsir Center for Quranic Studies'),
  TafsirEdition('mukhtasar_ar', 'ar', 'المختصر في تفسير القرآن الكريم', 'مركز تفسير للدراسات القرآنية'),
  TafsirEdition('jalalayn_ar', 'ar', 'تفسير الجلالين', 'جلال الدين المحلي وجلال الدين السيوطي'),
];

TafsirEdition? tafsirEditionById(String id) => tafsirEditions.where((e) => e.id == id).firstOrNull;

/// The edition in the reader's language, if one is bundled.
TafsirEdition? tafsirForLanguage(String lang) => tafsirEditions.where((e) => e.lang == lang).firstOrNull;

typedef TafsirTable = List<List<String?>>;

TafsirTable _decode(String raw) => [
      for (final s in jsonDecode(raw) as List) [for (final a in s as List) a as String?],
    ];

final tafsirProvider = FutureProvider.family<TafsirTable, String>((ref, id) async {
  final raw = await ref.watch(quranRepositoryProvider).tafsirJson(id);
  return ref.read(quranRepositoryProvider).decode(_decode, raw);
});

/// The commentary covering [a]. Grouped commentaries put the text on the
/// first verse of the group, so an empty verse is covered by the nearest
/// earlier entry in the same surah. Returns the verse the entry starts at.
(AyahRef, String)? tafsirEntry(TafsirTable table, AyahRef a) {
  final col = table[a.surah - 1];
  for (var i = a.ayah - 1; i >= 0; i--) {
    final t = col[i];
    if (t != null) return (AyahRef(a.surah, i + 1), t);
  }
  return null;
}

/// Editions shown side by side; default: the user's language (or English)
/// plus al-Jalalayn.
class TafsirSelection extends Notifier<List<String>> {
  @override
  List<String> build() {
    final raw = ref.watch(sharedPrefsProvider).getStringList(PrefKeys.tafsirEditions);
    final valid = [for (final id in raw ?? const <String>[]) if (tafsirEditionById(id) != null) id];
    return valid;
  }

  Future<void> set(List<String> ids) async {
    state = ids;
    await ref.read(sharedPrefsProvider).setStringList(PrefKeys.tafsirEditions, ids);
  }
}

final tafsirSelectionProvider = NotifierProvider<TafsirSelection, List<String>>(TafsirSelection.new);

List<String> defaultTafsirSelection(String lang) {
  final own = tafsirForLanguage(lang)?.id ?? 'mukhtasar_en';
  return [own, 'jalalayn_ar'];
}

/// Compare bundled tafsir editions for one verse, quoted verbatim with
/// author and source. SIRAJ neither summarises nor rates them.
class TafsirScreen extends ConsumerWidget {
  const TafsirScreen({super.key, required this.ayah});
  final AyahRef ayah;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final lang = context.langCode;
    final stored = ref.watch(tafsirSelectionProvider);
    final selected = stored.isEmpty ? defaultTafsirSelection(lang) : stored;
    final meta = ref.watch(quranMetaProvider).value;
    final wide = MediaQuery.sizeOf(context).width >= 760;

    void go(AyahRef a) => context.pushReplacement(Routes.tafsir(a.surah, a.ayah));

    final cards = [
      for (final id in selected)
        if (tafsirEditionById(id) case final e?) _TafsirCard(edition: e, ayah: ayah),
    ];

    return SirajPage(
      title: l.tafsirTitle,
      showBack: true,
      children: [
        StudyVerseCard(ayah: ayah),
        if (meta != null)
          Row(children: [
            IconButton(
              tooltip: l.previous,
              onPressed: ayah.ayah > 1 ? () => go(AyahRef(ayah.surah, ayah.ayah - 1)) : null,
              icon: const Icon(Icons.chevron_left),
            ),
            Expanded(child: Text(ayah.key, textAlign: TextAlign.center, style: tt.labelLarge)),
            IconButton(
              tooltip: l.next,
              onPressed: ayah.ayah < meta.surah(ayah.surah).ayahCount ? () => go(AyahRef(ayah.surah, ayah.ayah + 1)) : null,
              icon: const Icon(Icons.chevron_right),
            ),
          ]),
        Text(l.tafsirChoose, style: tt.labelLarge),
        const SizedBox(height: 4),
        Wrap(spacing: 6, runSpacing: 6, children: [
          for (final e in tafsirEditions)
            FilterChip(
              label: Text('${e.lang.toUpperCase()} · ${e.id.startsWith('jalalayn') ? 'Jalalayn' : 'Mukhtasar'}'),
              selected: selected.contains(e.id),
              onSelected: (on) {
                final next = on ? [...selected, e.id] : [...selected.where((x) => x != e.id)];
                if (next.isNotEmpty) ref.read(tafsirSelectionProvider.notifier).set(next);
              },
            ),
        ]),
        if (tafsirForLanguage(lang) == null) ...[
          const SizedBox(height: SirajSpace.s),
          SourceNote(l.tafsirNoOwnLanguage, icon: Icons.translate),
        ],
        const SizedBox(height: SirajSpace.m),
        if (wide && cards.length > 1)
          Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            for (final (i, c) in cards.indexed) ...[
              if (i > 0) const SizedBox(width: SirajSpace.s),
              Expanded(child: c),
            ],
          ])
        else
          for (final c in cards) Padding(padding: const EdgeInsets.only(bottom: SirajSpace.s), child: c),
        const SizedBox(height: SirajSpace.s),
        SourceNote(l.tafsirNote),
        const SizedBox(height: SirajSpace.xs),
        Text(l.tafsirSourceLine, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
      ],
    );
  }
}

class _TafsirCard extends ConsumerWidget {
  const _TafsirCard({required this.edition, required this.ayah});
  final TafsirEdition edition;
  final AyahRef ayah;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final rtl = edition.lang == 'ar';
    return SirajCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(edition.name, style: tt.titleSmall?.copyWith(color: t.primary), textDirection: rtl ? TextDirection.rtl : null),
        Text(edition.author, style: tt.labelSmall?.copyWith(color: t.textSecondary), textDirection: rtl ? TextDirection.rtl : null),
        const Divider(),
        switch (ref.watch(tafsirProvider(edition.id))) {
          AsyncData(:final value) => () {
              final e = tafsirEntry(value, ayah);
              if (e == null) return Text(l.tafsirNone, style: tt.bodyMedium);
              return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (e.$1 != ayah) Text(l.tafsirGrouped(e.$1.key), style: tt.labelSmall?.copyWith(color: t.accent)),
                SelectableText(
                  e.$2,
                  textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
                  textAlign: rtl ? TextAlign.right : TextAlign.start,
                  style: rtl ? tt.bodyLarge?.copyWith(fontFamily: 'Amiri', height: 1.8) : tt.bodyMedium?.copyWith(height: 1.5),
                ),
              ]);
            }(),
          AsyncError() => Text(l.errorLoading),
          _ => const LinearProgressIndicator(),
        },
      ]),
    );
  }
}
