import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';
import '../study/study_widgets.dart';
import 'pro_screen.dart';

/// Gedächtnis-Palast: the user links sections of a surah to places or
/// pictures of their own (method of loci). All texts are the user's own and
/// stay on this device.
class PalaceStation {
  const PalaceStation(this.from, this.to, this.place);
  final int from, to;
  final String place;

  List<Object> toJson() => [from, to, place];
  static PalaceStation? fromJson(Object? j) =>
      j is List && j.length == 3 && j[0] is int && j[1] is int && j[2] is String && (j[2] as String).trim().isNotEmpty
          ? PalaceStation(j[0] as int, j[1] as int, (j[2] as String).trim())
          : null;
}

enum StationError { range, overlap, empty }

const maxPlaceLength = 160;

/// Why a new station can not be added to [existing] of a surah with
/// [ayahCount] ayahs, or null if it can.
StationError? validateStation(int ayahCount, List<PalaceStation> existing, int from, int to, String place) {
  if (place.trim().isEmpty) return StationError.empty;
  if (from < 1 || to < from || to > ayahCount) return StationError.range;
  if (existing.any((s) => from <= s.to && to >= s.from)) return StationError.overlap;
  return null;
}

class PalaceController extends Notifier<Map<int, List<PalaceStation>>> {
  @override
  Map<int, List<PalaceStation>> build() {
    final j = readJson(ref.watch(sharedPrefsProvider), PrefKeys.proPalace);
    final out = <int, List<PalaceStation>>{};
    for (final e in (j ?? const {}).entries) {
      final s = int.tryParse(e.key);
      if (s == null || s < 1 || s > 114 || e.value is! List) continue;
      final list = [for (final x in e.value as List) PalaceStation.fromJson(x)].whereType<PalaceStation>().toList()
        ..sort((a, b) => a.from.compareTo(b.from));
      if (list.isNotEmpty) out[s] = list;
    }
    return out;
  }

  Future<void> _save(Map<int, List<PalaceStation>> m) async {
    state = {for (final e in m.entries) if (e.value.isNotEmpty) e.key: [...e.value]..sort((a, b) => a.from.compareTo(b.from))};
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.proPalace, {
      for (final e in state.entries) '${e.key}': [for (final s in e.value) s.toJson()],
    });
  }

  Future<void> add(int surah, PalaceStation s) => _save({...state, surah: [...?state[surah], s]});

  Future<void> remove(int surah, PalaceStation s) =>
      _save({...state, surah: [for (final x in state[surah] ?? const <PalaceStation>[]) if (x.from != s.from) x]});
}

final palaceProvider = NotifierProvider<PalaceController, Map<int, List<PalaceStation>>>(PalaceController.new);

class MemoryPalaceScreen extends ConsumerStatefulWidget {
  const MemoryPalaceScreen({super.key});

  @override
  ConsumerState<MemoryPalaceScreen> createState() => _MemoryPalaceScreenState();
}

class _MemoryPalaceScreenState extends ConsumerState<MemoryPalaceScreen> {
  int _surah = 1;
  int? _walk;
  bool _revealed = false;

  Future<void> _addDialog(QuranMeta meta) async {
    final l = context.l10n;
    final from = TextEditingController(), to = TextEditingController(), place = TextEditingController();
    final count = meta.surah(_surah).ayahCount;
    StationError? err;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: Text(l.palaceAdd),
          content: SingleChildScrollView(
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Row(children: [
                Expanded(child: TextField(controller: from, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.palaceFrom))),
                const SizedBox(width: SirajSpace.s),
                Expanded(child: TextField(controller: to, keyboardType: TextInputType.number, decoration: InputDecoration(labelText: l.palaceTo))),
              ]),
              TextField(
                controller: place,
                maxLength: maxPlaceLength,
                decoration: InputDecoration(labelText: l.palacePlace, hintText: l.palacePlaceHint),
              ),
              if (err != null)
                Text(switch (err!) {
                  StationError.range => l.palaceErrRange(count),
                  StationError.overlap => l.palaceErrOverlap,
                  StationError.empty => l.palaceErrEmpty,
                }, style: TextStyle(color: Theme.of(ctx).colorScheme.error)),
            ]),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
            FilledButton(
              onPressed: () {
                final f = int.tryParse(from.text.trim()) ?? 0;
                final t = int.tryParse(to.text.trim()) ?? f;
                final e = validateStation(count, ref.read(palaceProvider)[_surah] ?? const [], f, t, place.text);
                if (e != null) {
                  setD(() => err = e);
                  return;
                }
                ref.read(palaceProvider.notifier).add(_surah, PalaceStation(f, t, place.text.trim()));
                Navigator.pop(ctx);
              },
              child: Text(l.save),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    final palace = ref.watch(palaceProvider);
    final body = <Widget>[];
    if (meta == null) {
      body.add(const LinearProgressIndicator());
    } else {
      final stations = palace[_surah] ?? const <PalaceStation>[];
      body.addAll([
        Text(l.palaceDesc, style: tt.bodyMedium),
        const SizedBox(height: SirajSpace.m),
        DropdownButtonFormField<int>(
          initialValue: _surah,
          isExpanded: true,
          decoration: InputDecoration(labelText: l.palaceSurah),
          items: [
            for (final s in meta.surahs)
              DropdownMenuItem(value: s.number, child: Text('${s.number}. ${s.transliteration}${palace.containsKey(s.number) ? ' ✓' : ''}')),
          ],
          onChanged: (v) => setState(() {
            _surah = v ?? 1;
            _walk = null;
          }),
        ),
        const SizedBox(height: SirajSpace.m),
      ]);
      if (_walk != null && _walk! < stations.length) {
        final s = stations[_walk!];
        body.addAll([
          SectionHeader(l.stepsDone(_walk! + 1, stations.length), icon: Icons.directions_walk),
          SirajCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(s.place, style: tt.headlineSmall),
              const SizedBox(height: SirajSpace.s),
              Text(l.palaceRecall, style: tt.bodyMedium),
              const SizedBox(height: SirajSpace.s),
              if (_revealed) ...[
                Text(l.palaceRange(_surah, s.from, s.to), style: tt.labelLarge),
                const SizedBox(height: SirajSpace.s),
                StudyVerseCard(ayah: AyahRef(_surah, s.from), showTranslation: false),
              ] else
                OutlinedButton(onPressed: () => setState(() => _revealed = true), child: Text(l.palaceReveal)),
            ]),
          ),
          const SizedBox(height: SirajSpace.s),
          Row(children: [
            Expanded(child: OutlinedButton(onPressed: () => setState(() => _walk = null), child: Text(l.palaceEndWalk))),
            const SizedBox(width: SirajSpace.s),
            Expanded(
              child: FilledButton(
              onPressed: () => setState(() {
                _walk = _walk! + 1 < stations.length ? _walk! + 1 : null;
                _revealed = false;
              }),
                child: Text(_walk! + 1 < stations.length ? l.next : l.palaceEndWalk),
              ),
            ),
          ]),
        ]);
      } else {
        body.addAll([
          if (stations.isEmpty)
            SirajCard(child: InfoState(icon: Icons.account_balance_outlined, title: l.palaceEmpty))
          else ...[
            FilledButton.icon(
              onPressed: () => setState(() {
                _walk = 0;
                _revealed = false;
              }),
              icon: const Icon(Icons.directions_walk),
              label: Text(l.palaceWalk),
            ),
            const SizedBox(height: SirajSpace.s),
            SirajCard(
              padding: EdgeInsets.zero,
              child: Column(children: [
                for (final s in stations)
                  ListTile(
                    title: Text(s.place),
                    subtitle: Text(l.palaceRange(_surah, s.from, s.to)),
                    trailing: IconButton(
                      tooltip: l.delete,
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => ref.read(palaceProvider.notifier).remove(_surah, s),
                    ),
                  ),
              ]),
            ),
          ],
          const SizedBox(height: SirajSpace.s),
          OutlinedButton.icon(onPressed: () => _addDialog(meta), icon: const Icon(Icons.add), label: Text(l.palaceAdd)),
        ]);
      }
      body.addAll([const SizedBox(height: SirajSpace.l), SourceNote(l.notePrivateHint, icon: Icons.lock_outline)]);
    }
    return SirajPage(title: l.palaceTitle, showBack: true, children: [
      ProGate(body: l.palaceDesc, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
    ]);
  }
}
