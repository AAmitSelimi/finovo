import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:cupertino_ui/cupertino_ui.dart' show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart' show GlobalWidgetsLocalizations;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:siraj/core/clock.dart';
import 'package:siraj/core/design/siraj_theme.dart';
import 'package:siraj/core/design/siraj_tokens.dart';
import 'package:siraj/core/router/app_router.dart';
import 'package:siraj/core/storage/prefs.dart';
import 'package:siraj/features/account/account_service.dart';
import 'package:siraj/features/pro/learning_stats.dart';
import 'package:siraj/features/pro/pro_billing.dart';
import 'package:siraj/features/pro/pro_entitlement.dart';
import 'package:siraj/features/pro/pro_screen.dart';
import 'package:siraj/features/study/study_state.dart';
import 'package:siraj/l10n/app_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart' show User;

/// Tokens signed by the server code (supabase/tests/gen_pro_fixture.mjs).
final fx = jsonDecode(File('test/fixtures/pro_tokens.json').readAsStringSync()) as Map<String, dynamic>;
String tok(String k) => fx[k] as String;
final userA = fx['userA'] as String;
final clock = DateTime(2026, 12, 3, 21, 30);

User user(String id) => User(id: id, appMetadata: const {}, userMetadata: const {}, aud: 'authenticated', createdAt: '2026-01-01');

class FakeBackend implements ProBackend {
  String? token;
  bool offline = false;
  final verifyCalls = <String>[];
  VerifyResult Function(String purchaseToken)? onVerify;

  @override
  Future<String> fetchToken() async {
    if (offline || token == null) throw const SocketException('offline');
    return token!;
  }

  @override
  Future<VerifyResult> verify(String purchaseToken, String productId) async {
    verifyCalls.add(purchaseToken);
    return onVerify!(purchaseToken);
  }
}

class FakeGateway implements BillingGateway {
  final controller = StreamController<List<BillingPurchase>>.broadcast();
  bool available = true;
  List<ProOffer> offers = [];
  String? boughtWith;
  ProOffer? bought;
  List<BillingPurchase> onRestore = [];
  final completed = <String>[];

  @override
  Future<bool> isAvailable() async => available;
  @override
  Future<List<ProOffer>> loadOffers() async => offers;
  @override
  Stream<List<BillingPurchase>> get purchases => controller.stream;
  @override
  Future<bool> buy(ProOffer offer, {required String accountHash}) async {
    bought = offer;
    boughtWith = accountHash;
    return true;
  }

  @override
  Future<void> restore() async {
    if (onRestore.isNotEmpty) controller.add(onRestore);
  }

  @override
  Future<void> complete(BillingPurchase p) async => completed.add(p.purchaseToken!);

  void emit(BillingStatus s, {String token = 'play-token-1', bool needsCompletion = true, String? code}) => controller.add([
        BillingPurchase(status: s, productId: 'siraj_pro', purchaseToken: token, needsCompletion: needsCompletion, errorCode: code),
      ]);
}

const monthly = ProOffer(basePlanId: 'monthly', offerId: null, phases: [
  ProPricePhase(formattedPrice: '2,99 €', billingPeriod: 'P1M', cycles: 0, recurring: true, free: false),
]);
const monthlyTrial = ProOffer(basePlanId: 'monthly', offerId: 'trial-7d', phases: [
  ProPricePhase(formattedPrice: 'Kostenlos', billingPeriod: 'P7D', cycles: 1, recurring: false, free: true),
  ProPricePhase(formattedPrice: '2,99 €', billingPeriod: 'P1M', cycles: 0, recurring: true, free: false),
]);
const yearly = ProOffer(basePlanId: 'yearly', offerId: null, phases: [
  ProPricePhase(formattedPrice: '24,99 €', billingPeriod: 'P1Y', cycles: 0, recurring: true, free: false),
]);

Future<(ProviderContainer, SharedPreferences)> makeContainer({
  String? uid,
  FakeBackend? backend,
  FakeGateway? gateway,
  Map<String, Object> prefs = const {},
  bool withBackend = true,
}) async {
  SharedPreferences.resetStatic();
  SharedPreferences.setMockInitialValues(prefs);
  final p = await SharedPreferences.getInstance();
  final c = ProviderContainer(overrides: overrides(p, uid: uid, backend: backend, gateway: gateway, withBackend: withBackend));
  addTearDown(c.dispose);
  return (c, p);
}

List<Override> overrides(SharedPreferences p, {String? uid, FakeBackend? backend, FakeGateway? gateway, bool withBackend = true}) => [
      sharedPrefsProvider.overrideWithValue(p),
      clockProvider.overrideWithValue(() => clock),
      entitlementPublicKeyProvider.overrideWithValue(fx['publicKey'] as String),
      proBackendProvider.overrideWithValue(withBackend ? (backend ?? FakeBackend()) : null),
      billingGatewayProvider.overrideWithValue(gateway),
      authUserProvider.overrideWith((ref) => Stream.value(uid == null ? null : user(uid))),
    ];

/// Lets the auth stream, the async signature checks and the controllers run.
Future<void> settleAsync() async {
  for (var i = 0; i < 20; i++) {
    await Future<void>.delayed(const Duration(milliseconds: 5));
  }
}

Future<ProStatus> started(ProviderContainer c) async {
  c.listen(entitlementProvider, (_, _) {});
  c.listen(purchaseFlowProvider, (_, _) {});
  await settleAsync();
  return c.read(entitlementProvider);
}

void main() {
  test('normal builds never contain the Pro preview unlock', () {
    expect(kProPreviewBuild, isFalse);
  });

  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    await initializeDateFormatting();
  });

  group('signed entitlement (tokens signed by the Edge Function code)', () {
    test('a valid server token verifies; its contents are read', () async {
      final e = (await SignedEntitlement.verify(tok('pro'), fx['publicKey'] as String))!;
      expect(e.userId, userA);
      expect(e.pro, isTrue);
      expect(e.basePlanId, 'monthly');
      expect(e.testPurchase, isTrue);
      expect(e.proFor(userA, clock), isTrue);
      expect(e.proFor(fx['userB'] as String, clock), isFalse);
      expect(e.validUntil.difference(e.issuedAt), const Duration(hours: 72));
    });

    test('forged, re-signed or edited tokens are rejected', () async {
      final key = fx['publicKey'] as String;
      expect(await SignedEntitlement.verify(tok('forgedForB'), key), isNull);
      expect(await SignedEntitlement.verify('${tok('pro')}x', key), isNull);
      expect(await SignedEntitlement.verify(base64Url.encode(utf8.encode('{"v":1,"sub":"$userA","pro":true}')), key), isNull);
      final otherKey = base64.encode(List.filled(32, 7));
      expect(await SignedEntitlement.verify(tok('pro'), otherKey), isNull);
    });

    test('stale answers expire after 72 hours; free, expired, on-hold and pending tokens never grant Pro', () async {
      final key = fx['publicKey'] as String;
      expect((await SignedEntitlement.verify(tok('stale'), key))!.usableFor(userA, clock), isFalse);
      for (final k in ['free', 'onHold', 'pending', 'none']) {
        expect((await SignedEntitlement.verify(tok(k), key))!.proFor(userA, clock), isFalse, reason: k);
      }
      final onHold = (await SignedEntitlement.verify(tok('onHold'), key))!;
      expect(onHold.onHold, isTrue);
      expect((await SignedEntitlement.verify(tok('canceled'), key))!.canceled, isTrue);
    });

    test('account hash given to Google Play equals the server side (sha256 of the user id)', () {
      expect(ProConfig.accountHash(userA), sha256.convert(utf8.encode(userA)).toString());
      expect(ProConfig.accountHash(userA).length, 64);
    });
  });

  group('entitlement controller', () {
    test('no server or signed out: no Pro', () async {
      var (c, _) = await makeContainer(withBackend: false, uid: userA);
      expect((await started(c)).block, ProBlock.noBackend);
      (c, _) = await makeContainer();
      expect((await started(c)).block, ProBlock.signedOut);
      expect(c.read(isProProvider), isFalse);
    });

    test('server answer is verified, applied and cached', () async {
      final b = FakeBackend()..token = tok('pro');
      final (c, prefs) = await makeContainer(uid: userA, backend: b);
      await started(c);
      expect(c.read(isProProvider), isTrue);
      expect(prefs.getString(PrefKeys.proEntitlement), tok('pro'));
    });

    test('a token for another account or a forged one does not grant Pro', () async {
      for (final k in ['proForB', 'forgedForB']) {
        final (c, prefs) = await makeContainer(uid: userA, backend: FakeBackend()..token = tok(k));
        final s = await started(c);
        expect(c.read(isProProvider), isFalse, reason: k);
        expect(s.error, isTrue);
        expect(prefs.getString(PrefKeys.proEntitlement), isNull);
      }
    });

    test('offline: a cached, correctly signed answer keeps Pro; an edited cache does not', () async {
      var (c, _) = await makeContainer(uid: userA, backend: FakeBackend()..offline = true, prefs: {PrefKeys.proEntitlement: tok('pro')});
      var s = await started(c);
      expect(c.read(isProProvider), isTrue);
      expect(s.fromCache, isTrue);

      (c, _) = await makeContainer(uid: userA, backend: FakeBackend()..offline = true, prefs: {PrefKeys.proEntitlement: tok('forgedForB')});
      await started(c);
      expect(c.read(isProProvider), isFalse);

      (c, _) = await makeContainer(uid: userA, backend: FakeBackend()..offline = true, prefs: {PrefKeys.proEntitlement: tok('stale')});
      s = await started(c);
      expect(c.read(isProProvider), isFalse);
      expect(s.error, isTrue);
    });

    test('the server decides: cached Pro is replaced by a newer "expired" answer', () async {
      final (c, _) = await makeContainer(uid: userA, backend: FakeBackend()..token = tok('free'), prefs: {PrefKeys.proEntitlement: tok('pro')});
      await started(c);
      expect(c.read(isProProvider), isFalse);
    });

    test('signing out forgets the cached answer', () async {
      final (c, prefs) = await makeContainer(prefs: {PrefKeys.proEntitlement: tok('pro')});
      await started(c);
      expect(prefs.getString(PrefKeys.proEntitlement), isNull);
    });
  });

  group('purchase flow', () {
    late FakeBackend backend;
    late FakeGateway gateway;
    setUp(() {
      backend = FakeBackend()..token = tok('none');
      gateway = FakeGateway();
    });

    Future<ProviderContainer> ready() async {
      final (c, _) = await makeContainer(uid: userA, backend: backend, gateway: gateway);
      await started(c);
      expect(c.read(isProProvider), isFalse);
      return c;
    }

    test('buy opens Google Play with the obfuscated account id; pending grants nothing; confirmed purchase grants Pro', () async {
      final c = await ready();
      await c.read(purchaseFlowProvider.notifier).buy(monthly);
      expect(gateway.boughtWith, ProConfig.accountHash(userA));
      expect(c.read(purchaseFlowProvider).phase, PurchasePhase.purchasing);

      gateway.emit(BillingStatus.pending);
      await settleAsync();
      expect(c.read(purchaseFlowProvider).phase, PurchasePhase.pending);
      expect(c.read(isProProvider), isFalse);
      expect(backend.verifyCalls, isEmpty);
      expect(gateway.completed, isEmpty);

      backend.onVerify = (_) => VerifyResult(token: tok('pro'), state: 'SUBSCRIPTION_STATE_ACTIVE');
      gateway.emit(BillingStatus.purchased);
      await settleAsync();
      expect(backend.verifyCalls, ['play-token-1']);
      expect(c.read(isProProvider), isTrue);
      expect(c.read(purchaseFlowProvider).phase, PurchasePhase.success);
      expect(gateway.completed, ['play-token-1']);
    });

    test('server still reports PENDING: no Pro and the purchase is not completed', () async {
      final c = await ready();
      backend.onVerify = (_) => VerifyResult(token: tok('pending'), state: 'SUBSCRIPTION_STATE_PENDING');
      gateway.emit(BillingStatus.purchased);
      await settleAsync();
      expect(c.read(isProProvider), isFalse);
      expect(c.read(purchaseFlowProvider).phase, PurchasePhase.pending);
      expect(gateway.completed, isEmpty);
    });

    test('a manipulated client answer (purchased, but server rejects) grants nothing', () async {
      final c = await ready();
      backend.onVerify = (_) => const VerifyResult(error: 'invalid_token');
      gateway.emit(BillingStatus.purchased, token: 'fake-token-from-a-patched-app');
      await settleAsync();
      expect(c.read(isProProvider), isFalse);
      expect(c.read(purchaseFlowProvider).phase, PurchasePhase.failed);
      expect(gateway.completed, isEmpty);
    });

    test('server answer with a token signed by someone else grants nothing', () async {
      final c = await ready();
      backend.onVerify = (_) => VerifyResult(token: tok('forgedForB'), state: 'SUBSCRIPTION_STATE_ACTIVE');
      gateway.emit(BillingStatus.purchased);
      await settleAsync();
      expect(c.read(isProProvider), isFalse);
      expect(c.read(purchaseFlowProvider).error, 'invalid_signature');
      expect(gateway.completed, isEmpty);
    });

    test('cancelled, store error, other account and network error', () async {
      final c = await ready();
      gateway.emit(BillingStatus.canceled, needsCompletion: false);
      await settleAsync();
      expect(c.read(purchaseFlowProvider).phase, PurchasePhase.canceled);

      gateway.emit(BillingStatus.error, code: 'BillingResponse.serviceUnavailable');
      await settleAsync();
      expect(c.read(purchaseFlowProvider).error, 'billing_BillingResponse.serviceUnavailable');

      backend.onVerify = (_) => const VerifyResult(error: 'account_mismatch');
      gateway.emit(BillingStatus.purchased);
      await settleAsync();
      expect(c.read(purchaseFlowProvider).error, 'account_mismatch');

      backend.onVerify = (_) => const VerifyResult(error: 'network');
      gateway.emit(BillingStatus.purchased);
      await settleAsync();
      expect(c.read(purchaseFlowProvider).error, 'network');
      expect(c.read(isProProvider), isFalse);
      expect(gateway.completed, isEmpty); // Google redelivers; verified on next start
    });

    test('restore: a Play subscription is verified and restored; nothing found is reported', () async {
      final c = await ready();
      backend.onVerify = (_) => VerifyResult(token: tok('pro'), state: 'SUBSCRIPTION_STATE_ACTIVE');
      gateway.onRestore = [const BillingPurchase(status: BillingStatus.restored, productId: 'siraj_pro', purchaseToken: 'play-token-9')];
      backend.token = tok('pro');
      await c.read(purchaseFlowProvider.notifier).restore();
      expect(backend.verifyCalls, ['play-token-9']);
      expect(c.read(isProProvider), isTrue);
      expect(c.read(purchaseFlowProvider).phase, PurchasePhase.restored);

      final (c2, _) = await makeContainer(uid: userA, backend: FakeBackend()..token = tok('free'), gateway: FakeGateway());
      await started(c2);
      await c2.read(purchaseFlowProvider.notifier).restore();
      expect(c2.read(purchaseFlowProvider).phase, PurchasePhase.restoredNone);
    });

    test('another device: Pro comes from the account even without a Play purchase on this device', () async {
      final (c, _) = await makeContainer(uid: userA, backend: FakeBackend()..token = tok('pro'), gateway: FakeGateway());
      await started(c);
      expect(c.read(isProProvider), isTrue);
    });

    test('purchase without sign-in is not verified and not completed', () async {
      final (c, _) = await makeContainer(backend: backend, gateway: gateway);
      await started(c);
      await c.read(purchaseFlowProvider.notifier).buy(monthly);
      expect(gateway.bought, isNull);
      expect(c.read(purchaseFlowProvider).error, 'sign_in_required');
    });
  });

  test('offer selection: eligible promotional offer per base plan, monthly before yearly', () {
    expect(offersPerBasePlan([yearly, monthly, monthlyTrial]).map((o) => '${o.basePlanId}/${o.offerId}'), ['monthly/trial-7d', 'yearly/null']);
    expect(parsePeriod('P1M'), (1, 'M'));
    expect(parsePeriod('P7D'), (7, 'D'));
    expect(parsePeriod('PT1H'), isNull);
  });

  test('weekly totals of the study log (12 weeks, Monday start)', () {
    final log = StudyLog({
      '2026-12-03': {StudyArea.hifz: (5, 1)},
      '2026-11-30': {StudyArea.words: (3, 0)},
      '2026-11-29': {StudyArea.duas: (2, 2)},
    });
    final w = weeklyTotals(log, DateTime(2026, 12, 3));
    expect(w.length, 12);
    expect(w.last.$1, DateTime(2026, 11, 30));
    expect((w.last.$2, w.last.$3), (8, 1));
    expect((w[10].$2, w[10].$3), (2, 2));
  });

  group('screens', () {
    Future<void> flush(WidgetTester tester) async {
      for (var i = 0; i < 8; i++) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 10)));
        await tester.pump(const Duration(milliseconds: 50));
      }
    }

    Future<void> pump(WidgetTester tester, Widget screen, List<Override> o) async {
      tester.view.physicalSize = const Size(412 * 2, 915 * 2);
      tester.view.devicePixelRatio = 2;
      addTearDown(tester.view.reset);
      final router = GoRouter(routes: [
        GoRoute(path: '/', builder: (_, _) => screen),
        GoRoute(path: Routes.pro, builder: (_, _) => const ProScreen()),
        GoRoute(path: Routes.account, builder: (_, _) => const Scaffold(body: Text('ACCOUNT'))),
        GoRoute(path: Routes.learningStats, builder: (_, _) => const LearningStatsScreen()),
      ]);
      await tester.pumpWidget(ProviderScope(
        overrides: o,
        child: MaterialApp.router(
          theme: buildSirajTheme(SirajTokens.of(SirajThemeId.natural)),
          locale: const Locale('de'),
          supportedLocales: const [Locale('de')],
          localizationsDelegates: const [AppLocalizations.delegate, GlobalMaterialLocalizations.delegate, GlobalWidgetsLocalizations.delegate, GlobalCupertinoLocalizations.delegate],
          routerConfig: router,
        ),
      ));
      await flush(tester);
    }

    Future<List<Override>> setup({String? uid, FakeBackend? backend, FakeGateway? gateway, bool withBackend = true}) async {
      SharedPreferences.resetStatic();
      SharedPreferences.setMockInitialValues({});
      final p = await SharedPreferences.getInstance();
      return overrides(p, uid: uid, backend: backend, gateway: gateway, withBackend: withBackend);
    }

    final de = lookupAppLocalizations(const Locale('de'));


    testWidgets('without a server: honest message, no purchase buttons', (tester) async {
      await pump(tester, const ProScreen(), await setup(uid: userA, withBackend: false));
      expect(find.text(de.proNoBackend), findsOneWidget);
      expect(find.text(de.proSubscribe), findsNothing);
      await tester.scrollUntilVisible(find.text(de.proFreeStays), 300, scrollable: find.byType(Scrollable).first);
      expect(find.text(de.proFreeStays), findsOneWidget);
    });

    testWidgets('signed out: asks to sign in', (tester) async {
      await pump(tester, const ProScreen(), await setup());
      expect(find.text(de.proSignInNeeded), findsOneWidget);
      expect(find.text(de.proSubscribe), findsNothing);
    });

    testWidgets('offers show Google Play prices; subscribing opens the store with the chosen offer', (tester) async {
      final g = FakeGateway()..offers = [monthly, monthlyTrial, yearly];
      await pump(tester, const ProScreen(), await setup(uid: userA, backend: FakeBackend()..token = tok('none'), gateway: g));
      await flush(tester);
      expect(find.text(de.proPlanMonthly), findsOneWidget);
      expect(find.text(de.proPlanYearly), findsOneWidget);
      expect(find.text('7 Tage kostenlos'), findsOneWidget);
      expect(find.text('danach 2,99 € / Monat'), findsOneWidget);
      expect(find.text('24,99 € / Jahr'), findsOneWidget);
      await tester.ensureVisible(find.text(de.proSubscribe).first);
      await tester.tap(find.text(de.proSubscribe).first);
      await flush(tester);
      expect(g.bought?.offerId, 'trial-7d');
      expect(find.text(de.proPhasePurchasing), findsOneWidget);
      g.emit(BillingStatus.canceled, needsCompletion: false);
      await flush(tester);
      expect(find.text(de.proPhaseCanceled), findsOneWidget);
      await tester.scrollUntilVisible(find.text(de.proLegal), 300, scrollable: find.byType(Scrollable).first);
      expect(find.text(de.proLegal), findsOneWidget);
    });

    testWidgets('no offers configured in Play Console: says so', (tester) async {
      await pump(tester, const ProScreen(), await setup(uid: userA, backend: FakeBackend()..token = tok('none'), gateway: FakeGateway()));
      await flush(tester);
      expect(find.text(de.proNoOffers), findsOneWidget);
    });

    testWidgets('active Pro: plan, renewal date, test purchase, manage and restore', (tester) async {
      await pump(tester, const ProScreen(), await setup(uid: userA, backend: FakeBackend()..token = tok('pro'), gateway: FakeGateway()));
      expect(find.text(de.proActive), findsOneWidget);
      expect(find.text(de.proRenewsOn('2. Januar 2027')), findsOneWidget);
      expect(find.text(de.proTestPurchase), findsOneWidget);
      await tester.scrollUntilVisible(find.text(de.proManage), 300, scrollable: find.byType(Scrollable).first);
      expect(find.text(de.proManage), findsOneWidget);
      expect(find.text(de.proRestore), findsOneWidget);
      expect(find.text(de.proSubscribe), findsNothing);
    });

    testWidgets('payment problem (account hold) is explained with a link to Google Play', (tester) async {
      await pump(tester, const ProScreen(), await setup(uid: userA, backend: FakeBackend()..token = tok('onHold'), gateway: FakeGateway()));
      expect(find.text(de.proOnHold), findsOneWidget);
      expect(find.widgetWithText(FilledButton, de.proManage), findsOneWidget);
    });

    testWidgets('Pro menu: every Pro feature listed, locked without Pro, opens with Pro', (tester) async {
      await pump(tester, const ProScreen(), await setup(uid: userA, backend: FakeBackend()..token = tok('free'), gateway: FakeGateway()));
      await tester.scrollUntilVisible(find.text(de.proMenuTitle), 300, scrollable: find.byType(Scrollable).first);
      expect(find.text(de.proMenuTitle), findsOneWidget);
      await tester.scrollUntilVisible(find.text(de.proMenuLocked), 300, scrollable: find.byType(Scrollable).first);
      expect(find.text(de.proMenuLocked), findsOneWidget);
      await tester.tap(find.text(de.statsTitle));
      await flush(tester);
      expect(find.byType(LearningStatsScreen), findsNothing);

      await pump(tester, const ProScreen(), await setup(uid: userA, backend: FakeBackend()..token = tok('pro'), gateway: FakeGateway()));
      expect(find.text(de.proMenuLocked), findsNothing);
      await tester.scrollUntilVisible(find.text(de.statsTitle), 300, scrollable: find.byType(Scrollable).first);
      await tester.ensureVisible(find.text(de.statsTitle));
      await tester.pumpAndSettle();
      await tester.tap(find.text(de.statsTitle));
      await flush(tester);
      expect(find.byType(LearningStatsScreen), findsOneWidget);
      expect(find.text(de.proLocked), findsNothing);
    });

    testWidgets('statistics are locked without Pro and shown with Pro', (tester) async {
      await pump(tester, const LearningStatsScreen(), await setup(uid: userA, backend: FakeBackend()..token = tok('free')));
      expect(find.text(de.proLocked), findsOneWidget);
      expect(find.text(de.statsWeekly), findsNothing);

      SharedPreferences.resetStatic();
      SharedPreferences.setMockInitialValues({
        PrefKeys.studyLog: jsonEncode({'2026-12-03': {'hifz': [10, 2]}}),
      });
      final p = await SharedPreferences.getInstance();
      await pump(tester, const LearningStatsScreen(),
          overrides(p, uid: userA, backend: FakeBackend()..token = tok('pro')));
      expect(find.text(de.proLocked), findsNothing);
      expect(find.text(de.statsWeekly), findsOneWidget);
      expect(find.text(de.statsAreaLine(10, 80)), findsOneWidget);
    });
  });
}
