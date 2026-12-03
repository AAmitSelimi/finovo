import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'core/design/siraj_theme.dart';
import 'core/design/siraj_tokens.dart';
import 'core/l10n/locale_controller.dart';
import 'core/router/app_router.dart';
import 'core/theme/theme_controller.dart';
import 'features/notifications/notification_scheduler.dart';
import 'features/pro/pro_billing.dart';
import 'features/pro/pro_entitlement.dart';

class SirajApp extends ConsumerStatefulWidget {
  const SirajApp({super.key});

  @override
  ConsumerState<SirajApp> createState() => _SirajAppState();
}

class _SirajAppState extends ConsumerState<SirajApp> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Picks up renewals, cancellations and refunds while the app was away.
    if (state == AppLifecycleState.resumed) ref.read(entitlementProvider.notifier).refresh();
  }

  @override
  void didChangePlatformBrightness() {
    ref.read(platformBrightnessProvider.notifier)
        .set(WidgetsBinding.instance.platformDispatcher.platformBrightness);
  }

  @override
  Widget build(BuildContext context) {
    final themeId = ref.watch(effectiveThemeProvider);
    final tokens = SirajTokens.of(themeId);
    final chosenLocale = ref.watch(localeProvider);
    ref.watch(notificationSchedulerProvider);
    ref.watch(proBootstrapProvider);
    return MaterialApp.router(
      title: 'SIRAJ',
      debugShowCheckedModeBanner: false,
      theme: buildSirajTheme(tokens),
      themeAnimationDuration: const Duration(milliseconds: 350),
      locale: chosenLocale,
      supportedLocales: [for (final c in supportedLanguageCodes) Locale(c)],
      localeListResolutionCallback: (device, _) => resolveAppLocale(chosenLocale, device),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      routerConfig: ref.watch(routerProvider),
    );
  }
}
