import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import 'content_models.dart';
import 'content_repository.dart';
import '../learn/dua_memo.dart';
import 'learn_state.dart';

/// Renders [builder] once the content library is loaded.
class ContentGate extends ConsumerWidget {
  const ContentGate({super.key, required this.builder});
  final Widget Function(BuildContext, ContentLibrary) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(contentProvider).when(
          data: (lib) => builder(context, lib),
          loading: () => const Padding(padding: EdgeInsets.all(SirajSpace.xl), child: Center(child: CircularProgressIndicator())),
          error: (e, _) => InfoState(icon: Icons.error_outline, title: context.l10n.contentLoadError, body: '$e'),
        );
  }
}

/// Transparent notice that an editorial text has not been reviewed yet.
class ReviewNotice extends StatelessWidget {
  const ReviewNotice({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    if (compact) {
      return Tooltip(
        message: l.reviewPendingBody,
        child: SirajChip(l.reviewPending, background: t.accentSoft, foreground: t.textPrimary),
      );
    }
    return Container(
      padding: const EdgeInsets.all(SirajSpace.m),
      decoration: BoxDecoration(color: t.accentSoft, borderRadius: BorderRadius.circular(SirajRadius.s)),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(Icons.verified_outlined, size: 20, color: t.accent),
        const SizedBox(width: SirajSpace.s),
        Expanded(
          child: Text('${l.reviewPending}. ${l.reviewPendingBody}', style: Theme.of(context).textTheme.bodySmall),
        ),
      ]),
    );
  }
}

/// Note shown when editorial text is displayed in a fallback language.
class FallbackLanguageNote extends StatelessWidget {
  const FallbackLanguageNote({super.key});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(top: SirajSpace.xs),
        child: Text(context.l10n.contentFallbackNote,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: context.siraj.textSecondary)),
      );
}

class ArabicBlock extends StatelessWidget {
  const ArabicBlock(this.text, {super.key, this.size = 24, this.quran = false});
  final String text;
  final double size;
  final bool quran;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return SizedBox(
      width: double.infinity,
      child: Text(
        text,
        textDirection: TextDirection.rtl,
        textAlign: TextAlign.right,
        style: quran ? quranTextStyle(t, size) : arabicTextStyle(t, size).copyWith(height: 1.9),
      ),
    );
  }
}

String sourceLabel(SourceRef r, String lang, ContentLibrary lib) => switch (r) {
      QuranRef(:final surah, :final ayah) => 'Quran $surah:$ayah',
      HadithRef(:final key) => lib.hadith[key] != null
          ? hadithCitation(lib.hadith[key]!.collection, lib.hadith[key]!.number, lang)
          : key,
    };

/// Wrap of tappable source chips.
class SourceChips extends StatelessWidget {
  const SourceChips(this.refs, {super.key, required this.lib});
  final List<SourceRef> refs;
  final ContentLibrary lib;

  @override
  Widget build(BuildContext context) {
    if (refs.isEmpty) return const SizedBox.shrink();
    final t = context.siraj;
    final lang = context.langCode;
    return Wrap(spacing: 6, runSpacing: 6, children: [
      for (final r in refs)
        ActionChip(
          avatar: Icon(r is QuranRef ? Icons.menu_book_rounded : Icons.format_quote_rounded, size: 16, color: t.primary),
          label: Text(sourceLabel(r, lang, lib)),
          labelStyle: Theme.of(context).textTheme.labelMedium,
          visualDensity: VisualDensity.compact,
          onPressed: () => showSourceSheet(context, r, lib),
        ),
    ]);
  }
}

Future<void> showSourceSheet(BuildContext context, SourceRef r, ContentLibrary lib) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (ctx) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.95,
      builder: (ctx, controller) => ListView(
        controller: controller,
        padding: const EdgeInsets.fromLTRB(SirajSpace.page, 0, SirajSpace.page, SirajSpace.xl),
        children: [
          switch (r) {
            QuranRef(:final surah, :final ayah) => QuranAyahView(surah: surah, ayah: ayah, showOpen: true),
            HadithRef(:final key) => lib.hadith[key] == null ? Text(key) : HadithView(h: lib.hadith[key]!),
          },
        ],
      ),
    ),
  );
}

/// Full hadith: verbatim Arabic + verbatim English translation + citation.
class HadithView extends StatelessWidget {
  const HadithView({super.key, required this.h});
  final HadithText h;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(hadithCitation(h.collection, h.number, context.langCode), style: tt.titleLarge),
      Text(l.hadithBookRef(h.book, h.inBook), style: tt.bodySmall?.copyWith(color: t.textSecondary)),
      const SizedBox(height: SirajSpace.m),
      ArabicBlock(h.ar, size: 20),
      const SizedBox(height: SirajSpace.m),
      Text(l.hadithEnglishSource, style: tt.labelMedium?.copyWith(color: t.textSecondary)),
      const SizedBox(height: SirajSpace.xs),
      Directionality(textDirection: TextDirection.ltr, child: Text(h.en, style: tt.bodyMedium)),
      const SizedBox(height: SirajSpace.m),
      Text(l.hadithSourceNote, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
    ]);
  }
}

/// Ayah text from the verified Quran assets + translation in the app language.
class QuranAyahView extends ConsumerWidget {
  const QuranAyahView({super.key, required this.surah, required this.ayah, this.showOpen = false, this.showTranslit = false, this.fontSize = 26});
  final int surah;
  final int ayah;
  final bool showOpen;
  final bool showTranslit;
  final double fontSize;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final lang = context.langCode;
    final trLang = ref.watch(quranUserProvider).translationFor(lang) ?? (lang == 'ar' ? null : 'en');
    final ar = ref.watch(quranArabicProvider).value;
    final tr = trLang == null ? null : ref.watch(quranTranslationProvider(trLang)).value;
    final tl = showTranslit ? ref.watch(quranTransliterationProvider).value : null;
    final meta = ref.watch(quranMetaProvider).value;
    if (ar == null || meta == null) return const Center(child: CircularProgressIndicator());
    final name = meta.surah(surah).transliteration;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text('$name $surah:$ayah', style: tt.titleMedium),
      const SizedBox(height: SirajSpace.s),
      ArabicBlock(ar[surah - 1][ayah - 1], quran: true, size: fontSize),
      if (tl != null) ...[
        const SizedBox(height: SirajSpace.s),
        Text(tl[surah - 1][ayah - 1], style: tt.bodyMedium?.copyWith(fontStyle: FontStyle.italic, color: t.textSecondary)),
      ],
      if (tr != null) ...[
        const SizedBox(height: SirajSpace.s),
        Text(tr[surah - 1][ayah - 1], style: tt.bodyMedium),
      ],
      if (showOpen)
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton.icon(
            onPressed: () {
              Navigator.of(context).maybePop();
              context.push(Routes.surah(surah, ayah: ayah));
            },
            icon: const Icon(Icons.open_in_new, size: 18),
            label: Text(context.l10n.openInQuran),
          ),
        ),
    ]);
  }
}

/// A complete dua card: Arabic, transliteration, meaning, source, favourite,
/// repeat counter.
class DuaCard extends ConsumerStatefulWidget {
  const DuaCard({super.key, required this.dua, required this.lib, this.dense = false});
  final Dua dua;
  final ContentLibrary lib;
  final bool dense;

  @override
  ConsumerState<DuaCard> createState() => _DuaCardState();
}

class _DuaCardState extends ConsumerState<DuaCard> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    final d = widget.dua;
    final t = context.siraj;
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final lang = context.langCode;
    final learn = ref.watch(learnProvider);
    final fav = learn.favoriteDuas.contains(d.id);
    final h = d.ref == null ? null : widget.lib.hadith[d.ref];
    final refs = <SourceRef>[
      if (d.ref != null) HadithRef(d.ref!),
      for (final (s, a) in d.ayahs) QuranRef(s, a),
    ];
    return SirajCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(child: SourceChips(refs, lib: widget.lib)),
          DuaMemoButton(duaId: d.id),
          IconButton(
            tooltip: fav ? l.removeFavorite : l.addFavorite,
            onPressed: () => ref.read(learnProvider.notifier).toggleFavorite(d.id),
            icon: Icon(fav ? Icons.favorite : Icons.favorite_border, color: fav ? t.accent : t.textSecondary),
          ),
        ]),
        const SizedBox(height: SirajSpace.s),
        if (d.kind == DuaKind.quran)
          for (final (s, a) in d.ayahs) ...[
            QuranAyahView(surah: s, ayah: a, showTranslit: learn.beginner, fontSize: 24),
            const SizedBox(height: SirajSpace.s),
          ]
        else ...[
          ArabicBlock(d.ar ?? '', size: 24),
          if (learn.beginner && d.translit != null) ...[
            const SizedBox(height: SirajSpace.s),
            Text(d.translit!, style: tt.bodyMedium?.copyWith(fontStyle: FontStyle.italic, color: t.textSecondary)),
          ],
          const SizedBox(height: SirajSpace.s),
          if (lang == 'de' && d.de != null) ...[
            Text(l.meaningDraft, style: tt.labelMedium?.copyWith(color: t.textSecondary)),
            Text(d.de!, style: tt.bodyMedium),
          ] else if (h != null && lang != 'ar') ...[
            Text(l.hadithEnglishSource, style: tt.labelMedium?.copyWith(color: t.textSecondary)),
            Directionality(textDirection: TextDirection.ltr, child: Text(h.en, style: tt.bodyMedium, maxLines: widget.dense ? 4 : null, overflow: widget.dense ? TextOverflow.ellipsis : null)),
          ],
          if (d.reviewPending) ...[const SizedBox(height: SirajSpace.s), const ReviewNotice(compact: true)],
        ],
        const SizedBox(height: SirajSpace.s),
        Row(children: [
          Expanded(
            child: Semantics(
              button: true,
              label: l.repeatCounter(_count, d.repeat),
              child: FilledButton.tonalIcon(
                onPressed: () => setState(() => _count = _count >= d.repeat ? 1 : _count + 1),
                icon: Icon(_count >= d.repeat ? Icons.check_circle : Icons.touch_app_outlined),
                label: Text(l.repeatCounter(_count, d.repeat)),
              ),
            ),
          ),
          if (_count > 0)
            IconButton(tooltip: l.resetCounter, onPressed: () => setState(() => _count = 0), icon: const Icon(Icons.restart_alt)),
        ]),
      ]),
    );
  }
}
