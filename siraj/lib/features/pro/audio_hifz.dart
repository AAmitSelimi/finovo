import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../hifz/hifz_state.dart';
import '../quran/audio/quran_audio.dart';
import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';
import '../study/study_widgets.dart';
import 'pro_screen.dart';

/// Headset hifz: the verse before the range is played as a cue (if there is
/// one), then every ayah of the range – the player pauses before each one.
List<(int, int)> headsetPlaylist(HifzRange r) => [
      if (r.from > 1) (r.surah, r.from - 1),
      for (final a in r.ayahs) (a.surah, a.ayah),
    ];

/// Today's due hifz ayahs as a playlist, in mushaf order.
List<(int, int)> revisionPlaylist(HifzState h, DateTime today) => [for (final a in h.due(today)) (a.surah, a.ayah)];

/// Kopfhörer-Hifz ([daily] = false) and Tages-Revision als Audio
/// ([daily] = true). Both use the normal Quran player, so the headset or
/// lock-screen play button continues to the next ayah.
class AudioHifzScreen extends ConsumerStatefulWidget {
  const AudioHifzScreen({super.key, required this.daily});
  final bool daily;

  @override
  ConsumerState<AudioHifzScreen> createState() => _AudioHifzScreenState();
}

class _AudioHifzScreenState extends ConsumerState<AudioHifzScreen> {
  HifzRange? _range;
  bool _stepwise = false;
  bool _showText = false;
  List<(int, int)> _list = const [];

  /// Playlist positions already rated in this session.
  final _rated = <int>{};

  /// The first playlist entry is only a cue (verse before the range).
  bool _cue = false;

  Future<void> _start(List<(int, int)> list, {required bool stepwise, bool cue = false}) async {
    _cue = cue;
    setState(() {
      _list = list;
      _rated.clear();
    });
    await ref.read(quranAudioProvider.notifier).playRefs(list, stepwise: stepwise);
  }

  Future<void> _rate(AyahRef a, Recall r, int index) async {
    setState(() => _rated.add(index));
    final h = ref.read(hifzProvider);
    if (h.cards.containsKey(a.key)) await ref.read(hifzProvider.notifier).review(a, r, ref.read(todayProvider));
    if (r == Recall.again) await ref.read(quranAudioProvider.notifier).seekToIndex(index);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final hifz = ref.watch(hifzProvider);
    final audio = ref.watch(quranAudioProvider);
    final meta = ref.watch(quranMetaProvider).value;
    final today = ref.watch(todayProvider);
    final mine = _list.isNotEmpty && audio.active && audio.length == _list.length;
    final body = <Widget>[
      Text(widget.daily ? l.revAudioDesc : l.headsetDesc, style: tt.bodyMedium),
      const SizedBox(height: SirajSpace.m),
    ];

    if (hifz.ranges.isEmpty) {
      body.add(SirajCard(
        child: InfoState(
          icon: Icons.headphones_outlined,
          title: l.audioHifzNoRanges,
          action: FilledButton(onPressed: () => context.push(Routes.hifz), child: Text(l.audioHifzOpenHifz)),
        ),
      ));
    } else if (widget.daily) {
      final list = revisionPlaylist(hifz, today);
      body.addAll([
        SirajCard(child: Text(l.revAudioCount(list.length), style: tt.titleMedium)),
        const SizedBox(height: SirajSpace.s),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l.revAudioStepwise),
          subtitle: Text(l.revAudioStepwiseHint),
          value: _stepwise,
          onChanged: (v) => setState(() => _stepwise = v),
        ),
        if (list.isNotEmpty)
          FilledButton.icon(
            onPressed: () => _start(list, stepwise: _stepwise),
            icon: const Icon(Icons.playlist_play),
            label: Text(l.revAudioStart),
          ),
      ]);
    } else {
      final range = _range != null && hifz.ranges.contains(_range) ? _range! : hifz.ranges.first;
      body.addAll([
        DropdownButtonFormField<HifzRange>(
          initialValue: range,
          decoration: InputDecoration(labelText: l.headsetRange),
          items: [
            for (final r in hifz.ranges)
              DropdownMenuItem(
                value: r,
                child: Text(meta == null ? r.key : '${meta.surah(r.surah).transliteration} ${r.surah}:${r.from}–${r.to}'),
              ),
          ],
          onChanged: (v) => setState(() => _range = v),
        ),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.headsetHowTitle, style: tt.titleSmall),
            const SizedBox(height: 4),
            Text(l.headsetHow, style: tt.bodyMedium),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        FilledButton.icon(
          onPressed: () => _start(headsetPlaylist(range), stepwise: true, cue: range.from > 1),
          icon: const Icon(Icons.headphones),
          label: Text(l.headsetStart),
        ),
      ]);
    }

    if (mine && meta != null) {
      final cur = AyahRef(audio.surah!, audio.ayah!);
      final prevIndex = audio.index - 1;
      final prev = prevIndex >= 0 ? AyahRef(_list[prevIndex].$1, _list[prevIndex].$2) : null;
      final waiting = audio.stepwise && !audio.playing && !audio.loading;
      body.addAll([
        const SizedBox(height: SirajSpace.l),
        SectionHeader(l.stepsDone(audio.index + 1, audio.length), icon: Icons.graphic_eq),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(l.surahRef(meta.surah(cur.surah).transliteration, cur.surah, cur.ayah), style: tt.titleMedium),
            const SizedBox(height: 4),
            Text(
              waiting ? l.headsetYourTurn : (audio.playing ? l.headsetListening : l.headsetPaused),
              style: tt.bodyMedium?.copyWith(color: waiting ? t.primary : t.textSecondary),
            ),
            if (audio.error != null) Text(l.audioError, style: tt.bodySmall?.copyWith(color: t.danger)),
            const SizedBox(height: SirajSpace.s),
            Row(children: [
              FilledButton.icon(
                onPressed: () => ref.read(quranAudioProvider.notifier).toggle(),
                icon: Icon(audio.playing ? Icons.pause : Icons.play_arrow),
                label: Text(audio.playing ? l.pause : (waiting ? l.headsetCheck : l.play)),
              ),
              const SizedBox(width: SirajSpace.s),
              OutlinedButton(onPressed: () => ref.read(quranAudioProvider.notifier).stop(), child: Text(l.stop)),
            ]),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l.headsetShowText),
              value: _showText,
              onChanged: (v) => setState(() => _showText = v),
            ),
            if (_showText) StudyVerseCard(ayah: cur, showTranslation: false),
          ]),
        ),
        if (audio.stepwise && waiting && prev != null && !_rated.contains(prevIndex) && !(prevIndex == 0 && _list.length > 1 && _cue)) ...[
          const SizedBox(height: SirajSpace.s),
          Text(l.headsetRatePrev(l.surahRef(meta.surah(prev.surah).transliteration, prev.surah, prev.ayah)), style: tt.bodyMedium),
          const SizedBox(height: 4),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: () => _rate(prev, Recall.again, prevIndex), child: Text(l.headsetAgain))),
            const SizedBox(width: SirajSpace.s),
            Expanded(child: FilledButton.tonal(onPressed: () => _rate(prev, Recall.good, prevIndex), child: Text(l.headsetKnew))),
          ]),
        ],
      ]);
    }
    body.addAll([const SizedBox(height: SirajSpace.l), SourceNote(l.audioHifzPrivacy)]);
    return SirajPage(title: widget.daily ? l.revAudioTitle : l.headsetTitle, showBack: true, children: [
      ProGate(body: widget.daily ? l.revAudioDesc : l.headsetDesc, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
    ]);
  }
}
