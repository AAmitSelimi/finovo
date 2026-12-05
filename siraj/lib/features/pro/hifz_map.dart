import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../hifz/hifz_state.dart';
import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';
import '../study/study_widgets.dart';
import 'page_memory.dart';
import 'pro_screen.dart';

/// Hifz-Karte: every page of the Madani mushaf, coloured by what the user
/// memorises. Computed only from the user's hifz plan on this device.

enum PageHifz { none, partly, learning, strong }

class PageInfo {
  const PageInfo(this.page, this.ayahs, this.inPlan, this.strong);
  final int page;
  final List<AyahRef> ayahs;
  final int inPlan, strong;

  PageHifz get status {
    if (inPlan == 0) return PageHifz.none;
    if (inPlan < ayahs.length) return PageHifz.partly;
    return strong == ayahs.length ? PageHifz.strong : PageHifz.learning;
  }
}

/// Ayahs of every page (index 0 = page 1).
List<List<AyahRef>> pageAyahs(QuranMeta m) => [
      for (var p = 1; p <= QuranMeta.totalPages; p++)
        ayahsBetween(m, m.pageStarts[p - 1], p < QuranMeta.totalPages ? m.pageStarts[p] : null),
    ];

List<PageInfo> hifzPages(QuranMeta m, HifzState h, [List<List<AyahRef>>? pages]) {
  final inPlan = <String>{for (final r in h.ranges) for (final a in r.ayahs) a.key};
  return [
    for (final (i, ayahs) in (pages ?? pageAyahs(m)).indexed)
      PageInfo(
        i + 1,
        ayahs,
        ayahs.where((a) => inPlan.contains(a.key)).length,
        ayahs.where((a) => inPlan.contains(a.key) && (h.cards[a.key]?.strong ?? false)).length,
      ),
  ];
}

final _pageAyahsProvider = FutureProvider<List<List<AyahRef>>>((ref) async => pageAyahs(await ref.watch(quranMetaProvider.future)));

class HifzMapScreen extends ConsumerStatefulWidget {
  const HifzMapScreen({super.key});

  @override
  ConsumerState<HifzMapScreen> createState() => _HifzMapScreenState();
}

class _HifzMapScreenState extends ConsumerState<HifzMapScreen> {
  int? _selected;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    final pages = ref.watch(_pageAyahsProvider).value;
    final hifz = ref.watch(hifzProvider);
    final body = <Widget>[];
    Color color(PageHifz s) => switch (s) {
          PageHifz.none => t.border,
          PageHifz.partly => t.accent.withValues(alpha: 0.45),
          PageHifz.learning => t.primary.withValues(alpha: 0.45),
          PageHifz.strong => t.primary,
        };
    if (meta == null || pages == null) {
      body.add(const LinearProgressIndicator());
    } else {
      final info = hifzPages(meta, hifz, pages);
      final ayahsInPlan = info.fold<int>(0, (a, p) => a + p.inPlan);
      final strong = info.fold<int>(0, (a, p) => a + p.strong);
      final full = info.where((p) => p.status == PageHifz.learning || p.status == PageHifz.strong).length;
      body.addAll([
        Text(l.hifzMapDesc, style: tt.bodyMedium),
        const SizedBox(height: SirajSpace.m),
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.hifzMapPages(full, QuranMeta.totalPages), style: tt.titleMedium),
            const SizedBox(height: 4),
            Text(l.hifzMapAyahs(ayahsInPlan, strong, NumberFormat('0.0', context.langCode).format(ayahsInPlan * 100 / QuranMeta.totalAyahs)), style: tt.bodyMedium),
            const SizedBox(height: SirajSpace.s),
            SirajProgressBar(value: ayahsInPlan / QuranMeta.totalAyahs),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        Wrap(spacing: SirajSpace.m, runSpacing: 4, children: [
          for (final (s, label) in [
            (PageHifz.none, l.hifzMapNone),
            (PageHifz.partly, l.hifzMapPartly),
            (PageHifz.learning, l.hifzMapLearning),
            (PageHifz.strong, l.hifzMapStrong),
          ])
            Row(mainAxisSize: MainAxisSize.min, children: [
              Container(width: 12, height: 12, decoration: BoxDecoration(color: color(s), borderRadius: BorderRadius.circular(2))),
              const SizedBox(width: 4),
              Text(label, style: tt.labelSmall),
            ]),
        ]),
        const SizedBox(height: SirajSpace.m),
        for (var j = 1; j <= QuranMeta.totalJuz; j++) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 2),
            child: Text(l.juzNumber(j), style: tt.labelSmall?.copyWith(color: t.textSecondary)),
          ),
          Wrap(spacing: 3, runSpacing: 3, children: [
            for (final p in info.where((p) => meta.juzOf(p.ayahs.first) == j))
              Semantics(
                button: true,
                label: l.pageN(p.page),
                selected: _selected == p.page,
                child: GestureDetector(
                  key: ValueKey('page${p.page}'),
                  onTap: () => setState(() => _selected = p.page),
                  child: Container(
                    width: 14,
                    height: 18,
                    decoration: BoxDecoration(
                      color: color(p.status),
                      borderRadius: BorderRadius.circular(2),
                      border: _selected == p.page ? Border.all(color: t.textPrimary, width: 2) : null,
                    ),
                  ),
                ),
              ),
          ]),
          const SizedBox(height: SirajSpace.s),
        ],
        if (_selected != null) ...[
          const SizedBox(height: SirajSpace.s),
          () {
            final p = info[_selected! - 1];
            final a = p.ayahs.first;
            return SirajCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Text('${l.pageN(p.page)} · ${l.juzNumber(meta.juzOf(a))}', style: tt.titleMedium),
                Text(l.hifzMapPageLine(p.inPlan, p.ayahs.length, p.strong), style: tt.bodyMedium),
                Text(l.surahRef(meta.surah(a.surah).transliteration, a.surah, a.ayah), style: tt.bodySmall),
                const SizedBox(height: SirajSpace.s),
                Wrap(spacing: SirajSpace.s, children: [
                  OutlinedButton(onPressed: () => context.push(Routes.surah(a.surah, ayah: a.ayah)), child: Text(l.openVerse)),
                  if (hifz.ranges.isEmpty)
                    OutlinedButton(onPressed: () => context.push(Routes.hifz), child: Text(l.audioHifzOpenHifz)),
                ]),
              ]),
            );
          }(),
        ],
        const SizedBox(height: SirajSpace.l),
        SourceNote(l.hifzMapSource),
      ]);
    }
    return SirajPage(title: l.hifzMapTitle, showBack: true, children: [
      ProGate(body: l.hifzMapDesc, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
    ]);
  }
}
