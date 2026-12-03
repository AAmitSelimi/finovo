import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';

/// LERNEN tab. Only modules that are implemented are tappable; modules still
/// in development are listed transparently with their roadmap phase.
class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final textTheme = Theme.of(context).textTheme;
    final planned = <(IconData, String, int)>[
      (Icons.water_drop_outlined, l.moduleWudu, 4),
      (Icons.accessibility_new, l.moduleLearnPrayer, 4),
      (Icons.volunteer_activism_outlined, l.moduleDuas, 4),
      (Icons.account_balance_outlined, l.moduleIslamBasics, 6),
      (Icons.nightlight_round, l.moduleRamadan, 6),
      (Icons.child_care, l.moduleChildren, 7),
      (Icons.forum_outlined, l.moduleAi, 7),
    ];
    return SirajPage(
      title: l.navLearn,
      children: [
        SectionHeader(l.available, icon: Icons.check_circle_outline),
        const SizedBox(height: SirajSpace.s),
        Row(children: [
          Expanded(
            child: SizedBox(
              height: 112,
              child: ShortcutTile(icon: Icons.blur_circular, label: l.shortcutTasbih, variant: 1, onTap: () => context.go(Routes.tasbih)),
            ),
          ),
          const SizedBox(width: SirajSpace.s),
          Expanded(
            child: SizedBox(
              height: 112,
              child: ShortcutTile(icon: Icons.menu_book_rounded, label: l.shortcutQuran, variant: 0, onTap: () => context.go(Routes.quran)),
            ),
          ),
          const SizedBox(width: SirajSpace.s),
          Expanded(
            child: SizedBox(
              height: 112,
              child: ShortcutTile(icon: Icons.explore_outlined, label: l.shortcutQibla, variant: 3, onTap: () => context.go(Routes.qibla)),
            ),
          ),
        ]),
        const SizedBox(height: SirajSpace.xl),
        SectionHeader(l.inPreparation, icon: Icons.construction_outlined),
        const SizedBox(height: SirajSpace.s),
        Text(l.inPreparationNote, style: textTheme.bodySmall),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (final (icon, title, phase) in planned)
              ListTile(
                enabled: false,
                leading: Icon(icon, color: t.textSecondary),
                title: Text(title, style: textTheme.titleMedium?.copyWith(color: t.textSecondary)),
                trailing: SirajChip(l.phase(phase), background: t.surfaceAlt, foreground: t.textSecondary),
              ),
          ]),
        ),
      ],
    );
  }
}
