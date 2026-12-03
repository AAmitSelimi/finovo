import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../../core/widgets/decor.dart';
import '../../core/widgets/siraj_logo.dart';
import '../calendar/hijri.dart';
import '../prayer/data/prayer_providers.dart';
import '../prayer/domain/prayer_models.dart';
import '../prayer/presentation/prayer_labels.dart';
import '../profile/profile_providers.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sections = ref.watch(dashboardProvider);
    final gap = const SizedBox(height: SirajSpace.l);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SirajBackground(
        child: SafeArea(
          bottom: false,
          child: LayoutBuilder(builder: (context, c) {
            final wide = c.maxWidth >= 720;
            final content = <Widget>[
              const _Header(),
              gap,
              if (sections.contains(DashboardSection.prayer)) ...[const _PrayerCard(), gap],
              if (sections.contains(DashboardSection.quranProgress) ||
                  sections.contains(DashboardSection.date)) ...[
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      if (sections.contains(DashboardSection.quranProgress))
                        const Expanded(flex: 3, child: _QuranProgressCard()),
                      if (sections.contains(DashboardSection.quranProgress) &&
                          sections.contains(DashboardSection.date))
                        const SizedBox(width: SirajSpace.m),
                      if (sections.contains(DashboardSection.date))
                        const Expanded(flex: 2, child: _DateCard()),
                    ],
                  ),
                ),
                gap,
              ],
              if (sections.contains(DashboardSection.ayah)) ...[const _AyahOfTheDayCard(), gap],
              if (sections.contains(DashboardSection.shortcuts)) const _Shortcuts(),
            ];
            return Center(
              child: ConstrainedBox(
                constraints: BoxConstraints(maxWidth: wide ? 760 : double.infinity),
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(SirajSpace.page, SirajSpace.s, SirajSpace.page, 120),
                  children: content,
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final name = ref.watch(profileNameProvider);
    return SizedBox(
      height: 210,
      child: Stack(
        children: [
          PositionedDirectional(
            end: -SirajSpace.page,
            top: 50,
            width: 180,
            height: 108,
            child: Opacity(opacity: t.isDark ? 0.9 : 0.8, child: const MosqueSkyline()),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: SirajLogo(height: 58, slogan: l.appSlogan)),
                  IconButton.filledTonal(
                    tooltip: l.settings,
                    style: IconButton.styleFrom(backgroundColor: t.surface.withValues(alpha: t.glass ? 0.2 : 0.85)),
                    onPressed: () => context.go(Routes.profile),
                    icon: Icon(Icons.settings_outlined, color: t.textPrimary),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                name.isEmpty ? l.greeting : l.greetingWithName(name),
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 2),
              Text(l.greetingSubtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: t.textSecondary)),
              const SizedBox(height: SirajSpace.s),
            ],
          ),
        ],
      ),
    );
  }
}

class _PrayerCard extends ConsumerWidget {
  const _PrayerCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final loc = ref.watch(locationProvider);
    final times = ref.watch(todayPrayerTimesProvider);
    final next = ref.watch(nextPrayerProvider);
    if (loc == null || times == null || next == null) {
      return SirajCard(
        onTap: () => context.go(Routes.prayerLocation),
        child: Row(
          children: [
            Icon(Icons.location_on_outlined, color: t.primary, size: 32),
            const SizedBox(width: SirajSpace.m),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l.setLocationTitle, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 2),
                  Text(l.setLocationBody, style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
            const CircleChevron(),
          ],
        ),
      );
    }
    final onHero = t.heroForeground;
    final textTheme = Theme.of(context).textTheme;
    return SirajCard(
      onTap: () => context.go(Routes.prayer),
      color: t.heroBackground,
      padding: EdgeInsets.zero,
      clip: true,
      semanticLabel: '${l.nextPrayer}: ${prayerLabel(context, next.prayer)} ${formatTime(context, next.time)}',
      child: Stack(
        children: [
          if (t.id != SirajThemeId.natural)
            Positioned.fill(child: GeometricPattern(opacity: 0.18, color: t.heroMuted, cell: 38)),
          Padding(
            padding: const EdgeInsets.fromLTRB(SirajSpace.l, SirajSpace.l, SirajSpace.l, SirajSpace.m),
            child: Column(
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: t.id == SirajThemeId.natural ? t.gold : onHero.withValues(alpha: 0.5)),
                      ),
                      child: Icon(Icons.mosque_outlined, color: t.id == SirajThemeId.natural ? t.primary : onHero, size: 28),
                    ),
                    const SizedBox(width: SirajSpace.m),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.nextPrayer, style: textTheme.labelMedium?.copyWith(color: t.heroMuted)),
                          Text(prayerLabel(context, next.prayer),
                              style: textTheme.displaySmall?.copyWith(color: onHero)),
                          _Countdown(target: next.time),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          formatTime(context, next.time),
                          style: textTheme.displaySmall?.copyWith(
                            color: t.id == SirajThemeId.natural ? t.accent : onHero,
                            fontFamily: SirajFonts.display,
                          ),
                        ),
                        Row(mainAxisSize: MainAxisSize.min, children: [
                          Icon(Icons.place_outlined, size: 14, color: t.heroMuted),
                          const SizedBox(width: 2),
                          ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 110),
                            child: Text(loc.name, overflow: TextOverflow.ellipsis,
                                style: textTheme.labelMedium?.copyWith(color: t.heroMuted)),
                          ),
                        ]),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: SirajSpace.m),
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: t.id == SirajThemeId.natural ? t.surfaceAlt.withValues(alpha: 0.6) : Colors.black.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(SirajRadius.m),
                  ),
                  child: Row(
                    children: [
                      for (final p in fardPrayers)
                        Expanded(child: _TimeCell(prayer: p, time: times[p], active: p == next.prayer && _sameDay(times.date, next.time))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static bool _sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;
}

class _TimeCell extends StatelessWidget {
  const _TimeCell({required this.prayer, required this.time, required this.active});
  final PrayerName prayer;
  final DateTime time;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final fg = active ? t.heroChipText : t.heroForeground;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: active ? t.heroChip : Colors.transparent,
        borderRadius: BorderRadius.circular(SirajRadius.s),
      ),
      child: Column(
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(prayerLabel(context, prayer),
                maxLines: 1,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(color: active ? fg : t.heroMuted)),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(formatTime(context, time),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: fg)),
          ),
        ],
      ),
    );
  }
}

class _Countdown extends ConsumerWidget {
  const _Countdown({required this.target});
  final DateTime target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final now = ref.watch(secondTickerProvider).value ?? ref.watch(clockProvider)();
    final d = target.difference(now);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.schedule, size: 15, color: t.heroMuted),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            context.l10n.inDuration(formatCountdown(context, d.isNegative ? Duration.zero : d)),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: t.heroMuted),
          ),
        ),
      ],
    );
  }
}

class _QuranProgressCard extends ConsumerWidget {
  const _QuranProgressCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final state = ref.watch(quranUserProvider);
    final meta = ref.watch(quranMetaProvider).value;
    final last = state.lastRead;
    final page = (meta != null && last != null && meta.isValid(last)) ? meta.pageOf(last) : 0;
    final progress = page / QuranMeta.totalPages;
    final textTheme = Theme.of(context).textTheme;
    return SirajCard(
      onTap: () => last != null
          ? context.push(Routes.surah(last.surah, ayah: last.ayah))
          : context.go(Routes.quran),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(Icons.menu_book_outlined, size: 20, color: t.primary),
            const SizedBox(width: 6),
            Expanded(child: Text(l.quranProgress, style: textTheme.titleSmall)),
            const CircleChevron(),
          ]),
          const SizedBox(height: SirajSpace.s),
          if (last == null || meta == null)
            Text(l.quranNotStarted, style: textTheme.bodySmall)
          else ...[
            Text(meta.surah(last.surah).transliteration,
                maxLines: 1, overflow: TextOverflow.ellipsis, style: textTheme.titleMedium),
            Text(l.pageOfTotal(page, QuranMeta.totalPages), style: textTheme.bodySmall),
          ],
          const Spacer(),
          const SizedBox(height: SirajSpace.s),
          Row(children: [
            Expanded(child: SirajProgressBar(value: progress)),
            const SizedBox(width: SirajSpace.s),
            Text('${(progress * 100).round()} %', style: textTheme.labelMedium),
          ]),
        ],
      ),
    );
  }
}

class _DateCard extends ConsumerWidget {
  const _DateCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final today = ref.watch(todayProvider);
    final hijri = ref.watch(todayHijriProvider);
    final lang = context.langCode;
    final textTheme = Theme.of(context).textTheme;
    return SirajCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Icon(Icons.calendar_month_outlined, size: 20, color: t.primary),
            const SizedBox(width: 6),
            Expanded(child: Text(l.today, style: textTheme.titleSmall)),
          ]),
          const SizedBox(height: SirajSpace.s),
          Text(formatHijri(hijri, lang),
              style: textTheme.titleMedium?.copyWith(color: t.id == SirajThemeId.natural ? t.primary : t.textPrimary)),
          const SizedBox(height: 4),
          Text(DateFormat.yMMMMd(lang).format(today), style: textTheme.bodySmall),
        ],
      ),
    );
  }
}

class _AyahOfTheDayCard extends ConsumerWidget {
  const _AyahOfTheDayCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final ref0 = ayahOfTheDay(ref.watch(todayProvider));
    final meta = ref.watch(quranMetaProvider).value;
    final arabic = ref.watch(quranArabicProvider).value;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode);
    final translation = lang == null ? null : ref.watch(quranTranslationProvider(lang)).value;
    return SirajCard(
      onTap: () => context.push(Routes.surah(ref0.surah, ayah: ref0.ayah)),
      padding: EdgeInsets.zero,
      clip: true,
      child: Stack(
        children: [
          Positioned.fill(child: GeometricPattern(opacity: t.isDark ? 0.18 : 0.28, cell: 52)),
          Padding(
            padding: const EdgeInsets.all(SirajSpace.l),
            child: Column(
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(Icons.auto_stories_outlined, size: 20, color: t.primary),
                  const SizedBox(width: 6),
                  Text(l.ayahOfTheDay, style: textTheme.titleSmall),
                ]),
                const SizedBox(height: SirajSpace.s),
                if (arabic == null || meta == null)
                  const Padding(padding: EdgeInsets.all(SirajSpace.l), child: CircularProgressIndicator())
                else ...[
                  Text(
                    arabic[ref0.surah - 1][ref0.ayah - 1],
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: quranTextStyle(t, arabic[ref0.surah - 1][ref0.ayah - 1].length > 90 ? 22 : 28),
                  ),
                  if (translation != null) ...[
                    const SizedBox(height: SirajSpace.s),
                    Text(
                      translation[ref0.surah - 1][ref0.ayah - 1],
                      textAlign: TextAlign.center,
                      style: textTheme.bodyLarge?.copyWith(fontStyle: FontStyle.italic),
                    ),
                  ],
                  const SizedBox(height: SirajSpace.m),
                  SirajChip(l.surahRef(meta.surah(ref0.surah).transliteration, ref0.surah, ref0.ayah)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Shortcuts extends StatelessWidget {
  const _Shortcuts();

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final tiles = [
      ShortcutTile(icon: Icons.blur_circular, label: l.shortcutTasbih, variant: 0, onTap: () => context.go(Routes.tasbih)),
      ShortcutTile(icon: Icons.menu_book_rounded, label: l.shortcutQuran, variant: 1, onTap: () => context.go(Routes.quran)),
      ShortcutTile(icon: Icons.access_time_rounded, label: l.shortcutPrayerTimes, variant: 2, onTap: () => context.go(Routes.prayer)),
      ShortcutTile(icon: Icons.explore_outlined, label: l.shortcutQibla, variant: 3, onTap: () => context.go(Routes.qibla)),
    ];
    return Row(
      children: [
        for (var i = 0; i < tiles.length; i++) ...[
          if (i > 0) const SizedBox(width: SirajSpace.s),
          Expanded(child: SizedBox(height: 108, child: tiles[i])),
        ],
      ],
    );
  }
}
