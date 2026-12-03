import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/locale_controller.dart';
import '../../core/widgets/components.dart';
import '../profile/profile_providers.dart';

class DashboardSettingsScreen extends ConsumerWidget {
  const DashboardSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final visible = ref.watch(dashboardProvider);
    final labels = {
      DashboardSection.prayer: l.nextPrayer,
      DashboardSection.quranProgress: l.quranProgress,
      DashboardSection.date: l.hijriAndGregorian,
      DashboardSection.ayah: l.ayahOfTheDay,
      DashboardSection.shortcuts: l.shortcuts,
    };
    return SirajPage(
      title: l.customizeHome,
      showBack: true,
      children: [
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (final s in DashboardSection.values)
              SwitchListTile(
                title: Text(labels[s]!),
                value: visible.contains(s),
                onChanged: (v) => ref.read(dashboardProvider.notifier).toggle(s, v),
              ),
          ]),
        ),
      ],
    );
  }
}
