import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import 'pro_billing.dart';
import 'pro_entitlement.dart';

/// Offers of SIRAJ Pro, loaded live from Google Play (never hard-coded).
final proOffersProvider = FutureProvider.autoDispose<List<ProOffer>?>((ref) async {
  final gateway = ref.watch(billingGatewayProvider);
  if (gateway == null) return null;
  if (!await gateway.isAvailable()) return null;
  return gateway.loadOffers();
});

/// One offer per base plan: a promotional offer Google Play says the user is
/// eligible for (trial, intro price) wins over the plain base plan.
List<ProOffer> offersPerBasePlan(List<ProOffer> all) {
  final byPlan = <String, ProOffer>{};
  for (final o in all) {
    final cur = byPlan[o.basePlanId];
    if (cur == null || (cur.offerId == null && o.offerId != null)) byPlan[o.basePlanId] = o;
  }
  int rank(ProOffer o) => switch (o.regular.billingPeriod) { 'P1M' => 0, 'P1Y' => 1, _ => 2 };
  return byPlan.values.toList()..sort((a, b) => rank(a).compareTo(rank(b)));
}

/// ISO 8601 period (P1M, P7D, P1Y, P2W) → (count, unit).
(int, String)? parsePeriod(String iso) {
  final m = RegExp(r'^P(\d+)([DWMY])$').firstMatch(iso);
  return m == null ? null : (int.parse(m[1]!), m[2]!);
}

String periodShort(AppLocalizations l, String iso) {
  final p = parsePeriod(iso);
  if (p == null) return iso;
  return switch (p.$2) {
    'D' => l.proUnitShortDay(p.$1),
    'W' => l.proUnitShortWeek(p.$1),
    'M' => l.proUnitShortMonth(p.$1),
    _ => l.proUnitShortYear(p.$1),
  };
}

String periodDuration(AppLocalizations l, String iso, int cycles) {
  final p = parsePeriod(iso);
  if (p == null) return iso;
  final n = p.$1 * (cycles < 1 ? 1 : cycles);
  return switch (p.$2) {
    'D' => l.proUnitDay(n),
    'W' => l.proUnitWeek(n),
    'M' => l.proUnitMonth(n),
    _ => l.proUnitYear(n),
  };
}

String planName(AppLocalizations l, String? basePlanId, String? period) => switch (period) {
      'P1M' => l.proPlanMonthly,
      'P1Y' => l.proPlanYearly,
      _ => switch (basePlanId) {
          'monthly' => l.proPlanMonthly,
          'yearly' => l.proPlanYearly,
          _ => l.proPlanOther(basePlanId ?? '–'),
        },
    };

/// Human-readable pricing lines of an offer, in Google Play's order.
List<String> offerLines(AppLocalizations l, ProOffer o) => [
      for (final p in o.phases)
        if (p.free)
          l.proFreeFor(periodDuration(l, p.billingPeriod, p.cycles))
        else if (!p.recurring)
          l.proIntroFor(p.formattedPrice, periodShort(l, p.billingPeriod), periodDuration(l, p.billingPeriod, p.cycles))
        else
          o.phases.length > 1 ? l.proThen(l.proPricePer(p.formattedPrice, periodShort(l, p.billingPeriod)))
              : l.proPricePer(p.formattedPrice, periodShort(l, p.billingPeriod)),
    ];

String proErrorText(AppLocalizations l, String? code) => switch (code) {
      'network' || 'play_unavailable' || 'http_500' || 'http_502' => l.proErrNetwork,
      'account_mismatch' => l.proErrOtherAccount,
      'sign_in_required' || 'not_authenticated' => l.proSignInNeeded,
      'store_unavailable' => l.proStoreUnavailable,
      'not_active' => l.proPhaseRestoredNone,
      _ => '${l.proPhaseFailed} ${l.proErrCode(code ?? '?')}',
    };

Future<void> openManageSubscriptions() => launchUrl(ProConfig.manageUri, mode: LaunchMode.externalApplication);

/// One entry of the Pro menu. Every Pro feature is listed here and only here,
/// so Pro features are not mixed into the free screens.
class ProFeature {
  const ProFeature({required this.icon, required this.title, required this.description, required this.route});
  final IconData icon;
  final String title;
  final String description;
  final String route;
}

List<ProFeature> proFeatures(AppLocalizations l) => [
      ProFeature(icon: Icons.auto_stories_outlined, title: l.pageMemTitle, description: l.pageMemShort, route: Routes.proPageMemory),
      ProFeature(icon: Icons.compare_arrows, title: l.mutaTitle, description: l.mutaShort, route: Routes.proMutashabihat),
      ProFeature(icon: Icons.grid_view_outlined, title: l.hifzMapTitle, description: l.hifzMapShort, route: Routes.proHifzMap),
      ProFeature(icon: Icons.event_note_outlined, title: l.plannerTitle, description: l.plannerShort, route: Routes.proPlanner),
      ProFeature(icon: Icons.headphones_outlined, title: l.headsetTitle, description: l.headsetShort, route: Routes.proHeadset),
      ProFeature(icon: Icons.playlist_play, title: l.revAudioTitle, description: l.revAudioShort, route: Routes.proRevisionAudio),
      ProFeature(icon: Icons.account_balance_outlined, title: l.palaceTitle, description: l.palaceShort, route: Routes.proPalace),
      ProFeature(icon: Icons.date_range_outlined, title: l.weeklyTitle, description: l.weeklyShort, route: Routes.proWeekly),
      ProFeature(icon: Icons.mark_email_unread_outlined, title: l.capsuleTitle, description: l.capsuleShort, route: Routes.proCapsule),
      ProFeature(icon: Icons.donut_large_outlined, title: l.coverageTitle, description: l.coverageShort, route: Routes.proCoverage),
      ProFeature(icon: Icons.hub_outlined, title: l.rootNetTitle, description: l.rootNetShort, route: Routes.proRootNetwork),
      ProFeature(icon: Icons.insights_outlined, title: l.statsTitle, description: l.proFeatureStats, route: Routes.learningStats),
    ];

class ProScreen extends ConsumerWidget {
  const ProScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final status = ref.watch(entitlementProvider);
    final isPro = ref.watch(isProProvider);
    final flow = ref.watch(purchaseFlowProvider);
    final gateway = ref.watch(billingGatewayProvider);
    final busy = const {PurchasePhase.purchasing, PurchasePhase.verifying, PurchasePhase.restoring}.contains(flow.phase);
    final canTransact = status.block == null && status.userId != null && gateway != null;

    return SirajPage(title: l.proTitle, showBack: true, children: [
      Text(l.proTagline, style: tt.bodyLarge),
      const SizedBox(height: SirajSpace.m),
      if (kProPreviewBuild)
        SirajCard(
          child: Row(children: [
            Icon(Icons.visibility_outlined, color: t.primary),
            const SizedBox(width: SirajSpace.m),
            Expanded(child: Text(l.proPreviewBuild, style: tt.bodyMedium)),
          ]),
        )
      else
        _StatusCard(status: status, isPro: isPro),
      if (!isPro && canTransact) ...[
        const SizedBox(height: SirajSpace.l),
        SectionHeader(l.proChoosePlan, icon: Icons.workspace_premium_outlined),
        const SizedBox(height: SirajSpace.s),
        _Offers(busy: busy),
      ],
      if (flow.phase != PurchasePhase.idle) ...[
        const SizedBox(height: SirajSpace.m),
        _FlowBanner(flow: flow),
      ],
      const SizedBox(height: SirajSpace.l),
      SectionHeader(l.proMenuTitle, icon: Icons.workspace_premium_outlined),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          for (final f in proFeatures(l))
            ListTile(
              leading: Icon(f.icon, color: t.primary),
              title: Text(f.title),
              subtitle: Text(f.description),
              // Without Pro the entry is shown as locked and does nothing.
              trailing: Icon(isPro ? Icons.chevron_right : Icons.lock_outline, color: isPro ? null : t.textSecondary),
              enabled: isPro,
              onTap: isPro ? () => context.push(f.route) : null,
            ),
        ]),
      ),
      if (!isPro) ...[
        const SizedBox(height: SirajSpace.xs),
        Text(l.proMenuLocked, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
      ],
      const SizedBox(height: SirajSpace.m),
      SirajCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          _Bullet(Icons.favorite_outline, l.proFeatureSupport),
          const Divider(height: SirajSpace.l),
          _Bullet(Icons.lock_open_outlined, l.proFreeStays, color: t.textSecondary),
        ]),
      ),
      if (status.block == null && status.userId != null && gateway == null) ...[
        const SizedBox(height: SirajSpace.m),
        SirajCard(child: Text(l.proAndroidOnly, style: tt.bodyMedium)),
      ],
      const SizedBox(height: SirajSpace.m),
      if (status.block == null && status.userId != null)
        Wrap(spacing: SirajSpace.s, runSpacing: SirajSpace.s, children: [
          if (gateway != null)
            OutlinedButton.icon(
              onPressed: busy ? null : () => ref.read(purchaseFlowProvider.notifier).restore(),
              icon: const Icon(Icons.restore),
              label: Text(l.proRestore),
            ),
          OutlinedButton.icon(onPressed: openManageSubscriptions, icon: const Icon(Icons.open_in_new), label: Text(l.proManage)),
        ]),
      const SizedBox(height: SirajSpace.l),
      Text(l.proLegal, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
    ]);
  }
}

class _Bullet extends StatelessWidget {
  const _Bullet(this.icon, this.text, {this.color});
  final IconData icon;
  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 20, color: color ?? t.primary),
        const SizedBox(width: SirajSpace.s),
        Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: color))),
      ]),
    );
  }
}

class _StatusCard extends ConsumerWidget {
  const _StatusCard({required this.status, required this.isPro});
  final ProStatus status;
  final bool isPro;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final lang = context.langCode;
    String date(DateTime d) => DateFormat.yMMMMd(lang).format(d);

    switch (status.block) {
      case ProBlock.noBackend:
        return SirajCard(child: InfoState(icon: Icons.cloud_off_outlined, title: l.proNoBackend));
      case ProBlock.notConfigured:
        return SirajCard(child: InfoState(icon: Icons.settings_outlined, title: l.proNotConfigured));
      case ProBlock.signedOut:
        return SirajCard(
          child: InfoState(
            icon: Icons.account_circle_outlined,
            title: l.proSignInNeeded,
            action: FilledButton(onPressed: () => context.push(Routes.account), child: Text(l.proSignIn)),
          ),
        );
      case null:
        break;
    }
    final e = status.entitlement;
    if (e == null) {
      if (status.loading) return const SirajCard(child: Center(child: CircularProgressIndicator()));
      if (status.error) {
        return SirajCard(
          child: InfoState(
            icon: Icons.sync_problem_outlined,
            title: l.proStatusError,
            action: OutlinedButton(onPressed: () => ref.read(entitlementProvider.notifier).refresh(), child: Text(l.proRetry)),
          ),
        );
      }
      return const SizedBox.shrink();
    }

    final lines = <Widget>[];
    void line(String s, {Color? color}) => lines.add(Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(s, style: tt.bodyMedium?.copyWith(color: color)),
        ));
    if (isPro) {
      line(planName(l, e.basePlanId, null));
      if (e.expiresAt != null) line(e.canceled ? l.proEndsOn(date(e.expiresAt!)) : l.proRenewsOn(date(e.expiresAt!)));
      if (e.inGrace) line(l.proGrace, color: t.danger);
      if (e.testPurchase) line(l.proTestPurchase, color: t.textSecondary);
      if (status.fromCache) line(l.proOffline(date(e.issuedAt)), color: t.textSecondary);
    } else if (e.onHold) {
      line(l.proOnHold, color: t.danger);
    } else if (e.pending) {
      line(l.proPending);
    } else if (e.state == 'SUBSCRIPTION_STATE_EXPIRED' || (e.expiresAt != null && !e.expiresAt!.isAfter(ref.watch(clockProvider)()))) {
      line(l.proExpired);
    }
    if (!isPro && lines.isEmpty) return const SizedBox.shrink();

    return SirajCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (isPro)
          Row(children: [
            Icon(Icons.workspace_premium, color: t.primary),
            const SizedBox(width: SirajSpace.s),
            Text(l.proActive, style: tt.titleMedium),
          ]),
        ...lines,
        if (e.onHold || e.inGrace) ...[
          const SizedBox(height: SirajSpace.s),
          FilledButton.icon(onPressed: openManageSubscriptions, icon: const Icon(Icons.payment), label: Text(l.proManage)),
        ],
      ]),
    );
  }
}

class _FlowBanner extends ConsumerWidget {
  const _FlowBanner({required this.flow});
  final PurchaseFlow flow;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final (IconData? icon, String text, Color? color) = switch (flow.phase) {
      PurchasePhase.purchasing => (null, l.proPhasePurchasing, null),
      PurchasePhase.verifying => (null, l.proPhaseVerifying, null),
      PurchasePhase.restoring => (null, l.proPhaseRestoring, null),
      PurchasePhase.pending => (Icons.hourglass_top, l.proPending, null),
      PurchasePhase.success => (Icons.check_circle_outline, l.proPhaseSuccess, t.primary),
      PurchasePhase.canceled => (Icons.info_outline, l.proPhaseCanceled, null),
      PurchasePhase.failed => (Icons.error_outline, proErrorText(l, flow.error), t.danger),
      PurchasePhase.restored => (Icons.check_circle_outline, l.proPhaseRestored, t.primary),
      PurchasePhase.restoredNone => (Icons.info_outline, l.proPhaseRestoredNone, null),
      PurchasePhase.idle => (null, '', null),
    };
    return SirajCard(
      child: Row(children: [
        if (icon == null)
          const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5))
        else
          Icon(icon, color: color),
        const SizedBox(width: SirajSpace.m),
        Expanded(child: Text(text, style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: color))),
        if (icon != null)
          IconButton(
            tooltip: l.close,
            icon: const Icon(Icons.close),
            onPressed: () => ref.read(purchaseFlowProvider.notifier).dismiss(),
          ),
      ]),
    );
  }
}

class _Offers extends ConsumerWidget {
  const _Offers({required this.busy});
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final offers = ref.watch(proOffersProvider);
    return offers.when(
      loading: () => SirajCard(
        child: Row(children: [
          const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(strokeWidth: 2.5)),
          const SizedBox(width: SirajSpace.m),
          Expanded(child: Text(l.proLoadingOffers)),
        ]),
      ),
      error: (_, _) => SirajCard(
        child: InfoState(
          icon: Icons.cloud_off_outlined,
          title: l.proOffersError,
          action: OutlinedButton(onPressed: () => ref.invalidate(proOffersProvider), child: Text(l.proRetry)),
        ),
      ),
      data: (list) {
        if (list == null) return SirajCard(child: InfoState(icon: Icons.store_outlined, title: l.proStoreUnavailable));
        final plans = offersPerBasePlan(list);
        if (plans.isEmpty) return SirajCard(child: InfoState(icon: Icons.store_outlined, title: l.proNoOffers));
        return Column(children: [
          for (final o in plans)
            Padding(
              padding: const EdgeInsets.only(bottom: SirajSpace.s),
              child: SirajCard(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text(planName(l, o.basePlanId, o.regular.billingPeriod), style: tt.titleMedium),
                  const SizedBox(height: 4),
                  for (final line in offerLines(l, o)) Text(line, style: tt.bodyLarge),
                  const SizedBox(height: SirajSpace.s),
                  FilledButton(
                    onPressed: busy ? null : () => ref.read(purchaseFlowProvider.notifier).buy(o),
                    child: Text(l.proSubscribe),
                  ),
                ]),
              ),
            ),
        ]);
      },
    );
  }
}

/// Shows [child] only with an active, server-confirmed Pro entitlement.
class ProGate extends ConsumerWidget {
  const ProGate({super.key, required this.child, this.body});
  final Widget child;

  /// What the locked feature does (shown with the lock).
  final String? body;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (ref.watch(isProProvider)) return child;
    final l = context.l10n;
    return SirajCard(
      child: InfoState(
        icon: Icons.workspace_premium_outlined,
        title: l.proLocked,
        body: body ?? l.proMenuLocked,
        action: FilledButton(onPressed: () => context.push(Routes.pro), child: Text(l.proLearnMore)),
      ),
    );
  }
}
