import 'dart:async';
import 'dart:io' show Directory, File;

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:material_ui/material_ui.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../quran/audio/quran_audio.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';
import 'study_widgets.dart';

/// A saved practice segment.
class AudioMark {
  const AudioMark(this.surah, this.from, this.to, {this.repeat = 3, this.cycles = 1});
  final int surah;
  final int from;
  final int to;
  final int repeat;
  final int cycles;

  String get key => '$surah:$from-$to';

  Map<String, dynamic> toJson() => {'s': surah, 'f': from, 't': to, 'r': repeat, 'c': cycles};
  static AudioMark? fromJson(Object? j) {
    if (j is! Map || j['s'] is! int || j['f'] is! int || j['t'] is! int) return null;
    final s = j['s'] as int, f = j['f'] as int, t = j['t'] as int;
    if (s < 1 || s > 114 || f < 1 || t < f) return null;
    return AudioMark(s, f, t, repeat: ((j['r'] as int?) ?? 3).clamp(1, 10), cycles: ((j['c'] as int?) ?? 1).clamp(1, 20));
  }
}

/// A recording of the user's own recitation (stored only on this device).
class Recording {
  const Recording(this.path, this.surah, this.from, this.to, this.at);
  final String path;
  final int surah;
  final int from;
  final int to;
  final DateTime at;

  Map<String, dynamic> toJson() => {'p': path, 's': surah, 'f': from, 't': to, 'at': at.toIso8601String()};
  static Recording? fromJson(Object? j) {
    if (j is! Map || j['p'] is! String || j['s'] is! int || j['f'] is! int || j['t'] is! int) return null;
    final at = DateTime.tryParse('${j['at']}');
    return at == null ? null : Recording(j['p'] as String, j['s'] as int, j['f'] as int, j['t'] as int, at);
  }
}

class StudioState {
  const StudioState({this.marks = const [], this.recordings = const []});
  final List<AudioMark> marks;
  final List<Recording> recordings;
}

/// Marks and the list of recordings. On the web recordings live only for the
/// session (browser blob URLs) and are not stored.
class StudioController extends Notifier<StudioState> {
  @override
  StudioState build() {
    final j = readJson(ref.watch(sharedPrefsProvider), PrefKeys.audioMarks);
    return StudioState(
      marks: [for (final m in (j?['marks'] as List? ?? const [])) ?AudioMark.fromJson(m)],
      recordings: kIsWeb ? const [] : [for (final r in (j?['rec'] as List? ?? const [])) ?Recording.fromJson(r)],
    );
  }

  Future<void> _save(StudioState s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.audioMarks, {
      'marks': [for (final m in s.marks) m.toJson()],
      if (!kIsWeb) 'rec': [for (final r in s.recordings) r.toJson()],
    });
  }

  Future<void> addMark(AudioMark m) =>
      _save(StudioState(marks: [...state.marks.where((x) => x.key != m.key), m], recordings: state.recordings));

  Future<void> removeMark(AudioMark m) => _save(StudioState(marks: [...state.marks.where((x) => x.key != m.key)], recordings: state.recordings));

  Future<void> addRecording(Recording r) => _save(StudioState(marks: state.marks, recordings: [r, ...state.recordings]));

  Future<void> removeRecording(Recording r) async {
    await _save(StudioState(marks: state.marks, recordings: [...state.recordings.where((x) => x.path != r.path)]));
    if (!kIsWeb) {
      try {
        final f = File(r.path);
        if (f.existsSync()) await f.delete();
      } catch (e) {
        debugPrint('delete recording: $e');
      }
    }
  }
}

final studioProvider = NotifierProvider<StudioController, StudioState>(StudioController.new);

/// Thin wrapper so tests can replace the microphone.
abstract class StudioRecorder {
  Future<bool> hasPermission();
  Future<void> start(String path);
  Future<String?> stop();
  Future<void> dispose();
}

class _RealRecorder implements StudioRecorder {
  final _r = AudioRecorder();
  @override
  Future<bool> hasPermission() => _r.hasPermission();
  @override
  Future<void> start(String path) => _r.start(const RecordConfig(encoder: AudioEncoder.aacLc), path: path);
  @override
  Future<String?> stop() => _r.stop();
  @override
  Future<void> dispose() => _r.dispose();
}

final studioRecorderProvider = Provider<StudioRecorder Function()>((ref) => _RealRecorder.new);

/// Base folder for recordings (app documents); replaceable in tests.
final recordingBaseDirProvider = Provider<Future<String> Function()>((ref) => () async => (await getApplicationDocumentsDirectory()).path);

/// Where a new recording is stored (sub-folder "recitations").
Future<String> recordingPath(String base, int surah, int from, int to, DateTime now) async {
  if (kIsWeb) return 'siraj_${surah}_$from-$to.m4a';
  final dir = Directory('$base/recitations');
  if (!dir.existsSync()) await dir.create(recursive: true);
  return '${dir.path}/${surah}_$from-${to}_${now.millisecondsSinceEpoch}.m4a';
}

/// GDPR: removes all recordings from the device.
Future<void> deleteAllRecordings() async {
  if (kIsWeb) return;
  try {
    final dir = Directory('${(await getApplicationDocumentsDirectory()).path}/recitations');
    if (dir.existsSync()) await dir.delete(recursive: true);
  } catch (e) {
    debugPrint('delete recordings: $e');
  }
}

class AudioStudioScreen extends ConsumerStatefulWidget {
  const AudioStudioScreen({super.key, required this.surah, this.ayah = 1});
  final int surah;
  final int ayah;
  @override
  ConsumerState<AudioStudioScreen> createState() => _AudioStudioScreenState();
}

class _AudioStudioScreenState extends ConsumerState<AudioStudioScreen> {
  late int _surah = widget.surah.clamp(1, 114);
  late int _from = widget.ayah;
  late int _to = widget.ayah;
  int _repeat = 3;
  int _cycles = 1;
  StudioRecorder? _recorder;
  bool _recording = false;
  String? _error;
  AudioPlayer? _own;
  String? _playingOwn;
  Recording? _compareAfter;

  @override
  void dispose() {
    _recorder?.dispose();
    _own?.dispose();
    super.dispose();
  }

  Future<void> _play() => ref.read(quranAudioProvider.notifier).play(_surah, fromAyah: _from, toAyah: _to, repeat: _repeat, cycles: _cycles);

  Future<void> _toggleRecording() async {
    final l = context.l10n;
    setState(() => _error = null);
    try {
      if (_recording) {
        final path = await _recorder!.stop();
        setState(() => _recording = false);
        if (path != null) {
          await ref.read(studioProvider.notifier).addRecording(Recording(path, _surah, _from, _to, ref.read(clockProvider)()));
        }
        return;
      }
      await ref.read(quranAudioProvider.notifier).stop();
      final r = _recorder ??= ref.read(studioRecorderProvider)();
      if (!await r.hasPermission()) {
        setState(() => _error = l.studioNoPermission);
        return;
      }
      final base = kIsWeb ? '' : await ref.read(recordingBaseDirProvider)();
      await r.start(await recordingPath(base, _surah, _from, _to, ref.read(clockProvider)()));
      setState(() => _recording = true);
    } catch (e) {
      setState(() {
        _recording = false;
        _error = l.actionFailed('$e');
      });
    }
  }

  Future<void> _playOwn(Recording r) async {
    try {
      await ref.read(quranAudioProvider.notifier).stop();
      final p = _own ??= AudioPlayer();
      if (_playingOwn == r.path && p.playing) {
        await p.stop();
        setState(() => _playingOwn = null);
        return;
      }
      if (kIsWeb) {
        await p.setUrl(r.path);
      } else {
        await p.setFilePath(r.path);
      }
      setState(() => _playingOwn = r.path);
      await p.play();
      if (mounted) setState(() => _playingOwn = null);
    } catch (e) {
      if (mounted) setState(() => _error = context.l10n.actionFailed('$e'));
    }
  }

  /// Reciter first, then the own recording.
  Future<void> _compare(Recording r) async {
    setState(() {
      _surah = r.surah;
      _from = r.from;
      _to = r.to;
      _compareAfter = r;
    });
    await ref.read(quranAudioProvider.notifier).play(r.surah, fromAyah: r.from, toAyah: r.to, repeat: 1);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    final audio = ref.watch(quranAudioProvider);
    final speed = ref.watch(quranUserProvider.select((s) => s.speed));
    final studio = ref.watch(studioProvider);
    ref.listen(quranAudioProvider, (prev, next) {
      final r = _compareAfter;
      if (r != null && (prev?.active ?? false) && !next.active) {
        _compareAfter = null;
        _playOwn(r);
      }
    });
    if (meta == null) return SirajPage(title: l.studioTitle, showBack: true, children: const [Center(child: CircularProgressIndicator())]);
    final n = meta.surah(_surah).ayahCount;
    _from = _from.clamp(1, n);
    _to = _to.clamp(_from, n);
    final playingHere = audio.active && audio.surah == _surah;
    final recs = [for (final r in studio.recordings) if (r.surah == _surah) r];

    return SirajPage(title: l.studioTitle, showBack: true, children: [
      Text(l.studioDesc, style: tt.bodyMedium),
      const SizedBox(height: SirajSpace.m),
      SirajCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          DropdownButtonFormField<int>(
            initialValue: _surah,
            isExpanded: true,
            decoration: InputDecoration(labelText: l.examSurah),
            items: [for (final s in meta.surahs) DropdownMenuItem(value: s.number, child: Text('${s.number}. ${s.transliteration}'))],
            onChanged: (v) => setState(() {
              _surah = v ?? 1;
              _from = 1;
              _to = 1;
            }),
          ),
          const SizedBox(height: SirajSpace.s),
          Text(l.examRange(_from, _to), style: tt.labelLarge),
          if (n > 1)
            RangeSlider(
              values: RangeValues(_from.toDouble(), _to.toDouble()),
              min: 1,
              max: n.toDouble(),
              divisions: n - 1,
              labels: RangeLabels('$_from', '$_to'),
              onChanged: (v) => setState(() {
                _from = v.start.round();
                _to = v.end.round();
              }),
            ),
          Text(l.studioRepeat, style: tt.labelLarge),
          Wrap(spacing: 6, children: [
            for (final r in [1, 3, 5, 10]) ChoiceChip(label: Text('$r×'), selected: _repeat == r, onSelected: (_) => setState(() => _repeat = r)),
          ]),
          const SizedBox(height: SirajSpace.s),
          Text(l.studioCycles, style: tt.labelLarge),
          Wrap(spacing: 6, children: [
            for (final c in [1, 2, 3, 5]) ChoiceChip(label: Text('$c×'), selected: _cycles == c, onSelected: (_) => setState(() => _cycles = c)),
          ]),
          const SizedBox(height: SirajSpace.s),
          Text('${l.studioSpeed}: ${speed.toStringAsFixed(2)}×', style: tt.labelLarge),
          Slider(
            value: speed.clamp(0.5, 1.5),
            min: 0.5,
            max: 1.5,
            divisions: 8,
            label: '${speed.toStringAsFixed(2)}×',
            onChanged: (v) => ref.read(quranUserProvider.notifier).setSpeed(v),
          ),
          Row(children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => playingHere ? ref.read(quranAudioProvider.notifier).stop() : _play(),
                icon: Icon(playingHere ? Icons.stop : Icons.play_arrow),
                label: Text(playingHere ? l.studioStop : l.studioPlay, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
            ),
            const SizedBox(width: SirajSpace.s),
            Expanded(
              child: OutlinedButton.icon(
                onPressed: () => ref.read(studioProvider.notifier).addMark(AudioMark(_surah, _from, _to, repeat: _repeat, cycles: _cycles)),
                icon: const Icon(Icons.bookmark_add_outlined),
                label: Text(l.studioMark, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
            ),
          ]),
          if (playingHere && audio.ayah != null) ...[
            const SizedBox(height: SirajSpace.s),
            Text(l.studioNow('$_surah:${audio.ayah}'), style: tt.bodySmall),
          ],
          if (audio.error != null) Text(l.studioAudioError, style: tt.bodySmall?.copyWith(color: t.danger)),
        ]),
      ),
      const SizedBox(height: SirajSpace.m),
      for (var a = _from; a <= _to && a < _from + 5; a++) ...[
        StudyVerseCard(ayah: AyahRef(_surah, a)),
        const SizedBox(height: SirajSpace.s),
      ],
      if (_to - _from >= 5) Text(l.studioMoreVerses(_to - _from - 4), style: tt.bodySmall),
      const SizedBox(height: SirajSpace.m),
      SectionHeader(l.studioMarks, icon: Icons.bookmarks_outlined),
      const SizedBox(height: SirajSpace.s),
      if (studio.marks.isEmpty)
        Text(l.studioMarksEmpty, style: tt.bodySmall)
      else
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (final m in studio.marks)
              ListTile(
                title: Text('${meta.surah(m.surah).transliteration} ${m.surah}:${m.from}–${m.to}'),
                subtitle: Text('${l.studioRepeat} ${m.repeat}× · ${l.studioCycles} ${m.cycles}×'),
                onTap: () => setState(() {
                  _surah = m.surah;
                  _from = m.from;
                  _to = m.to;
                  _repeat = m.repeat;
                  _cycles = m.cycles;
                }),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  IconButton(
                    tooltip: l.studioPlay,
                    icon: const Icon(Icons.play_arrow),
                    onPressed: () => ref.read(quranAudioProvider.notifier).play(m.surah, fromAyah: m.from, toAyah: m.to, repeat: m.repeat, cycles: m.cycles),
                  ),
                  IconButton(tooltip: l.delete, icon: const Icon(Icons.delete_outline), onPressed: () => ref.read(studioProvider.notifier).removeMark(m)),
                ]),
              ),
          ]),
        ),
      const SizedBox(height: SirajSpace.l),
      SectionHeader(l.studioRecordTitle, icon: Icons.mic_none),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(l.studioRecordDesc, style: tt.bodySmall),
          const SizedBox(height: SirajSpace.s),
          FilledButton.icon(
            style: _recording ? FilledButton.styleFrom(backgroundColor: t.danger) : null,
            onPressed: _toggleRecording,
            icon: Icon(_recording ? Icons.stop : Icons.mic),
            label: Text(_recording ? l.studioRecordStop : l.studioRecordStart(_surah, _from, _to)),
          ),
          if (_error != null) ...[
            const SizedBox(height: 4),
            Text(_error!, style: tt.bodySmall?.copyWith(color: t.danger)),
          ],
          for (final r in recs)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.record_voice_over_outlined),
              title: Text('${r.surah}:${r.from}–${r.to}'),
              subtitle: Text(MaterialLocalizations.of(context).formatShortDate(r.at)),
              trailing: Wrap(children: [
                IconButton(
                  tooltip: l.studioPlayOwn,
                  icon: Icon(_playingOwn == r.path ? Icons.stop : Icons.play_arrow),
                  onPressed: () => _playOwn(r),
                ),
                IconButton(tooltip: l.studioCompare, icon: const Icon(Icons.compare_arrows), onPressed: () => _compare(r)),
                IconButton(tooltip: l.delete, icon: const Icon(Icons.delete_outline), onPressed: () => ref.read(studioProvider.notifier).removeRecording(r)),
              ]),
            ),
        ]),
      ),
      const SizedBox(height: SirajSpace.s),
      SourceNote(l.studioNoVerdict, icon: Icons.school_outlined),
      const SizedBox(height: SirajSpace.xs),
      SourceNote(l.studioPrivacy, icon: Icons.lock_outline),
    ]);
  }
}
