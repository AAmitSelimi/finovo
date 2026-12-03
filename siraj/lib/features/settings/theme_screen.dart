import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/components.dart';
import '../../core/widgets/decor.dart';
import '../../core/widgets/siraj_logo.dart';
import '../prayer/data/prayer_providers.dart';
import '../profile/profile_screen.dart';

/// Theme selector: NATURAL, NIGHT, HERITAGE + optional automatic switching.
class ThemeScreen extends ConsumerWidget {
  const ThemeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final s = ref.watch(themeSettingsProvider);
    final ctl = ref.read(themeSettingsProvider.notifier);
    final hasLocation = ref.watch(locationProvider) != null;
    final textTheme = Theme.of(context).textTheme;
    final descriptions = {
      SirajThemeId.natural: l.themeNaturalDesc,
      SirajThemeId.night: l.themeNightDesc,
      SirajThemeId.heritage: l.themeHeritageDesc,
    };
    return SirajPage(
      title: l.appearance,
      showBack: true,
      children: [
        for (final id in SirajThemeId.values) ...[
          _ThemePreviewCard(
            id: id,
            title: themeName(context, id),
            description: descriptions[id]!,
            selected: s.selected == id,
            onTap: () => ctl.select(id),
          ),
          const SizedBox(height: SirajSpace.m),
        ],
        const SizedBox(height: SirajSpace.m),
        SectionHeader(l.autoTheme, icon: Icons.brightness_auto_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: RadioGroup<AutoThemeMode>(
            groupValue: s.auto,
            onChanged: (m) => m == null ? null : ctl.setAuto(m),
            child: Column(children: [
              RadioListTile(value: AutoThemeMode.off, title: Text(l.autoThemeOff)),
              RadioListTile(value: AutoThemeMode.system, title: Text(l.autoThemeSystem), subtitle: Text(l.autoThemeSystemDesc)),
              RadioListTile(
                value: AutoThemeMode.prayerTimes,
                title: Text(l.autoThemePrayer),
                subtitle: Text(hasLocation ? l.autoThemePrayerDesc : l.autoThemePrayerNeedsLocation),
              ),
            ]),
          ),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.autoThemeNote, style: textTheme.bodySmall),
      ],
    );
  }
}

/// Renders a miniature dashboard in the given theme's own tokens, so users
/// see the real design before choosing it.
class _ThemePreviewCard extends StatelessWidget {
  const _ThemePreviewCard({
    required this.id,
    required this.title,
    required this.description,
    required this.selected,
    required this.onTap,
  });

  final SirajThemeId id;
  final String title;
  final String description;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final current = context.siraj;
    final tokens = SirajTokens.of(id);
    return Semantics(
      selected: selected,
      button: true,
      label: title,
      child: Theme(
        data: buildSirajTheme(tokens),
        child: Builder(builder: (context) {
          final t = context.siraj;
          final textTheme = Theme.of(context).textTheme;
          return GestureDetector(
            onTap: onTap,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(SirajRadius.l + 2),
                border: Border.all(color: selected ? current.accent : current.border, width: selected ? 3 : 1),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(SirajRadius.l),
                child: Container(
                  height: 168,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [t.backgroundTop, t.background],
                    ),
                  ),
                  child: Stack(children: [
                    const Positioned(left: 0, top: 0, width: 120, height: 120, child: GeometricPattern(opacity: 0.4)),
                    const PositionedDirectional(end: 0, top: 6, width: 130, height: 96, child: MosqueSkyline()),
                    Padding(
                      padding: const EdgeInsets.all(SirajSpace.l),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Row(children: [
                          const SirajEmblem(size: 34),
                          const SizedBox(width: SirajSpace.s),
                          Text(title, style: textTheme.headlineSmall),
                          const Spacer(),
                          if (selected) Icon(Icons.check_circle, color: current.accent),
                        ]),
                        const SizedBox(height: 4),
                        SizedBox(
                          width: 190,
                          child: Text(description, maxLines: 2, overflow: TextOverflow.ellipsis, style: textTheme.bodySmall),
                        ),
                        const Spacer(),
                        Row(children: [
                          _swatch(t.heroBackground, t.border),
                          _swatch(t.primary, t.border),
                          _swatch(t.accent, t.border),
                          _swatch(t.gold, t.border),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(color: t.heroChip, borderRadius: BorderRadius.circular(12)),
                            child: Text('Isha', style: textTheme.labelLarge?.copyWith(color: t.heroChipText)),
                          ),
                        ]),
                      ]),
                    ),
                  ]),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _swatch(Color c, Color border) => Container(
        width: 22,
        height: 22,
        margin: const EdgeInsetsDirectional.only(end: 6),
        decoration: BoxDecoration(color: c, shape: BoxShape.circle, border: Border.all(color: border)),
      );
}
