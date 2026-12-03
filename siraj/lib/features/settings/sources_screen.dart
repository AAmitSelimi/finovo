import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/widgets/components.dart';
import '../quran/data/quran_repository.dart';

/// Shows the provenance of all religious content and third-party assets.
class SourcesScreen extends ConsumerWidget {
  const SourcesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final sources = ref.watch(quranSourcesProvider);
    return SirajPage(
      title: l.sourcesTitle,
      showBack: true,
      children: [
        Text(l.sourcesIntro, style: textTheme.bodyMedium),
        const SizedBox(height: SirajSpace.l),
        SectionHeader(l.quranText, icon: Icons.menu_book_outlined),
        const SizedBox(height: SirajSpace.s),
        sources.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text(l.errorLoading),
          data: (s) {
            final ar = s['arabic'] as Map;
            final tr = (s['translations'] as Map).cast<String, dynamic>();
            return SirajCard(
              padding: EdgeInsets.zero,
              child: Column(children: [
                ListTile(title: Text('${ar['name']}'), subtitle: Text('${ar['source']}')),
                ListTile(title: Text(l.transliteration), subtitle: Text('${(s['transliteration'] as Map)['source']}')),
                for (final e in tr.entries)
                  ListTile(
                    title: Text('${languageNativeNames[e.key] ?? e.key}: ${(e.value as Map)['translator']}'),
                    subtitle: Text('${(e.value as Map)['source']}'),
                  ),
              ]),
            );
          },
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.quranIntegrityNote, style: textTheme.bodySmall),
        const SizedBox(height: SirajSpace.xl),
        SectionHeader(l.otherSources, icon: Icons.info_outline),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            ListTile(title: Text(l.prayerTimes), subtitle: const Text('adhan (Dart port of batoulapps/adhan) · MIT')),
            ListTile(title: Text(l.hijriCalendar), subtitle: const Text('hijri (Umm al-Qura) · MIT')),
            const ListTile(title: Text('Fonts'), subtitle: Text('Amiri Quran, Amiri, Noto Naskh Arabic, Cormorant Garamond, Nunito Sans · SIL OFL 1.1')),
          ]),
        ),
        const SizedBox(height: SirajSpace.l),
        SirajCard(
          color: context.siraj.accentSoft,
          child: Text(l.religiousDisclaimer, style: textTheme.bodySmall?.copyWith(color: context.siraj.textPrimary)),
        ),
      ],
    );
  }
}
