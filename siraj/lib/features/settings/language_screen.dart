import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/l10n/locale_controller.dart';
import '../../core/widgets/components.dart';

class LanguageScreen extends ConsumerWidget {
  const LanguageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final current = ref.watch(localeProvider)?.languageCode;
    return SirajPage(
      title: l.language,
      showBack: true,
      children: [
        SirajCard(
          padding: EdgeInsets.zero,
          child: RadioGroup<String>(
            groupValue: current ?? 'system',
            onChanged: (v) => ref.read(localeProvider.notifier).set(v == 'system' ? null : v),
            child: Column(children: [
              RadioListTile(value: 'system', title: Text(l.systemLanguage)),
              for (final code in supportedLanguageCodes)
                RadioListTile(
                  value: code,
                  title: Text(languageNativeNames[code]!,
                      textDirection: code == 'ar' ? TextDirection.rtl : TextDirection.ltr),
                ),
            ]),
          ),
        ),
      ],
    );
  }
}
