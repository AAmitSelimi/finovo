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
import '../../core/widgets/siraj_art.dart';
import '../../core/widgets/siraj_logo.dart';
import '../calendar/hijri.dart';
import '../pro/pro_entitlement.dart';
import '../prayer/data/prayer_providers.dart';
import '../prayer/domain/prayer_models.dart';
import '../prayer/presentation/prayer_labels.dart';
import '../profile/profile_providers.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';
import 'ayah_share.dart';

/// Home dashboard. Layout follows the three SIRAJ design references
/// (design/references): NATURAL, NIGHT and HERITAGE share data and actions,
/// only composition, colours and illustrations differ.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final sections = ref.watch(dashboardProvider);
    const gap = SizedBox(height: SirajSpace.m);
    final showQuran = sections.contains(DashboardSection.quranProgress);
    final showDate = sections.contains(DashboardSection.date);

    final Widget? middle = switch (t.id) {
      SirajThemeId.natural when showQuran || showDate => IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (showQuran) const Expanded(flex: 3, child: _QuranProgressCard()),
            if (showQuran && showDate) const SizedBox(width: SirajSpace.m),
            if (showDate) const Expanded(flex: 2, child: _DateCard()),
          ],
        ),
      ),
      SirajThemeId.night when showQuran => const IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: _QuranProgressCard()),
            SizedBox(width: SirajSpace.m),
            Expanded(child: _DuasCard()),
          ],
        ),
      ),
      SirajThemeId.heritage when showQuran => const _QuranProgressCard(),
      _ => null,
    };

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: SirajBackground(
        child: SafeArea(
          bottom: false,
          child: LayoutBuilder(
            builder: (context, c) {
              final wide = c.maxWidth >= 720;
              final content = <Widget>[
                _Header(showDate: showDate && t.id != SirajThemeId.natural),
                if (sections.contains(DashboardSection.prayer)) ...[const _PrayerCard(), gap],
                if (t.id == SirajThemeId.night) ...[
                  if (sections.contains(DashboardSection.ayah)) ...[const _AyahOfTheDayCard(), gap],
                  if (middle != null) ...[middle, gap],
                ] else ...[
                  if (middle != null) ...[middle, gap],
                  if (sections.contains(DashboardSection.ayah)) ...[const _AyahOfTheDayCard(), gap],
                ],
                if (sections.contains(DashboardSection.shortcuts)) const _HomeTiles(),
              ];
              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: wide ? 760 : double.infinity),
                  child: ListView(padding: const EdgeInsets.fromLTRB(SirajSpace.page, 0, SirajSpace.page, 120), children: content),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- header

class _Header extends ConsumerWidget {
  const _Header({required this.showDate});
  final bool showDate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final name = ref.watch(profileNameProvider);
    final isPro = ref.watch(isProProvider);
    final lang = context.langCode;
    final width = MediaQuery.sizeOf(context).width.clamp(320.0, 760.0);

    Widget roundButton(IconData icon, String tooltip, VoidCallback onTap) {
      final decorated = t.id != SirajThemeId.natural;
      return Padding(
        padding: const EdgeInsetsDirectional.only(start: SirajSpace.s),
        child: Material(
          color: !decorated
              ? Colors.transparent
              : t.glass
              ? Colors.white.withValues(alpha: 0.08)
              : t.surface.withValues(alpha: 0.92),
          shape: CircleBorder(side: t.glass ? BorderSide(color: t.border) : BorderSide.none),
          elevation: t.glass || !decorated ? 0 : 2,
          shadowColor: t.shadow,
          child: IconButton(
            tooltip: tooltip,
            onPressed: onTap,
            icon: Icon(icon, color: t.glass ? t.textPrimary : t.primary.withValues(alpha: 0.95)),
          ),
        ),
      );
    }

    final greetingStyle = switch (t.id) {
      SirajThemeId.heritage => tt.titleLarge?.copyWith(fontFamily: SirajFonts.body, fontWeight: FontWeight.w800, color: t.primary),
      _ => tt.titleLarge?.copyWith(fontFamily: SirajFonts.body, fontWeight: FontWeight.w800),
    };

    final greeting = switch (t.id) {
      SirajThemeId.night => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(name.isEmpty ? l.greeting : '${l.greeting},', style: tt.titleLarge?.copyWith(fontFamily: SirajFonts.display)),
          if (name.isNotEmpty) Text(name, style: tt.headlineLarge?.copyWith(fontFamily: SirajFonts.display)),
          const SizedBox(height: 6),
          Container(
            width: 48,
            height: 3,
            decoration: BoxDecoration(color: t.primary, borderRadius: BorderRadius.circular(2)),
          ),
        ],
      ),
      _ => ConstrainedBox(
        constraints: BoxConstraints(maxWidth: width * 0.68),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (t.id == SirajThemeId.heritage) ...[
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Icon(Icons.person, color: t.gold, size: 24),
              ),
              const SizedBox(width: SirajSpace.s),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name.isEmpty ? l.greeting : l.greetingWithName(name), style: greetingStyle),
                  const SizedBox(height: 2),
                  Text(l.greetingSubtitle, style: tt.bodyMedium?.copyWith(color: t.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    };

    final sceneWidth = width * 0.54;
    // The column below sizes the header; the scene fills its height on the right.
    return Padding(
      padding: const EdgeInsets.only(bottom: SirajSpace.s),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Illustrated scene, right side (mirrors in RTL).
          PositionedDirectional(
            end: -SirajSpace.page,
            top: t.id == SirajThemeId.natural ? 14 : 0,
            bottom: 0,
            width: sceneWidth,
            // Soft fade towards the text side so the greeting stays readable.
            child: ShaderMask(
              blendMode: BlendMode.dstIn,
              shaderCallback: (r) => LinearGradient(
                begin: AlignmentDirectional.centerStart.resolve(Directionality.of(context)),
                end: AlignmentDirectional.centerEnd.resolve(Directionality.of(context)),
                colors: const [Color(0x00000000), Color(0xFF000000)],
                stops: [0, t.id == SirajThemeId.heritage ? 0.42 : 0.18],
              ).createShader(r),
              child: const SirajArt(ArtSlot.header, alignment: Alignment.bottomCenter),
            ),
          ),
          if (t.id == SirajThemeId.heritage)
            const PositionedDirectional(
              start: -SirajSpace.page,
              top: 36,
              width: 78,
              height: 66,
              child: SirajArt(ArtSlot.branch, opacity: 0.85),
            ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: SirajSpace.s),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: ConstrainedBox(
                        // Keeps the logo left of the illustrated scene, as in the design references.
                        constraints: BoxConstraints(maxWidth: width - sceneWidth - SirajSpace.page + 8),
                        // Tapping the logo opens SIRAJ Pro.
                        child: Semantics(
                          button: true,
                          label: l.proTitle,
                          child: InkWell(
                            key: const ValueKey('homeLogo'),
                            borderRadius: BorderRadius.circular(SirajRadius.m),
                            onTap: () => context.push(Routes.pro),
                            child: t.id == SirajThemeId.heritage
                                ? Padding(
                                    padding: const EdgeInsetsDirectional.only(start: 52),
                                    child: SirajLogo(height: 46, slogan: l.appSlogan, vertical: true, pro: isPro),
                                  )
                                : SirajLogo(height: 58, slogan: l.appSlogan, pro: isPro),
                          ),
                        ),
                      ),
                    ),
                  ),
                  roundButton(isPro ? Icons.workspace_premium : Icons.workspace_premium_outlined, l.proTitle, () => context.push(Routes.pro)),
                  roundButton(Icons.notifications_none_rounded, l.notificationsTitle, () => context.push(Routes.notifications)),
                  roundButton(Icons.settings_outlined, l.settings, () => context.go(Routes.profile)),
                ],
              ),
              SizedBox(height: t.id == SirajThemeId.heritage ? SirajSpace.s : SirajSpace.l),
              greeting,
              if (showDate) ...[
                const SizedBox(height: 6),
                Builder(
                  builder: (context) {
                    final today = ref.watch(todayProvider);
                    final hijri = ref.watch(todayHijriProvider);
                    return Text(
                      '${formatHijri(hijri, lang)} · ${DateFormat.yMMMMd(lang).format(today)}',
                      style: tt.labelMedium?.copyWith(color: t.textSecondary),
                    );
                  },
                ),
              ],
              const SizedBox(height: SirajSpace.s),
            ],
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- next prayer

IconData _prayerIcon(PrayerName p) => switch (p) {
  PrayerName.fajr => Icons.wb_twilight,
  PrayerName.sunrise => Icons.wb_sunny_outlined,
  PrayerName.dhuhr => Icons.wb_sunny_outlined,
  PrayerName.asr => Icons.light_mode_outlined,
  PrayerName.maghrib => Icons.wb_twilight,
  PrayerName.isha => Icons.nightlight_outlined,
};

class _PrayerCard extends ConsumerWidget {
  const _PrayerCard();

  static bool _sameDay(DateTime a, DateTime b) => a.year == b.year && a.month == b.month && a.day == b.day;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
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
                  Text(l.setLocationTitle, style: tt.titleMedium),
                  const SizedBox(height: 2),
                  Text(l.setLocationBody, style: tt.bodySmall),
                ],
              ),
            ),
            const CircleChevron(),
          ],
        ),
      );
    }

    final name = prayerLabel(context, next.prayer);
    final time = formatTime(context, next.time);
    final strip = _TimeStrip(times: times, active: _sameDay(times.date, next.time) ? next.prayer : null);
    final semantic = '${l.nextPrayer}: $name $time';
    final chevronIcon = Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right;

    switch (t.id) {
      case SirajThemeId.natural:
        return SirajCard(
          onTap: () => context.go(Routes.prayer),
          padding: EdgeInsets.zero,
          clip: true,
          semanticLabel: semantic,
          child: Column(
            children: [
              SizedBox(
                height: 150,
                child: Stack(
                  children: [
                    PositionedDirectional(
                      start: 0,
                      top: 0,
                      bottom: 0,
                      width: MediaQuery.sizeOf(context).width * 0.38,
                      child: const SirajArt(ArtSlot.prayer, alignment: Alignment.center),
                    ),
                    Padding(
                      padding: EdgeInsetsDirectional.only(
                        start: MediaQuery.sizeOf(context).width * 0.38 + 4,
                        end: SirajSpace.s,
                        top: SirajSpace.l,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.mosque_outlined, size: 18, color: t.primary),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  l.nextPrayer,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: tt.titleSmall?.copyWith(color: t.textPrimary),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: AlignmentDirectional.centerStart,
                                  child: Text(name, style: tt.displaySmall?.copyWith(fontWeight: FontWeight.w700)),
                                ),
                              ),
                              Text(
                                time,
                                style: tt.headlineLarge?.copyWith(
                                  color: t.accent,
                                  fontFamily: SirajFonts.display,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Icon(chevronIcon, color: t.textSecondary, size: 20),
                            ],
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(color: t.surfaceAlt, borderRadius: BorderRadius.circular(SirajRadius.pill)),
                            child: _Countdown(target: next.time, color: t.textPrimary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(SirajSpace.s, 0, SirajSpace.s, SirajSpace.s),
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: t.surface,
                    borderRadius: BorderRadius.circular(SirajRadius.m),
                    border: Border.all(color: t.border),
                    boxShadow: [BoxShadow(color: t.shadow, blurRadius: 12, offset: const Offset(0, 4))],
                  ),
                  child: strip,
                ),
              ),
            ],
          ),
        );

      case SirajThemeId.night:
        return SirajCard(
          onTap: () => context.go(Routes.prayer),
          semanticLabel: semantic,
          padding: const EdgeInsets.fromLTRB(SirajSpace.l, SirajSpace.l, SirajSpace.l, SirajSpace.m),
          child: Column(
            children: [
              IntrinsicHeight(
                child: Row(
                  children: [
                    Icon(Icons.mosque, size: 38, color: t.primary),
                    const SizedBox(width: SirajSpace.m),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l.nextPrayer,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: tt.labelMedium?.copyWith(color: t.textSecondary),
                          ),
                          Text(name, style: tt.headlineMedium?.copyWith(fontFamily: SirajFonts.display)),
                          _Countdown(target: next.time, color: t.textSecondary),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Icon(Icons.place_outlined, size: 14, color: t.primary),
                              const SizedBox(width: 2),
                              Flexible(
                                child: Text(loc.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: tt.labelSmall),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Text(
                      time,
                      style: tt.displaySmall?.copyWith(color: t.accent, fontFamily: SirajFonts.display),
                    ),
                    VerticalDivider(color: t.border, width: SirajSpace.l),
                    Icon(chevronIcon, color: t.textSecondary),
                  ],
                ),
              ),
              Divider(color: t.border, height: SirajSpace.xl),
              strip,
            ],
          ),
        );

      case SirajThemeId.heritage:
        return SirajCard(
          onTap: () => context.go(Routes.prayer),
          color: t.heroBackground,
          padding: EdgeInsets.zero,
          clip: true,
          semanticLabel: semantic,
          child: Stack(
            children: [
              Positioned.fill(child: GeometricPattern(opacity: 0.12, color: t.heroMuted, cell: 38)),
              const PositionedDirectional(
                end: 50,
                top: 0,
                height: 132,
                width: 82,
                child: SirajArt(ArtSlot.prayer, alignment: Alignment(0.2, 0)),
              ),
              Column(
                children: [
                  SizedBox(
                    height: 132,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: SirajSpace.l),
                      child: Row(
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: t.gold, width: 1.5),
                            ),
                            child: Icon(Icons.mosque_outlined, color: t.heroChip, size: 32),
                          ),
                          const SizedBox(width: SirajSpace.m),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(l.nextPrayer, maxLines: 1, style: tt.titleSmall?.copyWith(color: t.heroMuted)),
                                Text(
                                  name,
                                  style: tt.displaySmall?.copyWith(
                                    color: t.heroForeground,
                                    fontFamily: SirajFonts.display,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                _Countdown(target: next.time, color: t.heroForeground),
                              ],
                            ),
                          ),
                          const SizedBox(width: 78),
                          Container(
                            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.18)),
                            padding: const EdgeInsets.all(6),
                            child: Icon(chevronIcon, color: t.heroForeground),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.fromLTRB(SirajSpace.s, 0, SirajSpace.s, SirajSpace.s),
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(SirajRadius.m),
                      border: Border.all(color: t.heroMuted.withValues(alpha: 0.25)),
                    ),
                    child: strip,
                  ),
                ],
              ),
            ],
          ),
        );
    }
  }
}

class _TimeStrip extends StatelessWidget {
  const _TimeStrip({required this.times, required this.active});
  final DayPrayerTimes times;
  final PrayerName? active;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final divider = t.id == SirajThemeId.natural ? t.border : (t.glass ? t.border : t.heroMuted.withValues(alpha: 0.3));
    final cells = <Widget>[];
    for (final (i, p) in fardPrayers.indexed) {
      if (i > 0) {
        final adjacentActive = p == active || fardPrayers[i - 1] == active;
        cells.add(Container(width: 1, height: 36, color: adjacentActive ? Colors.transparent : divider));
      }
      cells.add(
        Expanded(
          child: _TimeCell(prayer: p, time: times[p], active: p == active),
        ),
      );
    }
    return Row(children: cells);
  }
}

class _TimeCell extends StatelessWidget {
  const _TimeCell({required this.prayer, required this.time, required this.active});
  final PrayerName prayer;
  final DateTime time;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final natural = t.id == SirajThemeId.natural;
    final idle = natural ? t.textPrimary : t.heroForeground;
    final fg = active ? t.heroChipText : idle;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: active && !natural ? t.heroChip : null,
        gradient: active && natural
            ? LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [t.heroChip.withValues(alpha: 0.85), t.accent],
              )
            : null,
        borderRadius: BorderRadius.circular(SirajRadius.s),
      ),
      child: Column(
        children: [
          if (natural) ...[
            Icon(_prayerIcon(prayer), size: 20, color: active ? fg : t.accent.withValues(alpha: 0.8)),
            const SizedBox(height: 2),
          ],
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              prayerLabel(context, prayer),
              maxLines: 1,
              style: tt.labelLarge?.copyWith(color: active ? fg : (natural ? t.textPrimary : t.heroMuted), fontWeight: FontWeight.w600),
            ),
          ),
          const SizedBox(height: 2),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              formatTime(context, time),
              style: tt.titleMedium?.copyWith(color: fg, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _Countdown extends ConsumerWidget {
  const _Countdown({required this.target, required this.color});
  final DateTime target;
  final Color color;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(secondTickerProvider).value ?? ref.watch(clockProvider)();
    final d = target.difference(now);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.schedule, size: 15, color: color),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            context.l10n.inDuration(formatCountdown(context, d.isNegative ? Duration.zero : d)),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: color),
          ),
        ),
      ],
    );
  }
}

// ---------------------------------------------------------------- Quran progress, date, duas

class _QuranProgressCard extends ConsumerWidget {
  const _QuranProgressCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final state = ref.watch(quranUserProvider);
    final meta = ref.watch(quranMetaProvider).value;
    final last = state.lastRead;
    final valid = meta != null && last != null && meta.isValid(last);
    final page = valid ? meta.pageOf(last) : 0;
    final progress = page / QuranMeta.totalPages;
    final percent = '${(progress * 100).round()} %';
    final surah = valid ? meta.surah(last.surah) : null;
    void open() => last != null ? context.push(Routes.surah(last.surah, ayah: last.ayah)) : context.go(Routes.quran);

    switch (t.id) {
      case SirajThemeId.natural:
        return SirajCard(
          onTap: open,
          padding: EdgeInsets.zero,
          clip: true,
          semanticLabel: '${l.quranProgress} $percent',
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(
                width: 92,
                child: SirajArt(ArtSlot.quran, alignment: Alignment.bottomCenter, fit: BoxFit.fitWidth),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(2, SirajSpace.m, SirajSpace.s, SirajSpace.m),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l.quranName,
                              style: tt.titleMedium?.copyWith(fontFamily: SirajFonts.display, fontWeight: FontWeight.w700),
                            ),
                          ),
                          Icon(
                            Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right,
                            size: 20,
                            color: t.textSecondary,
                          ),
                        ],
                      ),
                      Text(l.readingProgress, style: tt.labelMedium?.copyWith(color: t.accent)),
                      Text(percent, style: tt.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      SirajProgressBar(value: progress),
                      const SizedBox(height: 4),
                      Text(
                        surah == null ? l.quranNotStarted : '${surah.number} – ${surah.transliteration}',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: tt.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );

      case SirajThemeId.night:
        final juz = valid ? meta.juzOf(last) : 0;
        return SirajCard(
          onTap: open,
          padding: EdgeInsets.zero,
          clip: true,
          semanticLabel: '${l.quranProgress} $percent',
          child: Padding(
            padding: const EdgeInsets.all(SirajSpace.m),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(width: 62, height: 46, child: SirajArt(ArtSlot.quran)),
                    const SizedBox(width: SirajSpace.s),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(l.quranName, style: tt.titleLarge?.copyWith(fontFamily: SirajFonts.display)),
                          Text(l.yourReadingProgress, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
                        ],
                      ),
                    ),
                  ],
                ),
                const Spacer(),
                const SizedBox(height: SirajSpace.s),
                Row(
                  children: [
                    Expanded(child: Text(valid ? l.juzOfTotal(juz) : l.quranNotStarted, maxLines: 2, style: tt.labelMedium)),
                    Text(percent, style: tt.labelMedium),
                  ],
                ),
                const SizedBox(height: 4),
                SirajProgressBar(value: progress),
              ],
            ),
          ),
        );

      case SirajThemeId.heritage:
        return SirajCard(
          onTap: open,
          padding: EdgeInsets.zero,
          clip: true,
          semanticLabel: '${l.quranProgress} $percent',
          child: SizedBox(
            height: 128,
            child: Row(
              children: [
                const SizedBox(width: 132, child: SirajArt(ArtSlot.quran, alignment: Alignment.centerLeft)),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: SirajSpace.s, vertical: SirajSpace.m),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.menu_book_outlined, size: 20, color: t.textPrimary),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                l.quranProgress,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: tt.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 2),
                        Text(
                          surah == null ? l.quranNotStarted : surah.transliteration,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: tt.titleSmall,
                        ),
                        if (valid) Text(l.pageOfTotal(page, QuranMeta.totalPages), style: tt.bodySmall),
                        const SizedBox(height: SirajSpace.s),
                        Row(
                          children: [
                            Expanded(child: SirajProgressBar(value: progress)),
                            const SizedBox(width: SirajSpace.s),
                            Text(percent, style: tt.labelLarge),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: SirajSpace.m),
                  child: Container(
                    decoration: BoxDecoration(shape: BoxShape.circle, color: t.primary.withValues(alpha: 0.85)),
                    padding: const EdgeInsets.all(6),
                    child: Icon(
                      Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right,
                      color: t.onPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
    }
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
    final tt = Theme.of(context).textTheme;
    return SirajCard(
      onTap: () => context.push(Routes.calendar),
      padding: EdgeInsets.zero,
      clip: true,
      child: Stack(
        children: [
          PositionedDirectional(
            end: -10,
            top: -10,
            width: 70,
            height: 70,
            child: GeometricPattern(opacity: 0.35, cell: 34, color: t.pattern),
          ),
          Padding(
            padding: const EdgeInsets.all(SirajSpace.m),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.calendar_month_outlined, size: 20, color: t.primary),
                    const SizedBox(width: 6),
                    Expanded(child: Text(l.today, style: tt.titleSmall)),
                  ],
                ),
                const SizedBox(height: SirajSpace.s),
                Text(
                  formatHijri(hijri, lang),
                  style: tt.titleMedium?.copyWith(color: t.primary, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(DateFormat.yMMMMd(lang).format(today), style: tt.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _DuasCard extends StatelessWidget {
  const _DuasCard();

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    return SirajCard(
      onTap: () => context.go(Routes.duas),
      padding: EdgeInsets.zero,
      clip: true,
      child: Stack(
        children: [
          const PositionedDirectional(start: 0, top: 6, width: 72, height: 76, child: SirajArt(ArtSlot.duas)),
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(76, SirajSpace.m, SirajSpace.m, SirajSpace.m),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.duasTitle, style: tt.titleLarge?.copyWith(fontFamily: SirajFonts.display)),
                const SizedBox(height: 2),
                Text(l.duasSubtitle, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
                const Spacer(),
                Align(
                  alignment: AlignmentDirectional.bottomEnd,
                  child: Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: t.primarySoft,
                      border: Border.all(color: t.border),
                    ),
                    padding: const EdgeInsets.all(4),
                    child: Icon(
                      Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right,
                      color: t.textPrimary,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- ayah of the day

class _Ornament extends StatelessWidget {
  const _Ornament();
  @override
  Widget build(BuildContext context) {
    final c = context.siraj.gold;
    Widget line() => Container(width: 40, height: 1, color: c);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        line(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 6),
          child: Transform.rotate(
            angle: 0.785,
            child: Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(border: Border.all(color: c)),
            ),
          ),
        ),
        line(),
      ],
    );
  }
}

class _AyahOfTheDayCard extends ConsumerWidget {
  const _AyahOfTheDayCard();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final ref0 = ayahOfTheDay(ref.watch(todayProvider));
    final meta = ref.watch(quranMetaProvider).value;
    final arabic = ref.watch(quranArabicProvider).value;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode);
    final translation = lang == null ? null : ref.watch(quranTranslationProvider(lang)).value;

    final title = Row(
      mainAxisAlignment: t.id == SirajThemeId.heritage ? MainAxisAlignment.start : MainAxisAlignment.center,
      children: [
        // Balances the share-button gap so centred titles stay centred.
        if (t.id != SirajThemeId.heritage) const SizedBox(width: 36),
        if (t.id == SirajThemeId.heritage)
          Text('❝', style: TextStyle(fontSize: 34, height: 1, color: t.accent))
        else
          Icon(Icons.menu_book_outlined, size: 20, color: t.id == SirajThemeId.night ? t.primary : t.textPrimary),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            l.ayahOfTheDay,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: t.id == SirajThemeId.heritage
                ? tt.titleMedium?.copyWith(color: t.accent, fontWeight: FontWeight.w800)
                : tt.titleSmall?.copyWith(fontFamily: t.id == SirajThemeId.night ? SirajFonts.display : null),
          ),
        ),
        // Room for the share button in the corner.
        const SizedBox(width: 36),
      ],
    );

    final body = <Widget>[
      title,
      const SizedBox(height: SirajSpace.s),
      if (arabic == null || meta == null)
        const Padding(padding: EdgeInsets.all(SirajSpace.l), child: CircularProgressIndicator())
      else ...[
        Text(
          arabic[ref0.surah - 1][ref0.ayah - 1],
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          style: quranTextStyle(
            t,
            arabic[ref0.surah - 1][ref0.ayah - 1].length > 90 ? 22 : 30,
          ).copyWith(color: t.id == SirajThemeId.heritage ? t.primary : null),
        ),
        if (t.id == SirajThemeId.natural) ...[const SizedBox(height: SirajSpace.s), const _Ornament()],
        if (translation != null) ...[
          const SizedBox(height: SirajSpace.s),
          Text(
            t.id == SirajThemeId.night ? '„${translation[ref0.surah - 1][ref0.ayah - 1]}“' : translation[ref0.surah - 1][ref0.ayah - 1],
            textAlign: TextAlign.center,
            style: tt.bodyLarge?.copyWith(fontFamily: SirajFonts.display, fontSize: 17),
          ),
        ],
        const SizedBox(height: SirajSpace.m),
        SirajChip(
          l.surahRef(meta.surah(ref0.surah).transliteration, ref0.surah, ref0.ayah),
          background: t.id == SirajThemeId.natural ? t.accentSoft : null,
        ),
      ],
    ];

    return SirajCard(
      onTap: () => context.push(Routes.surah(ref0.surah, ayah: ref0.ayah)),
      padding: EdgeInsets.zero,
      clip: true,
      child: Stack(
        children: [
          if (t.id == SirajThemeId.natural) ...[
            PositionedDirectional(
              start: -20,
              top: -20,
              width: 110,
              height: 90,
              child: GeometricPattern(opacity: 0.45, cell: 40, color: t.pattern),
            ),
            PositionedDirectional(
              end: -20,
              top: -20,
              width: 110,
              height: 90,
              child: GeometricPattern(opacity: 0.45, cell: 40, color: t.pattern),
            ),
          ],
          if (t.id == SirajThemeId.heritage) ...[
            Positioned.fill(child: GeometricPattern(opacity: 0.12, cell: 52, color: t.pattern)),
            const PositionedDirectional(end: 0, bottom: 0, width: 128, height: 144, child: SirajArt(ArtSlot.ayah, opacity: 0.4)),
          ],
          Padding(
            padding: const EdgeInsets.all(SirajSpace.l),
            child: t.id == SirajThemeId.night
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(width: 70, height: 150, child: SirajArt(ArtSlot.ayah, fit: BoxFit.contain)),
                      const SizedBox(width: SirajSpace.s),
                      Expanded(child: Column(children: body)),
                    ],
                  )
                : Column(children: body),
          ),
          PositionedDirectional(
            top: 2,
            end: 2,
            child: IconButton(
              tooltip: l.shareAyah,
              onPressed: arabic == null || meta == null ? null : () => showAyahShareSheet(context, ref0),
              icon: Icon(Icons.share_outlined, size: 20, color: t.id == SirajThemeId.heritage ? t.accent : t.textSecondary),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------- tiles

class _HomeTiles extends StatelessWidget {
  const _HomeTiles();

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final l = context.l10n;
    final tiles = switch (t.id) {
      SirajThemeId.natural => [
        (Icons.volunteer_activism_outlined, l.duasTitle, Routes.duas),
        (Icons.blur_circular, l.shortcutTasbih, Routes.tasbih),
        (Icons.menu_book_rounded, l.moduleLearnPrayer, Routes.lesson('salah_steps')),
        (Icons.mosque_outlined, l.moduleIslamBasics, Routes.learn),
      ],
      SirajThemeId.night => [
        (Icons.chrome_reader_mode_outlined, l.shortcutQuran, Routes.quran),
        (Icons.self_improvement, l.moduleLearnPrayer, Routes.lesson('salah_steps')),
        (Icons.explore_outlined, l.shortcutQibla, Routes.qibla),
        (Icons.calendar_month_outlined, l.islamicCalendar, Routes.calendar),
      ],
      SirajThemeId.heritage => [
        (Icons.volunteer_activism_outlined, l.duasTitle, Routes.duas),
        (Icons.blur_circular, l.shortcutTasbih, Routes.tasbih),
        (Icons.menu_book_rounded, l.moduleLearnPrayer, Routes.lesson('salah_steps')),
        (Icons.water_drop_outlined, l.moduleWudu, Routes.lesson('wudu')),
      ],
    };
    return Row(
      children: [
        for (final (i, (icon, label, route)) in tiles.indexed) ...[
          if (i > 0) const SizedBox(width: SirajSpace.s),
          Expanded(
            child: SizedBox(
              height: 118,
              child: _Tile(icon: icon, label: label, index: i, onTap: () => context.push(route)),
            ),
          ),
        ],
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.icon, required this.label, required this.index, required this.onTap});
  final IconData icon;
  final String label;
  final int index;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final bg = t.tileBackgrounds[index];
    final fg = t.tileForegrounds[index];
    final natural = t.id == SirajThemeId.natural;
    final labelColor = natural ? t.textPrimary : fg;
    return Semantics(
      button: true,
      label: label,
      child: Material(
        color: bg,
        borderRadius: BorderRadius.circular(SirajRadius.m),
        clipBehavior: Clip.antiAlias,
        elevation: t.glass ? 0 : 1.5,
        shadowColor: t.shadow,
        child: InkWell(
          onTap: onTap,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(SirajRadius.m),
              border: Border.all(color: t.glass ? t.border : Colors.white.withValues(alpha: natural ? 0.7 : 0.15)),
            ),
            padding: const EdgeInsets.fromLTRB(6, SirajSpace.m, 6, SirajSpace.s),
            child: Column(
              children: [
                Icon(icon, size: 34, color: fg),
                const SizedBox(height: 6),
                Expanded(
                  child: Center(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: (t.glass ? tt.labelLarge?.copyWith(fontFamily: SirajFonts.display, fontSize: 15) : tt.labelLarge)?.copyWith(
                        color: labelColor,
                        fontWeight: t.glass ? FontWeight.w500 : FontWeight.w800,
                        height: 1.15,
                      ),
                    ),
                  ),
                ),
                if (natural)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: Icon(
                      Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right,
                      size: 18,
                      color: fg,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
