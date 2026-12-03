import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/components.dart';
import '../account/account_service.dart';
import '../pro/pro_entitlement.dart';
import '../prayer/data/prayer_providers.dart';
import '../prayer/presentation/prayer_labels.dart';
import 'profile_providers.dart';

String themeName(BuildContext context, SirajThemeId id) => switch (id) {
      SirajThemeId.natural => context.l10n.themeNatural,
      SirajThemeId.night => context.l10n.themeNight,
      SirajThemeId.heritage => context.l10n.themeHeritage,
    };

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _editName(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final c = TextEditingController(text: ref.read(profileNameProvider));
    final v = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.yourName),
        content: TextField(
          controller: c,
          autofocus: true,
          maxLength: 40,
          decoration: InputDecoration(hintText: l.yourNameHint),
          onSubmitted: (v) => Navigator.pop(ctx, v),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: Text(l.save)),
        ],
      ),
    );
    if (v != null) await ref.read(profileNameProvider.notifier).set(v);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final name = ref.watch(profileNameProvider);
    final theme = ref.watch(themeSettingsProvider);
    final locale = ref.watch(localeProvider);
    final loc = ref.watch(locationProvider);
    final prayer = ref.watch(prayerSettingsProvider);

    Widget tile(IconData icon, String title, String? subtitle, String route) => ListTile(
          leading: Icon(icon),
          title: Text(title),
          subtitle: subtitle == null ? null : Text(subtitle),
          trailing: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right),
          onTap: () => context.go(route),
        );

    return SirajPage(
      title: l.navProfile,
      children: [
        SirajCard(
          onTap: () => _editName(context, ref),
          child: Row(children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: t.primarySoft,
              child: Text(name.isEmpty ? '؟' : name.characters.first.toUpperCase(),
                  style: textTheme.headlineMedium?.copyWith(color: t.navOnSelected)),
            ),
            const SizedBox(width: SirajSpace.m),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(name.isEmpty ? l.addYourName : name, style: textTheme.titleLarge),
                Text(l.localProfileNote, style: textTheme.bodySmall),
              ]),
            ),
            Icon(Icons.edit_outlined, color: t.primary),
          ]),
        ),
        const SizedBox(height: SirajSpace.l),
        SirajCard(
          padding: EdgeInsets.zero,
          child: tile(
            ref.watch(supabaseClientProvider) == null
                ? Icons.cloud_off_outlined
                : (ref.watch(authUserProvider).value == null ? Icons.cloud_outlined : Icons.cloud_done_outlined),
            l.accountTitle,
            ref.watch(supabaseClientProvider) == null
                ? l.accountOffline
                : (ref.watch(authUserProvider).value?.email ?? l.accountSignedOut),
            Routes.account,
          ),
        ),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: tile(
            ref.watch(isProProvider) ? Icons.workspace_premium : Icons.workspace_premium_outlined,
            l.proTitle,
            ref.watch(isProProvider) ? l.proActive : l.proProfileSubtitle,
            Routes.pro,
          ),
        ),
        const SizedBox(height: SirajSpace.xl),
        SectionHeader(l.personalSection, icon: Icons.lock_person_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            tile(Icons.book_outlined, l.journalTitle, l.journalDesc, Routes.journal),
            tile(Icons.checklist, l.habitsTitle, null, Routes.habits),
            tile(Icons.handshake_outlined, l.debtsTitle, null, Routes.debts),
            tile(Icons.volunteer_activism_outlined, l.sadaqahTitle, null, Routes.sadaqah),
          ]),
        ),
        const SizedBox(height: SirajSpace.xl),
        SectionHeader(l.settings, icon: Icons.settings_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            tile(Icons.palette_outlined, l.appearance, themeName(context, theme.selected), Routes.theme),
            tile(Icons.translate, l.language, locale == null ? l.systemLanguage : languageNativeNames[locale.languageCode], Routes.language),
            tile(Icons.mosque_outlined, l.prayerSettingsTitle, calcMethodLabel(context, prayer.method), Routes.prayerSettings),
            tile(Icons.place_outlined, l.locationTitle, loc?.name ?? l.notSet, Routes.prayerLocation),
            tile(Icons.dashboard_customize_outlined, l.customizeHome, null, Routes.dashboard),
          ]),
        ),
        const SizedBox(height: SirajSpace.xl),
        SectionHeader(l.privacyAndData, icon: Icons.shield_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            tile(Icons.lock_outline, l.privacyAndData, l.privacySubtitle, Routes.privacy),
            tile(Icons.verified_outlined, l.sourcesTitle, l.sourcesSubtitle, Routes.sources),
          ]),
        ),
      ],
    );
  }
}
