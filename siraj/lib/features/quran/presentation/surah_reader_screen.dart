import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';

import '../../../core/design/siraj_theme.dart';
import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/router/app_router.dart';
import '../../../core/widgets/components.dart';
import '../data/quran_repository.dart';
import '../data/quran_user_state.dart';
import '../audio/quran_audio.dart';
import '../audio/reciters.dart';
import '../domain/quran_models.dart';
import '../tools/ayah_notes.dart';
import '../tools/ayah_tools_sheet.dart';

/// Reads one surah: verified Arabic text, optional transliteration and
/// translation. The last visible ayah is saved as reading position.
class SurahReaderScreen extends ConsumerStatefulWidget {
  const SurahReaderScreen({super.key, required this.surah, this.initialAyah});
  final int surah;
  final int? initialAyah;

  @override
  ConsumerState<SurahReaderScreen> createState() => _SurahReaderScreenState();
}

class _SurahReaderScreenState extends ConsumerState<SurahReaderScreen> {
  final _positions = ItemPositionsListener.create();
  final _scroll = ItemScrollController();
  Timer? _debounce;
  int _topAyah = 1;

  @override
  void initState() {
    super.initState();
    _topAyah = widget.initialAyah ?? 1;
    _positions.itemPositions.addListener(_onScroll);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _positions.itemPositions.removeListener(_onScroll);
    super.dispose();
  }

  void _onScroll() {
    final visible = _positions.itemPositions.value.where((p) => p.itemTrailingEdge > 0.1).toList();
    if (visible.isEmpty) return;
    visible.sort((a, b) => a.index.compareTo(b.index));
    // Index 0 is the surah header; ayah n is at index n.
    final ayah = visible.first.index.clamp(1, 1 << 20);
    if (ayah != _topAyah) setState(() => _topAyah = ayah);
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () {
      if (!mounted) return;
      ref.read(quranUserProvider.notifier).setLastRead(AyahRef(widget.surah, _topAyah));
    });
  }

  void _openSettings() {
    showModalBottomSheet<void>(context: context, builder: (_) => const _ReaderSettingsSheet());
  }

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    final meta = ref.watch(quranMetaProvider).value;
    final arabic = ref.watch(quranArabicProvider);
    final user = ref.watch(quranUserProvider);
    final lang = user.translationFor(context.langCode);
    final translation = lang == null ? null : ref.watch(quranTranslationProvider(lang)).value;
    final translit = user.showTransliteration ? ref.watch(quranTransliterationProvider).value : null;

    final info = meta?.surah(widget.surah);
    final audio = ref.watch(quranAudioProvider);
    ref.listen(quranAudioProvider.select((a) => (a.surah, a.ayah)), (_, next) {
      final (s, a) = next;
      if (s == widget.surah && a != null && _scroll.isAttached) {
        _scroll.scrollTo(index: a, duration: const Duration(milliseconds: 400), alignment: 0.1);
      }
    });
    return Scaffold(
      bottomNavigationBar: audio.active ? _AudioBar(state: audio, surahName: meta?.surah(audio.surah!).transliteration ?? '') : null,
      backgroundColor: t.background,
      appBar: AppBar(
        backgroundColor: t.background,
        title: info == null
            ? null
            : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(info.transliteration, style: Theme.of(context).textTheme.titleLarge),
                Text(
                  '${l.pageOfTotal(meta!.pageOf(AyahRef(widget.surah, _topAyah.clamp(1, info.ayahCount))), QuranMeta.totalPages)}'
                  ' · ${l.juzNumber(meta.juzOf(AyahRef(widget.surah, _topAyah.clamp(1, info.ayahCount))))}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ]),
        actions: [
          IconButton(
            tooltip: l.playSurah,
            onPressed: () => audio.surah == widget.surah
                ? ref.read(quranAudioProvider.notifier).toggle()
                : ref.read(quranAudioProvider.notifier).play(widget.surah, fromAyah: _topAyah.clamp(1, info?.ayahCount ?? 1)),
            icon: Icon(audio.surah == widget.surah && audio.playing ? Icons.pause_circle_outline : Icons.headphones_outlined),
          ),
          IconButton(tooltip: l.readerSettings, onPressed: _openSettings, icon: const Icon(Icons.text_fields)),
          if (widget.surah > 1)
            IconButton(
              tooltip: l.previousSurah,
              onPressed: () => context.pushReplacement(Routes.surah(widget.surah - 1)),
              icon: const Icon(Icons.skip_previous_outlined),
            ),
          if (widget.surah < 114)
            IconButton(
              tooltip: l.nextSurah,
              onPressed: () => context.pushReplacement(Routes.surah(widget.surah + 1)),
              icon: const Icon(Icons.skip_next_outlined),
            ),
        ],
      ),
      body: arabic.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => InfoState(icon: Icons.error_outline, title: l.errorLoading),
        data: (ar) {
          if (meta == null || info == null) return const Center(child: CircularProgressIndicator());
          final verses = ar[widget.surah - 1];
          final start = (widget.initialAyah ?? 1).clamp(1, verses.length);
          return ScrollablePositionedList.builder(
            itemScrollController: _scroll,
            itemPositionsListener: _positions,
            initialScrollIndex: start == 1 ? 0 : start,
            padding: const EdgeInsets.fromLTRB(SirajSpace.l, 0, SirajSpace.l, 48),
            itemCount: verses.length + 1,
            itemBuilder: (context, i) {
              if (i == 0) return _SurahHeader(info: info, bismillah: info.hasBismillahHeader ? ar[0][0] : null);
              final r = AyahRef(widget.surah, i);
              return _AyahItem(
                ref0: r,
                arabic: verses[i - 1],
                translation: translation?[widget.surah - 1][i - 1],
                transliteration: translit?[widget.surah - 1][i - 1],
                fontSize: user.fontSize,
                bookmarked: user.bookmarks.containsKey(r.key),
                favorite: user.favorites.containsKey(r.key),
                isSajda: meta.sajdas.contains(r),
                highlighted: widget.initialAyah == i,
                playing: audio.surah == widget.surah && audio.ayah == i,
              );
            },
          );
        },
      ),
    );
  }
}

class _SurahHeader extends StatelessWidget {
  const _SurahHeader({required this.info, required this.bismillah});
  final SurahInfo info;
  final String? bismillah;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    return Padding(
      padding: const EdgeInsets.only(top: SirajSpace.s, bottom: SirajSpace.l),
      child: SirajCard(
        color: t.heroBackground,
        child: Column(children: [
          Text(info.nameArabic,
              textDirection: TextDirection.rtl,
              style: quranTextStyle(t, 34).copyWith(color: t.heroForeground, height: 1.6)),
          Text('${info.transliteration} · ${info.revelation == 'meccan' ? l.meccan : l.medinan} · ${l.ayahCount(info.ayahCount)}',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: t.heroMuted)),
          if (bismillah != null) ...[
            const SizedBox(height: SirajSpace.m),
            Text(bismillah!,
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.center,
                style: quranTextStyle(t, 26).copyWith(color: t.heroForeground)),
          ],
        ]),
      ),
    );
  }
}

class _AyahItem extends ConsumerWidget {
  const _AyahItem({
    required this.ref0,
    required this.arabic,
    required this.translation,
    required this.transliteration,
    required this.fontSize,
    required this.bookmarked,
    required this.favorite,
    required this.isSajda,
    required this.highlighted,
    required this.playing,
  });

  final AyahRef ref0;
  final String arabic;
  final String? translation;
  final String? transliteration;
  final double fontSize;
  final bool bookmarked;
  final bool favorite;
  final bool isSajda;
  final bool highlighted;
  final bool playing;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: SirajSpace.m),
      child: SirajCard(
        borderColor: playing ? t.primary : (highlighted ? t.accent : null),
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(color: t.primarySoft, borderRadius: BorderRadius.circular(SirajRadius.pill)),
              child: Text(ref0.key, style: textTheme.labelMedium?.copyWith(color: t.navOnSelected)),
            ),
            if (isSajda) ...[
              const SizedBox(width: SirajSpace.s),
              Tooltip(message: l.sajda, child: Icon(Icons.south, size: 18, color: t.accent)),
            ],
            const Spacer(),
            IconButton(
              tooltip: l.playFromHere,
              onPressed: () => ref.read(quranAudioProvider.notifier).play(ref0.surah, fromAyah: ref0.ayah),
              icon: Icon(playing ? Icons.graphic_eq : Icons.play_arrow_rounded, color: playing ? t.primary : t.textSecondary),
            ),
            IconButton(
              tooltip: favorite ? l.removeFavorite : l.addFavorite,
              onPressed: () => ref.read(quranUserProvider.notifier).toggleFavorite(ref0),
              icon: Icon(favorite ? Icons.favorite : Icons.favorite_border, color: favorite ? t.accent : t.textSecondary),
            ),
            IconButton(
              tooltip: bookmarked ? l.removeBookmark : l.addBookmark,
              onPressed: () => ref.read(quranUserProvider.notifier).toggleBookmark(ref0),
              icon: Icon(bookmarked ? Icons.bookmark : Icons.bookmark_border, color: bookmarked ? t.accent : t.textSecondary),
            ),
            IconButton(
              tooltip: l.ayahTools,
              onPressed: () => showAyahTools(context, ref0),
              icon: Icon(
                ref.watch(ayahNotesProvider.select((n) => n.containsKey(ref0.key))) ? Icons.sticky_note_2 : Icons.more_horiz,
                color: t.textSecondary,
              ),
            ),
          ]),
          const SizedBox(height: SirajSpace.s),
          Text(
            arabic,
            textDirection: TextDirection.rtl,
            textAlign: TextAlign.right,
            style: quranTextStyle(t, fontSize),
          ),
          if (transliteration != null) ...[
            const SizedBox(height: SirajSpace.s),
            Text(transliteration!, style: textTheme.bodyMedium?.copyWith(color: t.primary, fontStyle: FontStyle.italic)),
          ],
          if (translation != null) ...[
            const SizedBox(height: SirajSpace.s),
            Text(translation!, style: textTheme.bodyLarge),
          ],
        ]),
      ),
    );
  }
}

class _ReaderSettingsSheet extends ConsumerWidget {
  const _ReaderSettingsSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final s = ref.watch(quranUserProvider);
    final ctl = ref.read(quranUserProvider.notifier);
    final sources = ref.watch(quranSourcesProvider).value;
    String translator(String lang) =>
        ((sources?['translations'] as Map?)?[lang] as Map?)?['translator'] as String? ?? '';
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(SirajSpace.page, 0, SirajSpace.page, SirajSpace.xl),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l.readerSettings, style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: SirajSpace.l),
          Text(l.arabicFontSize, style: Theme.of(context).textTheme.titleSmall),
          Slider(
            value: s.fontSize,
            min: QuranUserState.minFont,
            max: QuranUserState.maxFont,
            divisions: 12,
            label: s.fontSize.round().toString(),
            onChanged: ctl.setFontSize,
          ),
          // Font preview uses verse 1:1 from the verified asset (never typed-in text).
          if (ref.watch(quranArabicProvider).value case final ar?)
            Text(ar[0][0], textDirection: TextDirection.rtl, style: quranTextStyle(t, s.fontSize)),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.showTransliteration),
            value: s.showTransliteration,
            onChanged: ctl.setTransliteration,
          ),
          const SizedBox(height: SirajSpace.s),
          Text(l.recitation, style: Theme.of(context).textTheme.titleSmall),
          RadioGroup<String>(
            groupValue: s.reciter,
            onChanged: (v) => v == null ? null : ctl.setReciter(v),
            child: Column(children: [
              for (final r in reciters) RadioListTile(contentPadding: EdgeInsets.zero, value: r.id, title: Text(r.name)),
            ]),
          ),
          Text(l.playbackSpeed, style: Theme.of(context).textTheme.labelLarge),
          const SizedBox(height: SirajSpace.xs),
          SegmentedButton<double>(
            segments: [for (final v in const [0.75, 1.0, 1.25, 1.5]) ButtonSegment(value: v, label: Text('${v}x'))],
            selected: {s.speed},
            onSelectionChanged: (v) => ctl.setSpeed(v.first),
          ),
          const SizedBox(height: SirajSpace.s),
          Row(children: [
            Expanded(child: Text(l.repeatAyah, style: Theme.of(context).textTheme.labelLarge)),
            DropdownButton<int>(
              value: s.repeat,
              items: [for (var i = 1; i <= 5; i++) DropdownMenuItem(value: i, child: Text('${i}x'))],
              onChanged: (v) => v == null ? null : ctl.setRepeat(v),
            ),
          ]),
          Text(l.audioSourceNote, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: t.textSecondary)),
          const SizedBox(height: SirajSpace.m),
          Text(l.translation, style: Theme.of(context).textTheme.titleSmall),
          RadioGroup<String>(
            groupValue: s.translation,
            onChanged: (v) => v == null ? null : ctl.setTranslation(v),
            child: Column(children: [
              RadioListTile(contentPadding: EdgeInsets.zero, value: 'auto', title: Text(l.translationAuto)),
              RadioListTile(contentPadding: EdgeInsets.zero, value: 'none', title: Text(l.translationNone)),
              for (final lang in quranTranslationLanguages)
                RadioListTile(
                  contentPadding: EdgeInsets.zero,
                  value: lang,
                  title: Text(languageNativeNames[lang]!),
                  subtitle: Text(translator(lang)),
                ),
            ]),
          ),
        ]),
      ),
    );
  }
}

class _AudioBar extends ConsumerWidget {
  const _AudioBar({required this.state, required this.surahName});
  final QuranAudioState state;
  final String surahName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final user = ref.watch(quranUserProvider);
    final ctl = ref.read(quranAudioProvider.notifier);
    return SafeArea(
      child: Container(
        margin: const EdgeInsets.fromLTRB(SirajSpace.m, 0, SirajSpace.m, SirajSpace.s),
        padding: const EdgeInsets.symmetric(horizontal: SirajSpace.m, vertical: SirajSpace.xs),
        decoration: BoxDecoration(color: t.heroBackground, borderRadius: BorderRadius.circular(SirajRadius.l)),
        child: Row(children: [
          Icon(Icons.graphic_eq, color: t.heroForeground),
          const SizedBox(width: SirajSpace.s),
          Expanded(
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('$surahName ${state.surah}:${state.ayah}', style: Theme.of(context).textTheme.titleSmall?.copyWith(color: t.heroForeground)),
              Text(
                state.error != null ? l.audioError : '${reciterById(user.reciter).name} · ${user.speed}x${user.repeat > 1 ? ' · ${user.repeat}×' : ''}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(color: state.error != null ? t.danger : t.heroMuted),
              ),
            ]),
          ),
          if (state.loading) SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2, color: t.heroForeground)),
          IconButton(
            tooltip: state.playing ? l.pause : l.play,
            onPressed: ctl.toggle,
            icon: Icon(state.playing ? Icons.pause_rounded : Icons.play_arrow_rounded, color: t.heroForeground),
          ),
          IconButton(tooltip: l.stop, onPressed: ctl.stop, icon: Icon(Icons.stop_rounded, color: t.heroForeground)),
        ]),
      ),
    );
  }
}
