import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/prayer/tracker/prayer_log_screen.dart';
import '../../features/hifz/hifz_screens.dart';
import '../../features/hifz/hifz_state.dart';
import '../../features/hifz/hifz_exam.dart';
import '../../features/quran/domain/quran_models.dart';
import '../../features/study/audio_studio.dart';
import '../../features/study/daily_challenge.dart';
import '../../features/study/journey.dart';
import '../../features/study/learning_plan.dart';
import '../../features/study/tafsir.dart';
import '../../features/study/topics.dart';
import '../../features/study/word_screens.dart';
import '../../features/ai/ai_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/kids/kids_screens.dart';
import '../../features/kids/kids_state.dart';
import '../../features/learn/dua_memo.dart';
import '../../features/learn/duas_screen.dart';
import '../../features/notifications/notification_settings_screen.dart';
import '../../features/learn/learn_screen.dart';
import '../../features/learn/lesson_screen.dart';
import '../../features/learn/prayer_guide.dart';
import '../../features/learn/library_screens.dart';
import '../../features/ramadan/ramadan_screen.dart';
import '../../features/ramadan/zakat_screen.dart';
import '../../features/prayer/presentation/location_screen.dart';
import '../../features/prayer/presentation/prayer_screen.dart';
import '../../features/prayer/presentation/prayer_settings_screen.dart';
import '../../features/prayer/presentation/qibla_screen.dart';
import '../../features/account/account_screen.dart';
import '../../features/calendar/calendar_screen.dart';
import '../../features/pro/audio_hifz.dart';
import '../../features/pro/hifz_map.dart';
import '../../features/pro/hifz_planner.dart';
import '../../features/pro/learning_stats.dart';
import '../../features/pro/memory_palace.dart';
import '../../features/pro/mutashabihat_trainer.dart';
import '../../features/pro/page_memory.dart';
import '../../features/pro/pro_screen.dart';
import '../../features/pro/root_network.dart';
import '../../features/pro/time_capsule.dart';
import '../../features/pro/weekly_verse.dart';
import '../../features/pro/word_coverage.dart';
import '../../features/profile/profile_screen.dart';
import '../../features/quran/presentation/quran_screen.dart';
import '../../features/quran/presentation/surah_reader_screen.dart';
import '../../features/settings/dashboard_settings_screen.dart';
import '../../features/settings/language_screen.dart';
import '../../features/settings/privacy_screen.dart';
import '../../features/personal/habits.dart';
import '../../features/personal/personal_screens.dart';
import '../../features/quran/khatm/khatm_screen.dart';
import '../../features/settings/sources_screen.dart';
import '../../features/settings/theme_screen.dart';
import '../../features/tasbih/tasbih_screen.dart';
import '../widgets/siraj_bottom_nav.dart';

abstract final class Routes {
  static const home = '/home';
  static const quran = '/quran';
  static String surah(int n, {int? ayah}) => '/quran/surah/$n${ayah != null ? '?ayah=$ayah' : ''}';
  static const hifz = '/quran/hifz';
  static const hifzReview = '/quran/hifz/review';
  static String hifzReviewGroup(String group) => '/quran/hifz/review?g=$group';
  static const hifzTest = '/quran/hifz/test';
  static const khatm = '/quran/khatm';
  static const hifzExam = '/quran/hifz/exam';
  static String tafsir(int s, int a) => '/quran/tafsir/$s/$a';
  static String ayahWords(int s, int a) => '/quran/words/$s/$a';
  static const journeys = '/quran/journeys';
  static String journey(int s) => '/quran/journeys/$s';
  static String journeySection(int s, int i) => '/quran/journeys/$s/$i';
  static String audioStudio(int s, [int a = 1]) => '/quran/studio?s=$s&a=$a';
  static const words = '/lernen/woerter';
  static String word(int id) => '/lernen/woerter/$id';
  static const wordReview = '/lernen/woerter/review';
  static const wordQuiz = '/lernen/woerter/quiz';
  static String root(int i) => '/lernen/wurzel/$i';
  static const topics = '/lernen/themen';
  static String topic(String id) => '/lernen/themen/$id';
  static const challenge = '/lernen/challenge';
  static const studyPlan = '/lernen/plan';
  static const learningStats = '/lernen/statistik';
  static const prayer = '/gebet';
  static const prayerLocation = '/gebet/location';
  static const prayerSettings = '/gebet/settings';
  static const qibla = '/gebet/qibla';
  static const notifications = '/gebet/notifications';
  static const calendar = '/gebet/calendar';
  static const prayerLog = '/gebet/log';
  static const learn = '/lernen';
  static const tasbih = '/lernen/tasbih';
  static const duas = '/lernen/duas';
  static const duaMemo = '/lernen/dua-memo';
  static const habits = '/profil/habits';
  static String duaCategory(String id) => '/lernen/duas/$id';
  static String lesson(String id) => '/lernen/lesson/$id';
  static const prayerGuide = '/lernen/gebet-gefuehrt';
  static const nawawi = '/lernen/nawawi';
  static const prophets = '/lernen/prophets';
  static const ramadan = '/lernen/ramadan';
  static const zakat = '/lernen/zakat';
  static const ai = '/lernen/ai';
  static const kids = '/kinder';
  static const kidsAlphabet = '/kinder/alphabet';
  static const kidsSurahs = '/kinder/surahs';
  static String kidsSurah(int n) => '/kinder/surahs/$n';
  static const kidsDuas = '/kinder/duas';
  static const kidsProphets = '/kinder/prophets';
  static const kidsQuiz = '/kinder/quiz';
  static const kidsParents = '/kinder/parents';
  static const profile = '/profil';
  static const theme = '/profil/theme';
  static const language = '/profil/language';
  static const dashboard = '/profil/dashboard';
  static const privacy = '/profil/privacy';
  static const sources = '/profil/sources';
  static const account = '/profil/account';
  static const pro = '/home/pro';
  static const proPageMemory = '/home/pro/seiten';
  static const proMutashabihat = '/home/pro/verwechslung';
  static const proHeadset = '/home/pro/kopfhoerer';
  static const proRevisionAudio = '/home/pro/revision';
  static const proPalace = '/home/pro/palast';
  static const proWeekly = '/home/pro/wochenvers';
  static const proCapsule = '/home/pro/zeitkapsel';
  static const proRootNetwork = '/home/pro/wurzelnetz';
  static const proHifzMap = '/home/pro/hifzkarte';
  static const proPlanner = '/home/pro/planer';
  static const proCoverage = '/home/pro/wortschatz';
  static const journal = '/profil/journal';
  static const debts = '/profil/debts';
  static const sadaqah = '/profil/sadaqah';
}

final _rootKey = GlobalKey<NavigatorState>(debugLabel: 'root');

AyahRef _ayahParam(GoRouterState s) => AyahRef(
      (int.tryParse(s.pathParameters['s'] ?? '') ?? 1).clamp(1, 114),
      (int.tryParse(s.pathParameters['a'] ?? '') ?? 1).clamp(1, 286),
    );

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    navigatorKey: _rootKey,
    initialLocation: Routes.home,
    // Children's mode: while active, every route outside /kinder leads back.
    redirect: (context, state) {
      final kidsActive = ref.read(kidsProvider).active;
      final inKids = state.uri.path.startsWith(Routes.kids);
      if (kidsActive && !inKids) return Routes.kids;
      return null;
    },
    refreshListenable: _KidsListenable(ref),
    routes: [
      GoRoute(
        path: Routes.kids,
        parentNavigatorKey: _rootKey,
        builder: (_, _) => const KidsHomeScreen(),
        routes: [
          GoRoute(path: 'alphabet', builder: (_, _) => const AlphabetScreen()),
          GoRoute(
            path: 'surahs',
            builder: (_, _) => const KidsSurahsScreen(),
            routes: [
              GoRoute(path: ':n', builder: (_, s) => KidsSurahScreen(surah: (int.tryParse(s.pathParameters['n'] ?? '') ?? 1).clamp(1, 114))),
            ],
          ),
          GoRoute(path: 'duas', builder: (_, _) => const KidsDuasScreen()),
          GoRoute(path: 'prophets', builder: (_, _) => const ProphetsScreen()),
          GoRoute(path: 'quiz', builder: (_, _) => const KidsQuizScreen()),
          GoRoute(path: 'parents', builder: (_, _) => const ParentControlsScreen()),
        ],
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => SirajShell(shell: shell),
        branches: [
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.home,
              builder: (_, _) => const HomeScreen(),
              routes: [
                GoRoute(
                  path: 'pro',
                  builder: (_, _) => const ProScreen(),
                  routes: [
                    GoRoute(path: 'seiten', builder: (_, _) => const PageMemoryScreen()),
                    GoRoute(path: 'verwechslung', builder: (_, _) => const MutashabihatScreen()),
                    GoRoute(path: 'kopfhoerer', builder: (_, _) => const AudioHifzScreen(daily: false)),
                    GoRoute(path: 'revision', builder: (_, _) => const AudioHifzScreen(daily: true)),
                    GoRoute(path: 'palast', builder: (_, _) => const MemoryPalaceScreen()),
                    GoRoute(path: 'wochenvers', builder: (_, _) => const WeeklyVerseScreen()),
                    GoRoute(path: 'zeitkapsel', builder: (_, _) => const TimeCapsuleScreen()),
                    GoRoute(path: 'hifzkarte', builder: (_, _) => const HifzMapScreen()),
                    GoRoute(path: 'planer', builder: (_, _) => const HifzPlannerScreen()),
                    GoRoute(path: 'wortschatz', builder: (_, _) => const WordCoverageScreen()),
                    GoRoute(
                      path: 'wurzelnetz',
                      builder: (_, s) => RootNetworkScreen(initialRoot: int.tryParse(s.uri.queryParameters['r'] ?? '')),
                    ),
                  ],
                ),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.quran,
              builder: (_, _) => const QuranScreen(),
              routes: [
                GoRoute(
                  path: 'hifz',
                  builder: (_, _) => const HifzScreen(),
                  routes: [
                    GoRoute(path: 'review', builder: (_, s) => HifzReviewScreen(group: HifzGroup.values.asNameMap()[s.uri.queryParameters['g']])),
                    GoRoute(path: 'test', builder: (_, _) => const HifzTestScreen()),
                    GoRoute(path: 'exam', builder: (_, _) => const HifzExamScreen()),
                  ],
                ),
                GoRoute(path: 'khatm', builder: (_, _) => const KhatmScreen()),
                GoRoute(path: 'tafsir/:s/:a', builder: (_, s) => TafsirScreen(ayah: _ayahParam(s))),
                GoRoute(path: 'words/:s/:a', builder: (_, s) => AyahWordsScreen(ayah: _ayahParam(s))),
                GoRoute(
                  path: 'studio',
                  builder: (_, s) => AudioStudioScreen(
                    surah: (int.tryParse(s.uri.queryParameters['s'] ?? '') ?? 1).clamp(1, 114),
                    ayah: (int.tryParse(s.uri.queryParameters['a'] ?? '') ?? 1).clamp(1, 286),
                  ),
                ),
                GoRoute(
                  path: 'journeys',
                  builder: (_, _) => const JourneysScreen(),
                  routes: [
                    GoRoute(
                      path: ':n',
                      builder: (_, s) => JourneyScreen(surah: (int.tryParse(s.pathParameters['n'] ?? '') ?? 1).clamp(1, 114)),
                      routes: [
                        GoRoute(
                          path: ':i',
                          builder: (_, s) => JourneySectionScreen(
                            surah: (int.tryParse(s.pathParameters['n'] ?? '') ?? 1).clamp(1, 114),
                            index: int.tryParse(s.pathParameters['i'] ?? '') ?? 0,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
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
                GoRoute(path: 'notifications', builder: (_, _) => const NotificationSettingsScreen()),
                GoRoute(path: 'calendar', builder: (_, _) => const CalendarScreen()),
                GoRoute(path: 'log', builder: (_, _) => const PrayerLogScreen()),
              ],
            ),
          ]),
          StatefulShellBranch(routes: [
            GoRoute(
              path: Routes.learn,
              builder: (_, _) => const LearnScreen(),
              routes: [
                GoRoute(path: 'tasbih', builder: (_, _) => const TasbihScreen()),
                GoRoute(
                  path: 'duas',
                  builder: (_, _) => const DuasScreen(),
                  routes: [
                    GoRoute(path: ':cat', builder: (_, s) => DuaCategoryScreen(categoryId: s.pathParameters['cat'] ?? 'favorites')),
                  ],
                ),
                GoRoute(path: 'gebet-gefuehrt', builder: (_, _) => const PrayerGuideScreen()),
                GoRoute(path: 'lesson/:id', builder: (_, s) => LessonScreen(lessonId: s.pathParameters['id'] ?? '')),
                GoRoute(path: 'dua-memo', builder: (_, _) => const DuaMemoScreen()),
                GoRoute(
                  path: 'woerter',
                  builder: (_, _) => const WordStudyScreen(),
                  routes: [
                    GoRoute(path: 'review', builder: (_, _) => const WordReviewScreen()),
                    GoRoute(path: 'quiz', builder: (_, _) => const WordQuizScreen()),
                    GoRoute(path: ':id', builder: (_, s) => LemmaScreen(lemmaId: int.tryParse(s.pathParameters['id'] ?? '') ?? -1)),
                  ],
                ),
                GoRoute(path: 'wurzel/:i', builder: (_, s) => RootScreen(root: int.tryParse(s.pathParameters['i'] ?? '') ?? -1)),
                GoRoute(
                  path: 'themen',
                  builder: (_, _) => const TopicsScreen(),
                  routes: [GoRoute(path: ':id', builder: (_, s) => TopicScreen(topic: s.pathParameters['id'] ?? ''))],
                ),
                GoRoute(path: 'challenge', builder: (_, _) => const DailyChallengeScreen()),
                GoRoute(path: 'plan', builder: (_, _) => const StudyPlanScreen()),
                GoRoute(path: 'statistik', builder: (_, _) => const LearningStatsScreen()),
                GoRoute(path: 'nawawi', builder: (_, _) => const NawawiScreen()),
                GoRoute(path: 'prophets', builder: (_, _) => const ProphetsScreen()),
                GoRoute(path: 'ramadan', builder: (_, _) => const RamadanScreen()),
                GoRoute(path: 'zakat', builder: (_, _) => const ZakatScreen()),
                GoRoute(path: 'ai', builder: (_, _) => const AiScreen()),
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
                GoRoute(path: 'account', builder: (_, _) => const AccountScreen()),
                GoRoute(path: 'journal', builder: (_, _) => const JournalScreen()),
                GoRoute(path: 'debts', builder: (_, _) => const DebtsScreen()),
                GoRoute(path: 'sadaqah', builder: (_, _) => const SadaqahScreen()),
                GoRoute(path: 'habits', builder: (_, _) => const HabitsScreen()),
              ],
            ),
          ]),
        ],
      ),
    ],
  );
});

/// Re-evaluates the router redirect when children's mode toggles.
class _KidsListenable extends ChangeNotifier {
  _KidsListenable(Ref ref) {
    ref.listen(kidsProvider.select((k) => k.active), (_, _) => notifyListeners());
  }
}
