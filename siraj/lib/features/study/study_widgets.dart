import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';
import 'morphology.dart';

/// A verbatim verse with some words (0-based positions) highlighted.
/// Positions are only used when the corpus word count matches the verse's
/// own word count; otherwise the verse is shown unmarked.
class HighlightedVerse extends StatelessWidget {
  const HighlightedVerse({super.key, required this.text, this.positions = const [], this.size = 24, this.wordCount});
  final String text;
  final List<int> positions;
  final double size;

  /// Number of words according to the corpus (for the alignment check).
  final int? wordCount;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final words = text.split(' ');
    final aligned = wordCount == null || wordCount == words.length;
    final style = quranTextStyle(t, size);
    if (!aligned || positions.isEmpty) {
      return Text(text, textDirection: TextDirection.rtl, textAlign: TextAlign.right, style: style);
    }
    return Text.rich(
      TextSpan(children: [
        for (final (i, w) in words.indexed) ...[
          if (i > 0) const TextSpan(text: ' '),
          TextSpan(
            text: w,
            style: positions.contains(i) ? TextStyle(color: t.accent, backgroundColor: t.accentSoft) : null,
          ),
        ],
      ]),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
      style: style,
    );
  }
}

String grammarLabel(AppLocalizations l, GrammarTerm g) => switch (g) {
      GrammarTerm.noun => l.gNoun,
      GrammarTerm.verb => l.gVerb,
      GrammarTerm.particle => l.gParticle,
      GrammarTerm.properNoun => l.gProperNoun,
      GrammarTerm.adjective => l.gAdjective,
      GrammarTerm.activeParticiple => l.gActiveParticiple,
      GrammarTerm.passiveParticiple => l.gPassiveParticiple,
      GrammarTerm.verbalNoun => l.gVerbalNoun,
      GrammarTerm.pronoun => l.gPronoun,
      GrammarTerm.demonstrative => l.gDemonstrative,
      GrammarTerm.relative => l.gRelative,
      GrammarTerm.timeAdverb => l.gTimeAdverb,
      GrammarTerm.placeAdverb => l.gPlaceAdverb,
      GrammarTerm.interrogative => l.gInterrogative,
      GrammarTerm.perfect => l.gPerfect,
      GrammarTerm.imperfect => l.gImperfect,
      GrammarTerm.imperative => l.gImperative,
      GrammarTerm.passive => l.gPassive,
      GrammarTerm.person1 => l.gPerson1,
      GrammarTerm.person2 => l.gPerson2,
      GrammarTerm.person3 => l.gPerson3,
      GrammarTerm.masculine => l.gMasculine,
      GrammarTerm.feminine => l.gFeminine,
      GrammarTerm.singular => l.gSingular,
      GrammarTerm.dual => l.gDual,
      GrammarTerm.plural => l.gPlural,
      GrammarTerm.nominative => l.gNominative,
      GrammarTerm.accusative => l.gAccusative,
      GrammarTerm.genitive => l.gGenitive,
      GrammarTerm.definite => l.gDefinite,
      GrammarTerm.indefinite => l.gIndefinite,
      GrammarTerm.preposition => l.gPreposition,
      GrammarTerm.conjunction => l.gConjunction,
      GrammarTerm.negation => l.gNegation,
    };

String posLabel(AppLocalizations l, String pos) => switch (pos) { 'V' => l.gVerb, 'P' => l.gParticle, _ => l.gNoun };

/// Grammar of one word occurrence as small chips.
class GrammarChips extends StatelessWidget {
  const GrammarChips({super.key, required this.feat});
  final String feat;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final g = parseGrammar(feat);
    final labels = [
      for (final x in g.terms) grammarLabel(l, x),
      if (g.verbForm != null) l.gVerbForm(romanForm(g.verbForm!)),
    ];
    return Wrap(spacing: 4, runSpacing: 4, children: [
      for (final s in labels)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(color: t.primarySoft, borderRadius: BorderRadius.circular(SirajRadius.pill)),
          child: Text(s, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: t.primary)),
        ),
    ]);
  }
}

/// A verse (verbatim) with reference, optional highlight and the verified
/// translation of the whole verse in the user's language.
class StudyVerseCard extends ConsumerWidget {
  const StudyVerseCard({super.key, required this.ayah, this.positions = const [], this.wordCount, this.trailing, this.showTranslation = true});
  final AyahRef ayah;
  final List<int> positions;
  final int? wordCount;
  final Widget? trailing;
  final bool showTranslation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final arabic = ref.watch(quranArabicProvider).value;
    final meta = ref.watch(quranMetaProvider).value;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode);
    final tr = lang == null || !showTranslation ? null : ref.watch(quranTranslationProvider(lang)).value;
    if (arabic == null || meta == null) return const LinearProgressIndicator();
    return Container(
      padding: const EdgeInsets.all(SirajSpace.m),
      decoration: BoxDecoration(color: t.surface, border: Border.all(color: t.border), borderRadius: BorderRadius.circular(SirajRadius.s)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Row(children: [
          Expanded(child: Text(l.surahRef(meta.surah(ayah.surah).transliteration, ayah.surah, ayah.ayah), style: tt.labelMedium)),
          ?trailing,
          IconButton(
            tooltip: l.openVerse,
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.menu_book_outlined, size: 20),
            onPressed: () => context.push(Routes.surah(ayah.surah, ayah: ayah.ayah)),
          ),
        ]),
        HighlightedVerse(text: arabic[ayah.surah - 1][ayah.ayah - 1], positions: positions, wordCount: wordCount),
        if (tr != null) ...[
          const SizedBox(height: 4),
          Text(tr[ayah.surah - 1][ayah.ayah - 1], style: tt.bodySmall),
        ],
      ]),
    );
  }
}

/// Multiple-choice block: shows options; after an answer, marks the right
/// one green and a wrong pick red. [onAnswer] gets whether it was right.
class ChoiceBlock extends StatelessWidget {
  const ChoiceBlock({super.key, required this.options, required this.correct, required this.picked, required this.onPick, this.arabic = false});
  final List<String> options;
  final int correct;
  final int? picked;
  final ValueChanged<int> onPick;
  final bool arabic;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      for (final (i, o) in options.indexed)
        Padding(
          padding: const EdgeInsets.only(bottom: SirajSpace.s),
          child: OutlinedButton(
            style: OutlinedButton.styleFrom(
              alignment: arabic ? Alignment.centerRight : Alignment.centerLeft,
              padding: const EdgeInsets.symmetric(horizontal: SirajSpace.m, vertical: SirajSpace.s),
              backgroundColor: picked == null ? null : (i == correct ? t.primary.withValues(alpha: 0.15) : (i == picked ? t.danger.withValues(alpha: 0.12) : null)),
              side: BorderSide(color: picked == null ? t.border : (i == correct ? t.primary : (i == picked ? t.danger : t.border))),
            ),
            onPressed: picked == null ? () => onPick(i) : null,
            child: arabic
                ? Text(o, textDirection: TextDirection.rtl, textAlign: TextAlign.right, style: quranTextStyle(t, 22))
                : Text(o, style: tt.bodyMedium?.copyWith(color: t.textPrimary)),
          ),
        ),
    ]);
  }
}

/// Small source line under learning content.
class SourceNote extends StatelessWidget {
  const SourceNote(this.text, {super.key, this.icon = Icons.info_outline});
  final String text;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 16, color: t.textSecondary),
      const SizedBox(width: SirajSpace.s),
      Expanded(child: Text(text, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: t.textSecondary))),
    ]);
  }
}
