import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../content/content_models.dart';
import '../content/content_repository.dart';
import '../content/content_widgets.dart';
import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';
import 'knowledge_index.dart';

/// Index over the approved knowledge base for a UI language.
final knowledgeIndexProvider = FutureProvider.family<(KnowledgeIndex, ContentLibrary), String>((ref, lang) async {
  final lib = await ref.watch(contentProvider.future);
  final trLang = quranTranslationLanguages.contains(lang) ? lang : 'en';
  final tr = await ref.watch(quranTranslationProvider(trLang).future);
  final meta = await ref.watch(quranMetaProvider.future);
  final docs = buildDocs(lib: lib, lang: lang, translation: tr, surahNames: [for (final s in meta.surahs) s.transliteration]);
  return (KnowledgeIndex(docs), lib);
});

/// SIRAJ AI – answers only with cited passages from the approved knowledge
/// base. No text is generated; if nothing reliable matches, it says so.
/// Questions are kept in memory only and never stored or sent anywhere.
class AiScreen extends ConsumerStatefulWidget {
  const AiScreen({super.key});
  @override
  ConsumerState<AiScreen> createState() => _AiScreenState();
}

class _AiScreenState extends ConsumerState<AiScreen> {
  final _c = TextEditingController();
  final _answers = <Answer>[];

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _ask() async {
    final q = _c.text.trim();
    if (q.isEmpty) return;
    final (index, lib) = await ref.read(knowledgeIndexProvider(context.langCode).future);
    setState(() {
      _answers.insert(0, answer(index, lib, q));
      _c.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final ready = ref.watch(knowledgeIndexProvider(context.langCode));
    return SirajPage(
      title: l.moduleAi,
      showBack: true,
      children: [
        SirajCard(
          color: t.primarySoft,
          child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.info_outline, color: t.primary),
            const SizedBox(width: SirajSpace.s),
            Expanded(child: Text(l.aiIntro, style: tt.bodySmall)),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        TextField(
          controller: _c,
          enabled: ready.hasValue,
          textInputAction: TextInputAction.search,
          onSubmitted: (_) => _ask(),
          decoration: InputDecoration(
            hintText: ready.hasValue ? l.aiHint : l.aiLoading,
            border: const OutlineInputBorder(),
            suffixIcon: IconButton(tooltip: l.aiAsk, onPressed: ready.hasValue ? _ask : null, icon: const Icon(Icons.send)),
          ),
        ),
        const SizedBox(height: SirajSpace.m),
        if (_answers.isEmpty)
          Wrap(spacing: 6, runSpacing: 6, children: [
            for (final s in [l.aiSample1, l.aiSample2, l.aiSample3])
              ActionChip(label: Text(s), onPressed: ready.hasValue ? () { _c.text = s; _ask(); } : null),
          ]),
        for (final a in _answers) ...[
          _AnswerCard(a: a, lib: ready.value!.$2),
          const SizedBox(height: SirajSpace.m),
        ],
      ],
    );
  }
}

class _AnswerCard extends StatelessWidget {
  const _AnswerCard({required this.a, required this.lib});
  final Answer a;
  final ContentLibrary lib;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    return SirajCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.person_outline, size: 18, color: t.textSecondary),
          const SizedBox(width: SirajSpace.xs),
          Expanded(child: Text(a.query, style: tt.titleSmall)),
        ]),
        const Divider(),
        if (a.isEmpty) ...[
          Text(l.aiNoAnswer, style: tt.bodyMedium),
        ] else ...[
          Text(l.aiFoundSources, style: tt.labelMedium?.copyWith(color: t.textSecondary)),
          const SizedBox(height: SirajSpace.xs),
          for (final h in [...a.knowledge, ...a.ayahs]) _HitTile(h: h, lib: lib),
          if (a.differences.isNotEmpty) ...[
            const SizedBox(height: SirajSpace.s),
            Container(
              padding: const EdgeInsets.all(SirajSpace.s),
              decoration: BoxDecoration(color: t.accentSoft, borderRadius: BorderRadius.circular(SirajRadius.s)),
              child: Row(children: [
                Icon(Icons.balance, size: 18, color: t.accent),
                const SizedBox(width: SirajSpace.s),
                Expanded(child: Text(l.aiDifferences, style: tt.bodySmall)),
              ]),
            ),
          ],
          const SizedBox(height: SirajSpace.s),
          Text(l.aiDisclaimer, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
        ],
      ]),
    );
  }
}

class _HitTile extends StatelessWidget {
  const _HitTile({required this.h, required this.lib});
  final Hit h;
  final ContentLibrary lib;

  @override
  Widget build(BuildContext context) {
    final d = h.doc;
    final icon = switch (d.kind) {
      DocKind.lesson => Icons.school_outlined,
      DocKind.dua => Icons.volunteer_activism_outlined,
      DocKind.hadith || DocKind.nawawi => Icons.format_quote_rounded,
      DocKind.ayah => Icons.menu_book_rounded,
    };
    final snippet = d.text.length > 180 ? '${d.text.substring(0, 180)}…' : d.text;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: context.siraj.primary),
      title: Text(d.kind == DocKind.dua ? (lib.dua(d.id)?.ref != null ? hadithCitation(lib.hadith[lib.dua(d.id)!.ref]!.collection, lib.hadith[lib.dua(d.id)!.ref]!.number, context.langCode) : d.title) : d.title),
      subtitle: Text(snippet, maxLines: 3, overflow: TextOverflow.ellipsis),
      onTap: () {
        switch (d.kind) {
          case DocKind.lesson:
            context.push(Routes.lesson(d.lessonId!));
          case DocKind.ayah:
            showSourceSheet(context, QuranRef(d.surah!, d.ayah!), lib);
          case DocKind.hadith:
            showSourceSheet(context, HadithRef(d.id), lib);
          case DocKind.nawawi:
            context.push(Routes.nawawi);
          case DocKind.dua:
            context.push(Routes.duaCategory(lib.dua(d.id)!.category));
        }
      },
    );
  }
}
