import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/widgets/components.dart';
import '../content/content_models.dart';
import '../content/content_widgets.dart';

/// The complete Forty Hadith of an-Nawawi (verbatim Arabic + English).
class NawawiScreen extends StatelessWidget {
  const NawawiScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    return SirajPage(
      title: l.nawawiTitle,
      showBack: true,
      children: [
        Text(l.nawawiIntro, style: tt.bodyMedium?.copyWith(color: t.textSecondary)),
        const SizedBox(height: SirajSpace.m),
        ContentGate(builder: (context, lib) {
          return Column(children: [
            for (final h in lib.nawawi) ...[
              SirajCard(
                padding: EdgeInsets.zero,
                child: ExpansionTile(
                  shape: const Border(),
                  collapsedShape: const Border(),
                  leading: CircleAvatar(radius: 16, backgroundColor: t.primarySoft, child: Text('${h.n}', style: tt.labelLarge?.copyWith(color: t.primary))),
                  title: Text(_firstSentence(h.en), maxLines: 2, overflow: TextOverflow.ellipsis, style: tt.titleSmall),
                  childrenPadding: const EdgeInsets.fromLTRB(SirajSpace.l, 0, SirajSpace.l, SirajSpace.l),
                  children: [
                    ArabicBlock(h.ar, size: 20),
                    const SizedBox(height: SirajSpace.m),
                    Directionality(textDirection: TextDirection.ltr, child: Text(h.en, style: tt.bodyMedium)),
                    const SizedBox(height: SirajSpace.s),
                    Align(alignment: AlignmentDirectional.centerStart, child: Text(hadithCitation('nawawi', '${h.n}', context.langCode), style: tt.labelMedium?.copyWith(color: t.textSecondary))),
                  ],
                ),
              ),
              const SizedBox(height: SirajSpace.s),
            ],
          ]);
        }),
      ],
    );
  }

  static String _firstSentence(String en) {
    final i = en.indexOf(RegExp(r'said:|said,|: '));
    final s = i > 0 && i < 160 ? en.substring(i + 5).trim() : en;
    return s.replaceAll('"', '').replaceAll('“', '');
  }
}

/// Prophets mentioned by name in the Quran, each with an ayah that names them.
class ProphetsScreen extends StatelessWidget {
  const ProphetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    return SirajPage(
      title: l.prophetsTitle,
      showBack: true,
      children: [
        Text(l.prophetsIntro, style: tt.bodyMedium?.copyWith(color: t.textSecondary)),
        const SizedBox(height: SirajSpace.m),
        ContentGate(builder: (context, lib) {
          return SirajCard(
            padding: EdgeInsets.zero,
            child: Column(children: [
              for (final (i, p) in lib.prophets.indexed)
                ListTile(
                  leading: CircleAvatar(radius: 16, backgroundColor: t.primarySoft, child: Text('${i + 1}', style: tt.labelMedium?.copyWith(color: t.primary))),
                  title: Text(p.name),
                  subtitle: Text('Quran ${p.surah}:${p.ayah}'),
                  trailing: Text(p.ar, style: tt.titleMedium?.copyWith(fontFamily: 'Amiri')),
                  onTap: () => showSourceSheet(context, QuranRef(p.surah, p.ayah), lib),
                ),
            ]),
          );
        }),
      ],
    );
  }
}
