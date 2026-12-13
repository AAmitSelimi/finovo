import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/storage/prefs.dart';
import '../../core/theme/theme_controller.dart';
import '../../core/widgets/components.dart';
import '../calendar/hijri.dart';
import '../prayer/data/prayer_providers.dart';
import '../profile/profile_providers.dart';
import '../quran/data/quran_user_state.dart';
import '../tasbih/tasbih_controller.dart';
import '../hifz/hifz_state.dart';
import '../learn/dua_memo.dart';
import '../personal/habits.dart';
import '../personal/personal_records.dart';
import '../prayer/tracker/prayer_log.dart';
import '../quran/khatm/khatm_plan.dart';
import '../quran/tools/ayah_notes.dart';
import '../study/audio_studio.dart';
import '../study/daily_challenge.dart';
import '../study/journey.dart';
import '../study/learning_plan.dart';
import '../study/study_state.dart';
import '../study/tafsir.dart';
import '../ramadan/ramadan_state.dart';
import '../content/learn_state.dart';

/// Public privacy policy (GitHub Pages, built by tool/build_privacy_pages.py).
Uri privacyPolicyUri(String languageCode) => Uri.parse(
    'https://aamitselimi.github.io/finovo/siraj/${languageCode == 'de' ? 'datenschutz' : 'privacy'}.html');

/// GDPR: what is stored, export (Art. 20) and deletion (Art. 17).
class PrivacyScreen extends ConsumerWidget {
  const PrivacyScreen({super.key});

  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final data = {
      'app': 'SIRAJ',
      'exportedAt': DateTime.now().toIso8601String(),
      'data': exportAllLocalData(ref.read(sharedPrefsProvider)),
    };
    final json = const JsonEncoder.withIndent('  ').convert(data);
    await showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.exportData),
        content: SizedBox(
          width: 520,
          height: 360,
          child: SingleChildScrollView(child: SelectableText(json, style: const TextStyle(fontFamily: 'monospace', fontSize: 12))),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.close)),
          FilledButton.icon(
            onPressed: () async {
              await Clipboard.setData(ClipboardData(text: json));
              if (ctx.mounted) {
                Navigator.pop(ctx);
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.copied)));
              }
            },
            icon: const Icon(Icons.copy),
            label: Text(l.copy),
          ),
        ],
      ),
    );
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.deleteAllData),
        content: Text(l.deleteAllDataBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(ctx).colorScheme.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await deleteAllLocalData(ref.read(sharedPrefsProvider));
    await deleteAllRecordings();
    ref
      ..invalidate(hifzProvider)
      ..invalidate(hifzHideModeProvider)
      ..invalidate(khatmProvider)
      ..invalidate(ayahNotesProvider)
      ..invalidate(prayerLogProvider)
      ..invalidate(journalProvider)
      ..invalidate(debtsProvider)
      ..invalidate(sadaqahProvider)
      ..invalidate(habitsProvider)
      ..invalidate(duaMemoProvider)
      ..invalidate(wordDeckProvider)
      ..invalidate(studyLogProvider)
      ..invalidate(studyCapacityProvider)
      ..invalidate(challengeProvider)
      ..invalidate(journeysProvider)
      ..invalidate(tafsirSelectionProvider)
      ..invalidate(studioProvider)
      ..invalidate(ramadanProvider)
      ..invalidate(learnProvider)
      ..invalidate(themeSettingsProvider)
      ..invalidate(localeProvider)
      ..invalidate(profileNameProvider)
      ..invalidate(dashboardProvider)
      ..invalidate(prayerSettingsProvider)
      ..invalidate(locationProvider)
      ..invalidate(quranUserProvider)
      ..invalidate(tasbihProvider)
      ..invalidate(hijriOffsetProvider);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l.dataDeleted)));
      context.go(Routes.home);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final textTheme = Theme.of(context).textTheme;
    return SirajPage(
      title: l.privacyAndData,
      showBack: true,
      children: [
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              Icon(Icons.phone_android, color: t.primary),
              const SizedBox(width: SirajSpace.s),
              Expanded(child: Text(l.privacyLocalTitle, style: textTheme.titleMedium)),
            ]),
            const SizedBox(height: SirajSpace.s),
            Text(l.privacyLocalBody, style: textTheme.bodyMedium),
          ]),
        ),
        const SizedBox(height: SirajSpace.l),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            ListTile(
              key: const ValueKey('privacyPolicyLink'),
              leading: const Icon(Icons.policy_outlined),
              title: Text(l.privacyPolicy),
              subtitle: Text(l.privacyPolicyDesc),
              trailing: const Icon(Icons.open_in_new, size: 18),
              onTap: () => launchUrl(privacyPolicyUri(Localizations.localeOf(context).languageCode),
                  mode: LaunchMode.externalApplication),
            ),
            ListTile(
              leading: const Icon(Icons.download_outlined),
              title: Text(l.exportData),
              subtitle: Text(l.exportDataDesc),
              onTap: () => _export(context, ref),
            ),
            ListTile(
              leading: Icon(Icons.delete_forever_outlined, color: t.danger),
              title: Text(l.deleteAllData, style: TextStyle(color: t.danger)),
              subtitle: Text(l.deleteAllDataDesc),
              onTap: () => _delete(context, ref),
            ),
          ]),
        ),
      ],
    );
  }
}
