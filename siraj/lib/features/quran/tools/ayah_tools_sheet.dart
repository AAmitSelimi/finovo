import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/siraj_theme.dart';
import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/router/app_router.dart';
import '../data/quran_repository.dart';
import '../data/quran_user_state.dart';
import '../domain/quran_models.dart';
import 'ayah_notes.dart';
import 'similar_ayahs.dart';

/// Per-ayah tools: private note, all bundled translations side by side, and
/// near-identical verses (mutashabihat) with the differing words marked.
Future<void> showAyahTools(BuildContext context, AyahRef ayah) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  useRootNavigator: true,
  showDragHandle: true,
  builder: (_) => FractionallySizedBox(heightFactor: 0.88, child: AyahToolsSheet(ayah: ayah)),
);

class AyahToolsSheet extends ConsumerWidget {
  const AyahToolsSheet({super.key, required this.ayah});
  final AyahRef ayah;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final similar = ref.watch(similarAyahsProvider).value?[ayah.key] ?? const <AyahRef>[];
    return DefaultTabController(
      length: 3,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: SirajSpace.page),
            child: Row(
              children: [
                Expanded(child: Text(l.ayahToolsTitle(ayah.key), style: Theme.of(context).textTheme.titleLarge)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: SirajSpace.page - 4),
            child: Wrap(spacing: 6, children: [
              for (final (icon, label, route) in [
                (Icons.library_books_outlined, l.tafsirTitle, Routes.tafsir(ayah.surah, ayah.ayah)),
                (Icons.translate, l.ayahWordsTitle, Routes.ayahWords(ayah.surah, ayah.ayah)),
                (Icons.graphic_eq, l.studioTitle, Routes.audioStudio(ayah.surah, ayah.ayah)),
              ])
                ActionChip(
                  avatar: Icon(icon, size: 18),
                  label: Text(label),
                  onPressed: () {
                    Navigator.of(context).pop();
                    context.push(route);
                  },
                ),
            ]),
          ),
          TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            tabs: [
              Tab(text: l.personalNote),
              Tab(text: l.compareTranslations),
              Tab(text: similar.isEmpty ? l.similarVerses : '${l.similarVerses} (${similar.length})'),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _NoteTab(ayah: ayah),
                _TranslationsTab(ayah: ayah),
                _SimilarTab(ayah: ayah, similar: similar),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _NoteTab extends ConsumerStatefulWidget {
  const _NoteTab({required this.ayah});
  final AyahRef ayah;
  @override
  ConsumerState<_NoteTab> createState() => _NoteTabState();
}

class _NoteTabState extends ConsumerState<_NoteTab> {
  late final _c = TextEditingController(text: ref.read(ayahNotesProvider)[widget.ayah.key]?.text ?? '');
  bool _saved = false;

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _save(String text) async {
    await ref.read(ayahNotesProvider.notifier).setNote(widget.ayah, text);
    if (mounted) setState(() => _saved = true);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final existing = ref.watch(ayahNotesProvider)[widget.ayah.key];
    return ListView(
      padding: const EdgeInsets.all(SirajSpace.page),
      children: [
        Row(
          children: [
            Icon(Icons.lock_outline, size: 18, color: t.textSecondary),
            const SizedBox(width: SirajSpace.s),
            Expanded(
              child: Text(l.notePrivateHint, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: t.textSecondary)),
            ),
          ],
        ),
        const SizedBox(height: SirajSpace.m),
        TextField(
          controller: _c,
          minLines: 5,
          maxLines: 12,
          maxLength: 4000,
          onChanged: (_) => _saved ? setState(() => _saved = false) : null,
          decoration: InputDecoration(hintText: l.noteHint, border: const OutlineInputBorder()),
        ),
        Row(
          children: [
            if (existing != null)
              TextButton.icon(
                onPressed: () async {
                  _c.clear();
                  await _save('');
                },
                icon: const Icon(Icons.delete_outline),
                label: Text(l.delete),
              ),
            const Spacer(),
            if (_saved) ...[
              Icon(Icons.check, color: t.primary, size: 18),
              const SizedBox(width: 4),
              Flexible(child: Text(l.noteSaved, maxLines: 1, overflow: TextOverflow.ellipsis)),
              const SizedBox(width: SirajSpace.s),
            ],
            FilledButton(onPressed: () => _save(_c.text), child: Text(l.save)),
          ],
        ),
      ],
    );
  }
}

class _TranslationsTab extends ConsumerWidget {
  const _TranslationsTab({required this.ayah});
  final AyahRef ayah;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final arabic = ref.watch(quranArabicProvider).value;
    final sources = ref.watch(quranSourcesProvider).value;
    String translator(String lang) => ((sources?['translations'] as Map?)?[lang] as Map?)?['translator'] as String? ?? '';
    return ListView(
      padding: const EdgeInsets.all(SirajSpace.page),
      children: [
        if (arabic != null)
          Text(
            arabic[ayah.surah - 1][ayah.ayah - 1],
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: quranTextStyle(t, 26),
          ),
        const SizedBox(height: SirajSpace.m),
        for (final lang in quranTranslationLanguages)
          Padding(
            padding: const EdgeInsets.only(bottom: SirajSpace.m),
            child: Container(
              padding: const EdgeInsets.all(SirajSpace.m),
              decoration: BoxDecoration(
                color: t.surface,
                border: Border.all(color: t.border),
                borderRadius: BorderRadius.circular(SirajRadius.s),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${languageNativeNames[lang] ?? lang} · ${translator(lang)}',
                    style: tt.labelMedium?.copyWith(color: t.primary, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  switch (ref.watch(quranTranslationProvider(lang))) {
                    AsyncData(:final value) => Text(value[ayah.surah - 1][ayah.ayah - 1], style: tt.bodyLarge),
                    AsyncError() => Text(context.l10n.errorLoading),
                    _ => const LinearProgressIndicator(),
                  },
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _SimilarTab extends ConsumerWidget {
  const _SimilarTab({required this.ayah, required this.similar});
  final AyahRef ayah;
  final List<AyahRef> similar;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final arabic = ref.watch(quranArabicProvider).value;
    final meta = ref.watch(quranMetaProvider).value;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode);
    final translation = lang == null ? null : ref.watch(quranTranslationProvider(lang)).value;
    if (arabic == null || meta == null) return const Center(child: CircularProgressIndicator());
    if (similar.isEmpty) {
      return Padding(padding: const EdgeInsets.all(SirajSpace.page), child: Text(l.similarVersesNone, style: tt.bodyMedium));
    }
    String text(AyahRef r) => arabic[r.surah - 1][r.ayah - 1];
    final own = text(ayah);

    Widget diffText(String a, String b) => Text.rich(
      TextSpan(
        children: [
          for (final (i, w) in diffWords(a, b).indexed) ...[
            if (i > 0) const TextSpan(text: ' '),
            TextSpan(
              text: w.text,
              style: w.differs ? TextStyle(color: t.accent, backgroundColor: t.accentSoft) : null,
            ),
          ],
        ],
      ),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
      style: quranTextStyle(t, 24),
    );

    return ListView(
      padding: const EdgeInsets.all(SirajSpace.page),
      children: [
        Text(l.similarVersesNote, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
        const SizedBox(height: SirajSpace.m),
        for (final other in similar)
          Padding(
            padding: const EdgeInsets.only(bottom: SirajSpace.m),
            child: Container(
              padding: const EdgeInsets.all(SirajSpace.m),
              decoration: BoxDecoration(
                color: t.surface,
                border: Border.all(color: t.border),
                borderRadius: BorderRadius.circular(SirajRadius.s),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.surahRef(meta.surah(ayah.surah).transliteration, ayah.surah, ayah.ayah), style: tt.labelMedium),
                  diffText(own, text(other)),
                  Divider(color: t.border),
                  Row(
                    children: [
                      Expanded(
                        child: Text(l.surahRef(meta.surah(other.surah).transliteration, other.surah, other.ayah), style: tt.labelMedium),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          context.push(Routes.surah(other.surah, ayah: other.ayah));
                        },
                        child: Text(l.openVerse),
                      ),
                    ],
                  ),
                  diffText(text(other), own),
                  if (translation != null) ...[
                    const SizedBox(height: 4),
                    Text(translation[other.surah - 1][other.ayah - 1], style: tt.bodySmall),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}
