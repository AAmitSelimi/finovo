import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

import '../data/quran_repository.dart';
import '../data/quran_user_state.dart';
import 'reciters.dart';

class QuranAudioState {
  const QuranAudioState({this.surah, this.ayah, this.playing = false, this.loading = false, this.error});
  final int? surah;
  final int? ayah;
  final bool playing;
  final bool loading;
  final String? error;

  bool get active => surah != null;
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
        state = QuranAudioState(surah: s, ayah: a, playing: p.playing, loading: state.loading);
      }));
      _subs.add(p.playerStateStream.listen((ps) {
        final loading = ps.processingState == ProcessingState.loading || ps.processingState == ProcessingState.buffering;
        if (ps.processingState == ProcessingState.completed) {
          state = const QuranAudioState();
          return;
        }
        state = QuranAudioState(surah: state.surah, ayah: state.ayah, playing: ps.playing, loading: loading);
      }, onError: (Object e) => state = QuranAudioState(surah: state.surah, ayah: state.ayah, error: '$e')));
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
    final reciter = reciterById(user.reciter);
    final once = buildPlaylist(surah, fromAyah, (toAyah ?? info.ayahCount).clamp(fromAyah, info.ayahCount), repeat ?? user.repeat);
    _playlist = [for (var c = 0; c < cycles.clamp(1, 20); c++) ...once];
    state = QuranAudioState(surah: surah, ayah: fromAyah, loading: true);
    try {
      final p = _ensurePlayer();
      await p.setAudioSources([
        for (final (s, a) in _playlist)
          AudioSource.uri(
            ayahAudioUrl(reciter, s, a),
            tag: MediaItem(id: '$s:$a', title: '${info.transliteration} $s:$a', album: 'Quran', artist: reciter.name),
          ),
      ]);
      await p.setSpeed(user.speed);
      unawaited(p.play());
    } catch (e) {
      debugPrint('quran audio: $e');
      state = QuranAudioState(surah: surah, ayah: fromAyah, error: '$e');
    }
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
