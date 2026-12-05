import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

import '../data/quran_repository.dart';
import '../data/quran_user_state.dart';
import 'reciters.dart';

class QuranAudioState {
  const QuranAudioState({this.surah, this.ayah, this.playing = false, this.loading = false, this.error, this.index = 0, this.length = 0, this.stepwise = false});
  final int? surah;
  final int? ayah;
  final bool playing;
  final bool loading;
  final String? error;

  /// Position in the current playlist and its length.
  final int index;
  final int length;

  /// Stepwise mode (headset hifz): playback pauses at the start of every
  /// ayah so the user can recite it first; play (or the headset button)
  /// then plays it for checking.
  final bool stepwise;

  bool get active => surah != null;

  QuranAudioState copyWith({int? surah, int? ayah, bool? playing, bool? loading, String? error, int? index}) => QuranAudioState(
        surah: surah ?? this.surah,
        ayah: ayah ?? this.ayah,
        playing: playing ?? this.playing,
        loading: loading ?? this.loading,
        error: error,
        index: index ?? this.index,
        length: length,
        stepwise: stepwise,
      );
}

/// Ayah-by-ayah Quran playback with repeat and speed; continues in the
/// background via just_audio_background. The player is created lazily so
/// nothing touches platform channels until the user presses play.
class QuranAudioController extends Notifier<QuranAudioState> {
  AudioPlayer? _player;
  List<(int, int)> _playlist = const [];
  final _subs = <StreamSubscription<dynamic>>[];

  @override
  QuranAudioState build() {
    ref.onDispose(() {
      for (final s in _subs) {
        s.cancel();
      }
      _player?.dispose();
    });
    // Apply speed changes live.
    ref.listen(quranUserProvider.select((s) => s.speed), (_, v) => _player?.setSpeed(v));
    return const QuranAudioState();
  }

  AudioPlayer _ensurePlayer() {
    final p = _player ??= AudioPlayer();
    if (_subs.isEmpty) {
      _subs.add(p.currentIndexStream.listen((i) {
        if (i == null || i >= _playlist.length) return;
        final (s, a) = _playlist[i];
        if (pauseOnIndexChange(stepwise: state.stepwise, previous: state.index, next: i)) p.pause();
        state = state.copyWith(surah: s, ayah: a, playing: p.playing, index: i);
      }));
      _subs.add(p.playerStateStream.listen((ps) {
        final loading = ps.processingState == ProcessingState.loading || ps.processingState == ProcessingState.buffering;
        if (ps.processingState == ProcessingState.completed) {
          state = const QuranAudioState();
          return;
        }
        state = state.copyWith(playing: ps.playing, loading: loading);
      }, onError: (Object e) => state = state.copyWith(playing: false, loading: false, error: '$e')));
    }
    return p;
  }

  /// Starts playing [surah] from [fromAyah] (optionally only up to [toAyah],
  /// with [repeat] overriding the user's per-ayah repetitions – used by Hifz;
  /// [cycles] plays the whole range several times – used by the audio studio).
  Future<void> play(int surah, {int fromAyah = 1, int? toAyah, int? repeat, int cycles = 1}) async {
    final user = ref.read(quranUserProvider);
    final meta = await ref.read(quranMetaProvider.future);
    final info = meta.surah(surah);
    final once = buildPlaylist(surah, fromAyah, (toAyah ?? info.ayahCount).clamp(fromAyah, info.ayahCount), repeat ?? user.repeat);
    await _start([for (var c = 0; c < cycles.clamp(1, 20); c++) ...once]);
  }

  /// Plays the given ayahs once each, in this order (they may come from
  /// several surahs). With [stepwise] nothing plays until the user presses
  /// play, and playback pauses again before every following ayah.
  Future<void> playRefs(List<(int, int)> ayahs, {bool stepwise = false}) => _start(ayahs, stepwise: stepwise);

  Future<void> _start(List<(int, int)> list, {bool stepwise = false}) async {
    if (list.isEmpty) return;
    final user = ref.read(quranUserProvider);
    final meta = await ref.read(quranMetaProvider.future);
    final reciter = reciterById(user.reciter);
    _playlist = list;
    final (s0, a0) = list.first;
    state = QuranAudioState(surah: s0, ayah: a0, loading: true, length: list.length, stepwise: stepwise);
    try {
      final p = _ensurePlayer();
      await p.setAudioSources([
        for (final (s, a) in _playlist)
          AudioSource.uri(
            ayahAudioUrl(reciter, s, a),
            tag: MediaItem(id: '$s:$a', title: '${meta.surah(s).transliteration} $s:$a', album: 'Quran', artist: reciter.name),
          ),
      ]);
      await p.setSpeed(user.speed);
      // Stepwise: wait for the user (screen or headset button) to start.
      if (stepwise) {
        state = state.copyWith(loading: false);
      } else {
        unawaited(p.play());
      }
    } catch (e) {
      debugPrint('quran audio: $e');
      state = QuranAudioState(surah: s0, ayah: a0, error: '$e', length: list.length, stepwise: stepwise);
    }
  }

  /// Jumps to playlist position [i] (paused in stepwise mode).
  Future<void> seekToIndex(int i) async {
    final p = _player;
    if (p == null || i < 0 || i >= _playlist.length) return;
    await p.seek(Duration.zero, index: i);
  }

  Future<void> toggle() async {
    final p = _player;
    if (p == null) return;
    p.playing ? await p.pause() : await p.play();
  }

  Future<void> stop() async {
    await _player?.stop();
    state = const QuranAudioState();
  }
}

/// Stepwise mode pauses whenever playback moves on to a new ayah, so the
/// user recites it before hearing it.
bool pauseOnIndexChange({required bool stepwise, required int previous, required int next}) => stepwise && next != previous;

final quranAudioProvider = NotifierProvider<QuranAudioController, QuranAudioState>(QuranAudioController.new);

/// Initialises background audio (Android/iOS only).
Future<void> initBackgroundAudio() async {
  if (kIsWeb || !(defaultTargetPlatform == TargetPlatform.android || defaultTargetPlatform == TargetPlatform.iOS)) return;
  try {
    await JustAudioBackground.init(
      androidNotificationChannelId: 'app.siraj.quran_audio',
      androidNotificationChannelName: 'Quran',
      androidNotificationOngoing: true,
    );
  } catch (e) {
    debugPrint('background audio init failed: $e');
  }
}
