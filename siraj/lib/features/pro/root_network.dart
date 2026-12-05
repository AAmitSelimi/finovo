import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../quran/tools/similar_ayahs.dart';
import '../study/morphology.dart';
import '../study/study_widgets.dart';
import 'pro_screen.dart';

/// Wurzel-Netz: which roots share verses with a root, computed only from the
/// word annotation of the Quranic Arabic Corpus. No meanings are added.

class RootLink {
  const RootLink(this.root, this.shared, this.score);
  final int root;

  /// Verses containing both roots.
  final int shared;

  /// shared / verses containing either root (Jaccard), used for ranking so
  /// that very frequent roots do not dominate every network.
  final double score;
}

class RootNetwork {
  const RootNetwork({required this.root, required this.verses, required this.lemmas, required this.links});
  final int root;
  final int verses;

  /// Lemmas of the root with their number of occurrences, most frequent first.
  final List<(Lemma, int)> lemmas;
  final List<RootLink> links;
}

final _verseCount = Expando<Map<int, int>>();

int _versesOfRoot(QuranMorphology m, int r) => (_verseCount[m] ??= {})[r] ??= m.ayahsOfRoot(r).length;

/// Network of [root]: links to the [max] roots most strongly sharing verses
/// with it (at least [minShared] common verses).
RootNetwork buildRootNetwork(QuranMorphology m, int root, {int max = 8, int minShared = 2}) {
  final ayahs = m.ayahsOfRoot(root);
  final shared = <int, int>{};
  for (final a in ayahs) {
    final seen = <int>{};
    for (final w in m.ayahWords(a)) {
      final r = m.lemmas[w.lemma].root;
      if (r >= 0 && r != root && seen.add(r)) shared[r] = (shared[r] ?? 0) + 1;
    }
  }
  final links = [
    for (final e in shared.entries)
      if (e.value >= minShared) RootLink(e.key, e.value, e.value / (ayahs.length + _versesOfRoot(m, e.key) - e.value)),
  ]..sort((a, b) => b.score != a.score ? b.score.compareTo(a.score) : b.shared.compareTo(a.shared));
  return RootNetwork(
    root: root,
    verses: ayahs.length,
    lemmas: [for (final l in m.lemmasOfRoot(root)) (m.lemmas[l], m.lemmaCount[l])]..sort((a, b) => b.$2.compareTo(a.$2)),
    links: links.take(max).toList(),
  );
}

/// Root index for typed letters ("ص ب ر", "صبر"); -1 if unknown.
int findRoot(QuranMorphology m, String input) {
  final q = normalizeArabicWord(input.replaceAll(RegExp(r'\s'), ''));
  if (q.isEmpty) return -1;
  for (final (i, r) in m.roots.indexed) {
    if (normalizeArabicWord(r) == q) return i;
  }
  return -1;
}

class RootNetworkScreen extends ConsumerStatefulWidget {
  const RootNetworkScreen({super.key, this.initialRoot});
  final int? initialRoot;

  @override
  ConsumerState<RootNetworkScreen> createState() => _RootNetworkScreenState();
}

class _RootNetworkScreenState extends ConsumerState<RootNetworkScreen> {
  final _history = <int>[];
  final _search = TextEditingController();
  bool _notFound = false;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _open(int r) => setState(() {
        _history.add(r);
        _notFound = false;
      });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final morph = ref.watch(quranMorphologyProvider).value;
    final body = <Widget>[];
    if (morph == null) {
      body.add(const LinearProgressIndicator());
    } else {
      if (_history.isEmpty && widget.initialRoot != null && widget.initialRoot! >= 0 && widget.initialRoot! < morph.roots.length) {
        _history.add(widget.initialRoot!);
      }
      body.addAll([
        Text(l.rootNetDesc, style: tt.bodyMedium),
        const SizedBox(height: SirajSpace.m),
        TextField(
          controller: _search,
          textDirection: TextDirection.rtl,
          decoration: InputDecoration(
            labelText: l.rootNetSearch,
            hintText: 'ص ب ر',
            errorText: _notFound ? l.rootNetNotFound : null,
            suffixIcon: const Icon(Icons.search),
          ),
          onSubmitted: (v) {
            final r = findRoot(morph, v);
            r < 0 ? setState(() => _notFound = true) : _open(r);
          },
        ),
        const SizedBox(height: SirajSpace.m),
      ]);
      if (_history.isEmpty) {
        final top = [for (var i = 0; i < morph.roots.length; i++) i]..sort((a, b) => _versesOfRoot(morph, b).compareTo(_versesOfRoot(morph, a)));
        body.addAll([
          SectionHeader(l.rootNetFrequent, icon: Icons.hub_outlined),
          const SizedBox(height: SirajSpace.s),
          Wrap(spacing: SirajSpace.s, runSpacing: SirajSpace.s, children: [
            for (final r in top.take(30))
              ActionChip(label: Text(spacedRoot(morph.roots[r]), style: arabicTextStyle(t, 18)), onPressed: () => _open(r)),
          ]),
        ]);
      } else {
        final net = buildRootNetwork(morph, _history.last);
        body.addAll([
          Row(children: [
            if (_history.length > 1)
              IconButton(tooltip: l.rootNetBack, icon: const Icon(Icons.undo), onPressed: () => setState(_history.removeLast)),
            Expanded(child: Text(l.rootNetVerses(net.verses), style: tt.labelMedium?.copyWith(color: t.textSecondary))),
            TextButton(onPressed: () => context.push(Routes.root(net.root)), child: Text(l.rootNetOpenRoot)),
          ]),
          SizedBox(height: 340, child: _Graph(net: net, morph: morph, onTap: _open)),
          const SizedBox(height: SirajSpace.s),
          for (final k in net.links)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text(spacedRoot(morph.roots[k.root]), style: arabicTextStyle(t, 20)),
              subtitle: Text(l.rootNetShared(k.shared)),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => _open(k.root),
            ),
          const SizedBox(height: SirajSpace.m),
          SectionHeader(l.rootNetWords, icon: Icons.translate),
          const SizedBox(height: SirajSpace.s),
          Wrap(spacing: SirajSpace.s, runSpacing: SirajSpace.s, children: [
            for (final (lemma, n) in net.lemmas)
              ActionChip(
                label: Text('${lemma.text} · $n', textDirection: TextDirection.rtl, style: arabicTextStyle(t, 18)),
                onPressed: () => context.push(Routes.word(lemma.id)),
              ),
          ]),
        ]);
      }
      body.addAll([const SizedBox(height: SirajSpace.l), SourceNote(l.rootNetSource)]);
    }
    return SirajPage(title: l.rootNetTitle, showBack: true, children: [
      ProGate(body: l.rootNetDesc, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
    ]);
  }
}

class _Graph extends StatelessWidget {
  const _Graph({required this.net, required this.morph, required this.onTap});
  final RootNetwork net;
  final QuranMorphology morph;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return LayoutBuilder(builder: (context, c) {
      final center = Offset(c.maxWidth / 2, c.maxHeight / 2);
      final radius = min(c.maxWidth, c.maxHeight) / 2 - 36;
      final n = net.links.length;
      final pos = [for (var i = 0; i < n; i++) center + Offset.fromDirection(-pi / 2 + 2 * pi * i / max(n, 1), radius)];
      final maxShared = net.links.fold<int>(1, (a, k) => max(a, k.shared));
      Widget node(Offset p, String text, {required bool main, VoidCallback? tap}) => Positioned(
            left: p.dx - 40,
            top: p.dy - 22,
            width: 80,
            height: 44,
            child: Material(
              color: main ? t.primary : t.surface,
              shape: StadiumBorder(side: BorderSide(color: t.primary)),
              child: InkWell(
                customBorder: const StadiumBorder(),
                onTap: tap,
                child: Center(
                  child: Text(
                    spacedRoot(text),
                    textDirection: TextDirection.rtl,
                    style: arabicTextStyle(t, main ? 18 : 16, color: main ? t.onPrimary : t.textPrimary),
                  ),
                ),
              ),
            ),
          );
      return Stack(children: [
        Positioned.fill(
          child: CustomPaint(
            painter: _Lines(center, pos, [for (final k in net.links) k.shared / maxShared], t.primary),
          ),
        ),
        for (var i = 0; i < n; i++) node(pos[i], morph.roots[net.links[i].root], main: false, tap: () => onTap(net.links[i].root)),
        node(center, morph.roots[net.root], main: true),
      ]);
    });
  }
}

class _Lines extends CustomPainter {
  _Lines(this.center, this.points, this.weights, this.color);
  final Offset center;
  final List<Offset> points;
  final List<double> weights;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    for (final (i, p) in points.indexed) {
      canvas.drawLine(center, p, Paint()
        ..color = color.withValues(alpha: 0.25 + 0.5 * weights[i])
        ..strokeWidth = 1 + 4 * weights[i]);
    }
  }

  @override
  bool shouldRepaint(_Lines old) => old.points != points || old.weights != weights || old.color != color;
}
