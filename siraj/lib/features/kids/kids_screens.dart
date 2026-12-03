import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../content/content_widgets.dart';
import '../quran/data/quran_repository.dart';
import 'kids_data.dart';
import 'kids_quiz.dart';
import 'kids_state.dart';

/// Asks for the parental PIN. Returns the entered PIN or null.
Future<String?> askPin(BuildContext context, {String? title}) {
  final c = TextEditingController();
  final l = context.l10n;
  return showDialog<String>(
    context: context,
    builder: (ctx) => AlertDialog(
      title: Text(title ?? l.parentPin),
      content: TextField(
        controller: c,
        autofocus: true,
        obscureText: true,
        keyboardType: TextInputType.number,
        maxLength: 6,
        decoration: InputDecoration(hintText: l.pinHint),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: Text(l.ok)),
      ],
    ),
  );
}

class KidsHomeScreen extends ConsumerWidget {
  const KidsHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final kids = ref.watch(kidsProvider);
    final tiles = <(IconData, String, String, String)>[
      (Icons.abc, l.kidsAlphabet, Routes.kidsAlphabet, l.kidsLearnedOf(kids.letters.length, arabicAlphabet.length)),
      (Icons.menu_book_rounded, l.kidsSurahs, Routes.kidsSurahs, l.kidsLearnedOf(kids.surahs.length, kidsSurahs.length)),
      (Icons.volunteer_activism_outlined, l.kidsDuas, Routes.kidsDuas, l.kidsLearnedOf(kids.duas.length, kidsDuas.length)),
      (Icons.people_alt_outlined, l.prophetsTitle, Routes.kidsProphets, ''),
      (Icons.quiz_outlined, l.kidsQuiz, Routes.kidsQuiz, l.kidsBestScore(kids.bestQuiz)),
    ];
    return Scaffold(
      body: SirajBackground(
        child: SafeArea(
          child: ListView(padding: const EdgeInsets.all(SirajSpace.page), children: [
            Row(children: [
              Expanded(child: Text(l.moduleChildren, style: tt.headlineMedium)),
              IconButton(
                tooltip: l.parentControls,
                icon: const Icon(Icons.lock_outline),
                onPressed: () async {
                  final ok = !kids.hasPin || ref.read(kidsProvider.notifier).checkPin(await askPin(context) ?? '');
                  if (!context.mounted) return;
                  if (ok) {
                    context.push(Routes.kidsParents);
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.wrongPin)));
                  }
                },
              ),
            ]),
            const SizedBox(height: SirajSpace.s),
            SirajCard(
              color: t.heroBackground,
              child: Row(children: [
                Icon(Icons.star_rounded, size: 40, color: t.gold),
                const SizedBox(width: SirajSpace.m),
                Expanded(child: Text(l.kidsStars(kids.stars), style: tt.titleLarge?.copyWith(color: t.heroForeground))),
              ]),
            ),
            const SizedBox(height: SirajSpace.m),
            for (final (i, (icon, label, route, sub)) in tiles.indexed) ...[
              SirajCard(
                onTap: () => context.push(route),
                color: t.tileBackgrounds[i % 4],
                child: Row(children: [
                  Icon(icon, size: 40, color: t.tileForegrounds[i % 4]),
                  const SizedBox(width: SirajSpace.l),
                  Expanded(
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(label, style: tt.titleLarge?.copyWith(color: t.tileForegrounds[i % 4])),
                      if (sub.isNotEmpty) Text(sub, style: tt.bodyMedium?.copyWith(color: t.tileForegrounds[i % 4])),
                    ]),
                  ),
                ]),
              ),
              const SizedBox(height: SirajSpace.s),
            ],
            const SizedBox(height: SirajSpace.m),
            OutlinedButton.icon(
              icon: const Icon(Icons.logout),
              label: Text(l.kidsExit),
              onPressed: () async {
                final pin = kids.hasPin ? await askPin(context) : '';
                if (pin == null) return;
                final ok = await ref.read(kidsProvider.notifier).exit(pin);
                if (!context.mounted) return;
                if (ok) {
                  context.go(Routes.home);
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.wrongPin)));
                }
              },
            ),
          ]),
        ),
      ),
    );
  }
}

class AlphabetScreen extends ConsumerWidget {
  const AlphabetScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final learned = ref.watch(kidsProvider).letters;
    return SirajPage(
      title: l.kidsAlphabet,
      showBack: true,
      children: [
        Directionality(
          textDirection: TextDirection.rtl,
          child: GridView.count(
            crossAxisCount: 4,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            children: [
              for (final (i, a) in arabicAlphabet.indexed)
                SirajCard(
                  padding: EdgeInsets.zero,
                  color: learned.contains(i) ? t.primarySoft : null,
                  semanticLabel: a.name,
                  onTap: () => _show(context, ref, i),
                  child: Center(child: Text(a.char, style: TextStyle(fontFamily: 'Amiri', fontSize: 38, color: t.textPrimary))),
                ),
            ],
          ),
        ),
      ],
    );
  }

  void _show(BuildContext context, WidgetRef ref, int i) {
    final a = arabicAlphabet[i];
    final t = context.siraj;
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    ref.read(kidsProvider.notifier).learnLetter(i);
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(SirajSpace.page, 0, SirajSpace.page, SirajSpace.xl),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text(a.char, style: TextStyle(fontFamily: 'Amiri', fontSize: 96, color: t.primary)),
          Text('${a.name} · ${a.nameAr}', style: tt.headlineSmall),
          const SizedBox(height: SirajSpace.m),
          Text(l.letterForms, style: tt.labelLarge),
          const SizedBox(height: SirajSpace.s),
          Directionality(
            textDirection: TextDirection.rtl,
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              for (final f in [a.char, a.initial, a.medial, a.finalForm])
                Text(f, style: TextStyle(fontFamily: 'Amiri', fontSize: 40, color: t.textPrimary)),
            ]),
          ),
          Text(l.letterFormsLegend, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
        ]),
      ),
    );
  }
}

class KidsSurahsScreen extends ConsumerWidget {
  const KidsSurahsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final meta = ref.watch(quranMetaProvider).value;
    final learned = ref.watch(kidsProvider).surahs;
    return SirajPage(
      title: l.kidsSurahs,
      showBack: true,
      children: [
        if (meta == null)
          const Center(child: CircularProgressIndicator())
        else
          for (final n in kidsSurahs) ...[
            SirajCard(
              onTap: () => context.push(Routes.kidsSurah(n)),
              child: Row(children: [
                Icon(learned.contains(n) ? Icons.star_rounded : Icons.star_border_rounded, color: t.gold, size: 32),
                const SizedBox(width: SirajSpace.m),
                Expanded(child: Text(meta.surah(n).transliteration, style: Theme.of(context).textTheme.titleMedium)),
                Text(meta.surah(n).nameArabic, style: TextStyle(fontFamily: 'Amiri', fontSize: 22, color: t.textPrimary)),
              ]),
            ),
            const SizedBox(height: SirajSpace.s),
          ],
      ],
    );
  }
}

class KidsSurahScreen extends ConsumerWidget {
  const KidsSurahScreen({super.key, required this.surah});
  final int surah;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final meta = ref.watch(quranMetaProvider).value;
    final learned = ref.watch(kidsProvider).surahs.contains(surah);
    return SirajPage(
      title: meta?.surah(surah).transliteration ?? '',
      showBack: true,
      children: [
        if (meta != null)
          for (var a = 1; a <= meta.surah(surah).ayahCount; a++) ...[
            SirajCard(child: QuranAyahView(surah: surah, ayah: a, showTranslit: true, fontSize: 30)),
            const SizedBox(height: SirajSpace.s),
          ],
        const SizedBox(height: SirajSpace.m),
        FilledButton.icon(
          onPressed: learned ? null : () => ref.read(kidsProvider.notifier).learnSurah(surah),
          icon: const Icon(Icons.star_rounded),
          label: Text(learned ? l.kidsLearned : l.kidsMarkLearned),
        ),
      ],
    );
  }
}

class KidsDuasScreen extends ConsumerWidget {
  const KidsDuasScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final learned = ref.watch(kidsProvider).duas;
    return SirajPage(
      title: l.kidsDuas,
      showBack: true,
      children: [
        ContentGate(builder: (context, lib) {
          return Column(children: [
            for (final id in kidsDuas)
              if (lib.dua(id) != null) ...[
                DuaCard(dua: lib.dua(id)!, lib: lib, dense: true),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: TextButton.icon(
                    onPressed: learned.contains(id) ? null : () => ref.read(kidsProvider.notifier).learnDua(id),
                    icon: const Icon(Icons.star_rounded),
                    label: Text(learned.contains(id) ? l.kidsLearned : l.kidsMarkLearned),
                  ),
                ),
                const SizedBox(height: SirajSpace.s),
              ],
          ]);
        }),
      ],
    );
  }
}

class KidsQuizScreen extends ConsumerStatefulWidget {
  const KidsQuizScreen({super.key, this.seed});
  final int? seed;
  @override
  ConsumerState<KidsQuizScreen> createState() => _KidsQuizScreenState();
}

class _KidsQuizScreenState extends ConsumerState<KidsQuizScreen> {
  List<QuizQuestion>? _qs;
  int _i = 0, _score = 0;
  int? _picked;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    return ContentGate(builder: (context, lib) {
      if (meta == null) return const Center(child: CircularProgressIndicator());
      _qs ??= generateQuiz(meta: meta, prophets: lib.prophets, seed: widget.seed);
      final qs = _qs!;
      final done = _i >= qs.length;
      return SirajPage(
        title: l.kidsQuiz,
        showBack: true,
        children: [
          if (done) ...[
            InfoState(icon: Icons.emoji_events_outlined, title: l.quizResult(_score, qs.length)),
            FilledButton(
              onPressed: () => setState(() {
                _qs = null;
                _i = 0;
                _score = 0;
                _picked = null;
              }),
              child: Text(l.quizAgain),
            ),
          ] else ...[
            SirajProgressBar(value: _i / qs.length),
            const SizedBox(height: SirajSpace.m),
            Text(switch (qs[_i].kind) {
              QuizKind.letterName => l.quizWhichLetter,
              QuizKind.ayahCount => l.quizAyahCount(qs[_i].prompt),
              QuizKind.prophetArabic => l.quizWhichProphet,
            }, style: tt.titleLarge),
            if (qs[_i].arabicPrompt)
              Center(child: Text(qs[_i].prompt, style: TextStyle(fontFamily: 'Amiri', fontSize: 72, color: t.primary))),
            const SizedBox(height: SirajSpace.m),
            for (final (j, o) in qs[_i].options.indexed) ...[
              SirajCard(
                color: _picked == null ? null : (j == qs[_i].answer ? t.primarySoft : (j == _picked ? t.danger.withValues(alpha: 0.2) : null)),
                onTap: _picked != null
                    ? null
                    : () => setState(() {
                          _picked = j;
                          if (j == qs[_i].answer) _score++;
                        }),
                child: Text(o, style: tt.titleMedium),
              ),
              const SizedBox(height: SirajSpace.s),
            ],
            if (_picked != null)
              FilledButton(
                onPressed: () {
                  setState(() {
                    _i++;
                    _picked = null;
                  });
                  if (_i >= qs.length) ref.read(kidsProvider.notifier).finishQuiz(_score);
                },
                child: Text(l.next),
              ),
          ],
        ],
      );
    });
  }
}

class ParentControlsScreen extends ConsumerWidget {
  const ParentControlsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final kids = ref.watch(kidsProvider);
    return SirajPage(
      title: l.parentControls,
      showBack: true,
      children: [
        Text(l.parentControlsDesc),
        const SizedBox(height: SirajSpace.m),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            ListTile(
              leading: const Icon(Icons.pin_outlined),
              title: Text(kids.hasPin ? l.changePin : l.setPin),
              onTap: () async {
                final pin = await askPin(context, title: l.newPin);
                if (pin == null || !context.mounted) return;
                if (!isValidPin(pin)) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.pinInvalid)));
                  return;
                }
                await ref.read(kidsProvider.notifier).setPin(pin);
                if (context.mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.pinSaved)));
              },
            ),
            if (kids.hasPin)
              ListTile(
                leading: const Icon(Icons.no_encryption_outlined),
                title: Text(l.removePin),
                onTap: () async {
                  final pin = await askPin(context);
                  if (pin != null) await ref.read(kidsProvider.notifier).removePin(pin);
                },
              ),
            ListTile(
              leading: const Icon(Icons.restart_alt),
              title: Text(l.resetKidsProgress),
              onTap: () => ref.read(kidsProvider.notifier).resetProgress(),
            ),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        Text(l.kidsStatsParents(ref.watch(kidsProvider).quizzes, kids.bestQuiz), style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
