import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/home/home_screen.dart';
import '../../features/learn/learn_screen.dart';
import '../../features/prayer/presentation/location_screen.dart';
import '../../features/prayer/presentation/prayer_screen.dart';
import '../../features/prayer/presentation/prayer_settings_screen.dart';
import '../../features/prayer/presentation/qibla_screen.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/quran/presentation/quran_screen.dart';
import '../../features/quran/presentation/surah_reader_screen.dart';
import '../../features/settings/dashboard_settings_screen.dart';
import '../../features/settings/language_screen.dart';
import '../../features/settings/privacy_screen.dart';
import '../../features/settings/sources_screen.dart';
import '../../features/settings/theme_screen.dart';
import '../../features/tasbih/tasbih_screen.dart';
import '../widgets/siraj_bottom_nav.dart';

abstract final class Routes {
  static const home = '/home';
  static const quran = '/quran';
  static String surah(int n, {int? ayah}) => '/quran/surah/$n${ayah != null ? '?ayah=$ayah' : ''}';
  static const prayer = '/gebet';
  static const prayerLocation = '/gebet/location';
  static const prayerSettings = '/gebet/settings';
  static const qibla = '/gebet/qibla';
  static const learn = '/lernen';
  static const tasbih = '/lernen/tasbih';
  static const profile = '/profil';
  static const theme = '/profil/theme';
  static const language = '/profil/language';
  static const dashboard = '/profil/dashboard';
  static const privacy = '/profil/privacy';
  static const sources = '/profil/sources';
}

final _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: Routes.home,
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => SirajShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.quran,
              builder: (_, _) => const QuranScreen(),
              routes: [
                GoRoute(
                  path: 'surah/:n',
                  parentNavigatorKey: _rootKey,
                  builder: (_, s) {
                    final n = int.tryParse(s.pathParameters['n'] ?? '') ?? 1;
                    final ayah = int.tryParse(s.uri.queryParameters['ayah'] ?? '');
                    return SurahReaderScreen(surah: n.clamp(1, 114), initialAyah: ayah);
                  },
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.prayer,
              builder: (_, _) => const PrayerScreen(),
              routes: [
                GoRoute(path: 'location', builder: (_, _) => const LocationScreen()),
                GoRoute(path: 'settings', builder: (_, _) => const PrayerSettingsScreen()),
                GoRoute(path: 'qibla', builder: (_, _) => const QiblaScreen()),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.learn,
              builder: (_, _) => const LearnScreen(),
              routes: [
                GoRoute(path: 'tasbih', builder: (_, _) => const TasbihScreen()),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.profile,
              builder: (_, _) => const ProfileScreen(),
              routes: [
                GoRoute(path: 'theme', builder: (_, _) => const ThemeScreen()),
                GoRoute(path: 'language', builder: (_, _) => const LanguageScreen()),
                GoRoute(path: 'dashboard', builder: (_, _) => const DashboardSettingsScreen()),
                GoRoute(path: 'privacy', builder: (_, _) => const PrivacyScreen()),
                GoRoute(path: 'sources', builder: (_, _) => const SourcesScreen()),
              ],
            ),
          ]),
        ],
      ),
    ],
  );
});
