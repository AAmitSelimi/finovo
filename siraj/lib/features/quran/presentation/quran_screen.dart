import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/design/siraj_theme.dart';
import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/components.dart';
import '../data/quran_repository.dart';
import '../data/quran_user_state.dart';
import '../domain/quran_models.dart';
import '../domain/quran_search.dart';
import '../tools/ayah_notes.dart';
import '../../../core/clock.dart';
import '../../hifz/hifz_state.dart';
import '../khatm/khatm_screen.dart';

enum _QuranTab { surahs, juz, bookmarks, search }

/// QURAN tab: surah index, juz index, bookmarks and "continue reading".
class QuranScreen extends ConsumerStatefulWidget {
  const QuranScreen({super.key});

  @override
  ConsumerState<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends ConsumerState<QuranScreen> {
  _QuranTab _tab = _QuranTab.surahs;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final metaAsync = ref.watch(quranMetaProvider);
    return SirajPage(
      title: l.navQuran,
      children: metaAsync.when(
        loading: () => [const Center(child: Padding(padding: EdgeInsets.all(40), child: CircularProgressIndicator()))],
        error: (e, _) => [InfoState(icon: Icons.error_outline, title: l.errorLoading)],
        data: (meta) => [
          _ContinueCard(meta: meta),
          const SizedBox(height: SirajSpace.m),
          const _HifzCard(),
          const SizedBox(height: SirajSpace.m),
          const KhatmCard(),
          const SizedBox(height: SirajSpace.s),
          Wrap(spacing: 6, runSpacing: 6, children: [
            for (final (icon, label, route) in [
              (Icons.route_outlined, l.journeysTitle, Routes.journeys),
              (Icons.translate, l.wordStudyTitle, Routes.words),
              (Icons.travel_explore, l.topicsTitle, Routes.topics),
              (Icons.graphic_eq, l.studioTitle, Routes.audioStudio(1)),
            ])
              ActionChip(avatar: Icon(icon, size: 18), label: Text(label), onPressed: () => context.push(route)),
          ]),
          const SizedBox(height: SirajSpace.l),
          SegmentedButton<_QuranTab>(
            showSelectedIcon: false,
            segments: [
              ButtonSegment(value: _QuranTab.surahs, label: Text(l.surahs)),
              ButtonSegment(value: _QuranTab.juz, label: Text(l.juz)),
              ButtonSegment(value: _QuranTab.bookmarks, label: Text(l.saved)),
              ButtonSegment(value: _QuranTab.search, icon: Tooltip(message: l.fullTextSearch, child: const Icon(Icons.manage_search))),
            ],
            selected: {_tab},
            onSelectionChanged: (s) => setState(() => _tab = s.first),
          ),
          const SizedBox(height: SirajSpace.m),
          ...switch (_tab) {
            _QuranTab.surahs => _surahList(meta),
            _QuranTab.juz => _juzList(meta),
            _QuranTab.bookmarks => [
              ..._bookmarkList(meta),
              const SizedBox(height: SirajSpace.l),
              ..._favoriteList(meta),
              const SizedBox(height: SirajSpace.l),
              ..._notesList(meta),
            ],
            _QuranTab.search => _searchView(meta),
          },
        ],
      ),
    );
  }

  List<Widget> _surahList(QuranMeta meta) {
    final l = context.l10n;
    final q = _query.trim().toLowerCase();
    final list = meta.surahs.where((s) {
      if (q.isEmpty) return true;
      return '${s.number}' == q ||
          s.transliteration.toLowerCase().contains(q) ||
          s.meaningEn.toLowerCase().contains(q) ||
          s.nameArabic.contains(_query.trim());
    }).toList();
    return [
      TextField(
        decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l.searchSurah),
        onChanged: (v) => setState(() => _query = v),
      ),
      const SizedBox(height: SirajSpace.m),
      SirajCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          for (final s in list) _SurahTile(surah: s),
          if (list.isEmpty) Padding(padding: const EdgeInsets.all(SirajSpace.l), child: Text(l.noResults)),
        ]),
      ),
    ];
  }

  List<Widget> _juzList(QuranMeta meta) {
    final l = context.l10n;
    return [
      SirajCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          for (var i = 0; i < QuranMeta.totalJuz; i++)
            ListTile(
              leading: _NumberBadge(i + 1),
              title: Text(l.juzNumber(i + 1)),
              subtitle: Text(l.startsAt(meta.surah(meta.juzStarts[i].surah).transliteration, meta.juzStarts[i].key)),
              onTap: () => context.push(Routes.surah(meta.juzStarts[i].surah, ayah: meta.juzStarts[i].ayah)),
            ),
        ]),
      ),
    ];
  }

  String _fullQuery = '';

  List<Widget> _searchView(QuranMeta meta) {
    final l = context.l10n;
    final t = context.siraj;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode) ?? 'en';
    final ar = ref.watch(quranArabicProvider).value;
    final tr = ref.watch(quranTranslationProvider(lang)).value;
    final tl = ref.watch(quranTransliterationProvider).value;
    final direct = parseReference(_fullQuery, meta);
    final hits = ar == null ? const <SearchHit>[] : searchQuran(_fullQuery, arabic: ar, translation: tr, transliteration: tl);
    return [
      TextField(
        decoration: InputDecoration(prefixIcon: const Icon(Icons.manage_search), hintText: l.fullTextSearchHint),
        onChanged: (v) => setState(() => _fullQuery = v),
      ),
      const SizedBox(height: SirajSpace.s),
      if (direct != null)
        SirajCard(
          onTap: () => context.push(Routes.surah(direct.surah, ayah: direct.ayah)),
          child: Row(children: [
            Icon(Icons.arrow_forward, color: t.primary),
            const SizedBox(width: SirajSpace.s),
            Text('${meta.surah(direct.surah).transliteration} ${direct.key}'),
          ]),
        ),
      if (_fullQuery.trim().length >= 3) ...[
        Text(l.searchResults(hits.length), style: Theme.of(context).textTheme.labelMedium),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (final h in hits.take(100))
              ListTile(
                title: Text('${meta.surah(h.ref.surah).transliteration} ${h.ref.key}'),
                subtitle: Text(
                  switch (h.field) {
                    SearchField.arabic => ar![h.ref.surah - 1][h.ref.ayah - 1],
                    SearchField.translation => tr![h.ref.surah - 1][h.ref.ayah - 1],
                    SearchField.transliteration => tl![h.ref.surah - 1][h.ref.ayah - 1],
                  },
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textDirection: h.field == SearchField.arabic ? TextDirection.rtl : null,
                ),
                onTap: () => context.push(Routes.surah(h.ref.surah, ayah: h.ref.ayah)),
              ),
            if (hits.isEmpty) Padding(padding: const EdgeInsets.all(SirajSpace.l), child: Text(l.noResults)),
          ]),
        ),
      ] else
        Text(l.fullTextSearchDesc, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: t.textSecondary)),
    ];
  }

  List<Widget> _notesList(QuranMeta meta) {
    final l = context.l10n;
    final notes = ref.watch(ayahNotesProvider).entries.toList()..sort((a, b) => b.value.updatedAt.compareTo(a.value.updatedAt));
    if (notes.isEmpty) return const [];
    return [
      SectionHeader(l.myNotes, icon: Icons.sticky_note_2_outlined),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          for (final e in notes)
            if (AyahRef.parse(e.key) case final r? when meta.isValid(r))
              ListTile(
                leading: Icon(Icons.sticky_note_2, color: context.siraj.accent),
                title: Text('${meta.surah(r.surah).transliteration} ${r.key}'),
                subtitle: Text(e.value.text, maxLines: 2, overflow: TextOverflow.ellipsis),
                onTap: () => context.push(Routes.surah(r.surah, ayah: r.ayah)),
              ),
        ]),
      ),
    ];
  }

  List<Widget> _favoriteList(QuranMeta meta) {
    final l = context.l10n;
    final fav = ref.watch(quranUserProvider).favorites.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
    final refs = [for (final e in fav) AyahRef.parse(e.key)].whereType<AyahRef>().where(meta.isValid).toList();
    return [
      SectionHeader(l.favorites, icon: Icons.favorite_outline),
      const SizedBox(height: SirajSpace.s),
      if (refs.isEmpty)
        Text(l.noFavoriteAyahs, style: Theme.of(context).textTheme.bodySmall)
      else
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (final r in refs)
              ListTile(
                leading: Icon(Icons.favorite, color: context.siraj.accent),
                title: Text('${meta.surah(r.surah).transliteration} ${r.key}'),
                onTap: () => context.push(Routes.surah(r.surah, ayah: r.ayah)),
              ),
          ]),
        ),
    ];
  }

  List<Widget> _bookmarkList(QuranMeta meta) {
    final l = context.l10n;
    final bm = ref.watch(quranUserProvider).bookmarks.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final refs = [for (final e in bm) AyahRef.parse(e.key)].whereType<AyahRef>().where(meta.isValid).toList();
    if (refs.isEmpty) {
      return [SirajCard(child: InfoState(icon: Icons.bookmark_border, title: l.noBookmarks, body: l.noBookmarksBody))];
    }
    return [
      SirajCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          for (final r in refs)
            ListTile(
              leading: Icon(Icons.bookmark, color: context.siraj.accent),
              title: Text('${meta.surah(r.surah).transliteration} ${r.key}'),
              subtitle: Text(l.pageOfTotal(meta.pageOf(r), QuranMeta.totalPages)),
              onTap: () => context.push(Routes.surah(r.surah, ayah: r.ayah)),
            ),
        ]),
      ),
    ];
  }
}

class _ContinueCard extends ConsumerWidget {
  const _ContinueCard({required this.meta});
  final QuranMeta meta;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final last = ref.watch(quranUserProvider).lastRead;
    final textTheme = Theme.of(context).textTheme;
    final valid = last != null && meta.isValid(last);
    final page = valid ? meta.pageOf(last) : 0;
    return SirajCard(
      color: t.heroBackground,
      onTap: () => context.push(valid ? Routes.surah(last.surah, ayah: last.ayah) : Routes.surah(1)),
      child: Row(children: [
        Icon(Icons.auto_stories, color: t.id == SirajThemeId.natural ? t.primary : t.heroForeground, size: 34),
        const SizedBox(width: SirajSpace.m),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(valid ? l.continueReading : l.startReading, style: textTheme.labelMedium?.copyWith(color: t.heroMuted)),
            Text(valid ? '${meta.surah(last.surah).transliteration} · ${last.key}' : meta.surah(1).transliteration,
                style: textTheme.titleLarge?.copyWith(color: t.heroForeground)),
            if (valid) ...[
              Text('${l.pageOfTotal(page, QuranMeta.totalPages)} · ${l.juzNumber(meta.juzOf(last))}',
                  style: textTheme.bodySmall?.copyWith(color: t.heroMuted)),
              const SizedBox(height: SirajSpace.s),
              SirajProgressBar(value: page / QuranMeta.totalPages),
            ],
          ]),
        ),
        const SizedBox(width: SirajSpace.s),
        CircleChevron(onDark: t.id == SirajThemeId.heritage),
      ]),
    );
  }
}

class _SurahTile extends StatelessWidget {
  const _SurahTile({required this.surah});
  final SurahInfo surah;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    final meaning = context.langCode == 'tr' ? surah.meaningTr : surah.meaningEn;
    return ListTile(
      leading: _NumberBadge(surah.number),
      title: Text(surah.transliteration),
      subtitle: Text(
        '${surah.revelation == 'meccan' ? l.meccan : l.medinan} · ${l.ayahCount(surah.ayahCount)}'
        '${context.langCode == 'en' || context.langCode == 'tr' ? ' · $meaning' : ''}',
      ),
      trailing: Text(surah.nameArabic,
          textDirection: TextDirection.rtl,
          style: TextStyle(fontFamily: SirajFonts.quran, fontSize: 22, color: t.primary)),
      onTap: () => context.push(Routes.surah(surah.number)),
    );
  }
}

class _NumberBadge extends StatelessWidget {
  const _NumberBadge(this.n);
  final int n;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: t.primarySoft,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: t.gold.withValues(alpha: 0.5)),
      ),
      child: Text('$n', style: Theme.of(context).textTheme.labelLarge?.copyWith(color: t.navOnSelected)),
    );
  }
}

class _HifzCard extends ConsumerWidget {
  const _HifzCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final hifz = ref.watch(hifzProvider);
    final due = hifz.due(ref.watch(todayProvider)).length;
    return SirajCard(
      onTap: () => context.push(Routes.hifz),
      child: Row(children: [
        Icon(Icons.psychology_outlined, color: t.primary, size: 30),
        const SizedBox(width: SirajSpace.m),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.hifzTitle, style: Theme.of(context).textTheme.titleMedium),
            Text(
              hifz.ranges.isEmpty ? l.hifzCardEmpty : (due == 0 ? l.hifzNothingDue : l.hifzDue(due)),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ]),
        ),
        const CircleChevron(),
      ]),
    );
  }
}
