import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/billing_client_wrappers.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';

import '../account/account_service.dart';
import 'pro_entitlement.dart';

/// One pricing phase of an offer, exactly as Google Play returns it.
class ProPricePhase {
  const ProPricePhase({required this.formattedPrice, required this.billingPeriod, required this.cycles, required this.recurring, required this.free});
  final String formattedPrice;

  /// ISO 8601 period, e.g. P1M, P1Y, P7D.
  final String billingPeriod;
  final int cycles;

  /// Repeats until cancelled (the regular price).
  final bool recurring;
  final bool free;
}

/// A subscription offer (base plan or promotional offer) from Google Play.
class ProOffer {
  const ProOffer({required this.basePlanId, required this.offerId, required this.phases, this.handle});
  final String basePlanId;
  final String? offerId;
  final List<ProPricePhase> phases;

  /// The platform object needed to launch the billing flow.
  final Object? handle;

  ProPricePhase get regular => phases.lastWhere((p) => p.recurring, orElse: () => phases.last);
}

enum BillingStatus { pending, purchased, restored, canceled, error }

class BillingPurchase {
  const BillingPurchase({required this.status, required this.productId, this.purchaseToken, this.errorCode, this.needsCompletion = false, this.handle});
  final BillingStatus status;
  final String productId;
  final String? purchaseToken;
  final String? errorCode;
  final bool needsCompletion;
  final Object? handle;
}

/// The store. [PlayBillingGateway] talks to Google Play Billing; tests
/// replace it.
abstract class BillingGateway {
  Future<bool> isAvailable();

  /// Offers of [ProConfig.productId] the user is eligible for. Empty when the
  /// product is not (yet) set up in Play Console.
  Future<List<ProOffer>> loadOffers();
  Stream<List<BillingPurchase>> get purchases;

  /// Opens Google Play's purchase dialog. [accountHash] becomes the
  /// obfuscatedAccountId that links the purchase to the SIRAJ account.
  Future<bool> buy(ProOffer offer, {required String accountHash});
  Future<void> restore();
  Future<void> complete(BillingPurchase p);
}

class PlayBillingGateway implements BillingGateway {
  PlayBillingGateway(this._iap);
  final InAppPurchase _iap;

  static bool get platformSupported => !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<bool> isAvailable() async => platformSupported && await _iap.isAvailable();

  @override
  Future<List<ProOffer>> loadOffers() async {
    final r = await _iap.queryProductDetails({ProConfig.productId});
    if (r.error != null) throw PlatformException(code: r.error!.code, message: r.error!.message);
    return [
      for (final d in r.productDetails.whereType<GooglePlayProductDetails>())
        if (d.subscriptionIndex != null) _offer(d),
    ];
  }

  ProOffer _offer(GooglePlayProductDetails d) {
    final o = d.productDetails.subscriptionOfferDetails![d.subscriptionIndex!];
    return ProOffer(
      basePlanId: o.basePlanId,
      offerId: o.offerId,
      handle: d,
      phases: [
        for (final p in o.pricingPhases)
          ProPricePhase(
            formattedPrice: p.formattedPrice,
            billingPeriod: p.billingPeriod,
            cycles: p.billingCycleCount,
            recurring: p.recurrenceMode == RecurrenceMode.infiniteRecurring,
            free: p.priceAmountMicros == 0,
          ),
      ],
    );
  }

  @override
  Stream<List<BillingPurchase>> get purchases => _iap.purchaseStream.map((list) => [
        for (final p in list)
          BillingPurchase(
            status: switch (p.status) {
              PurchaseStatus.pending => BillingStatus.pending,
              PurchaseStatus.purchased => BillingStatus.purchased,
              PurchaseStatus.restored => BillingStatus.restored,
              PurchaseStatus.canceled => BillingStatus.canceled,
              PurchaseStatus.error => BillingStatus.error,
            },
            productId: p.productID,
            // On Android this is the Play purchase token.
            purchaseToken: p.verificationData.serverVerificationData,
            errorCode: p.error?.code,
            needsCompletion: p.pendingCompletePurchase,
            handle: p,
          ),
      ]);

  @override
  Future<bool> buy(ProOffer offer, {required String accountHash}) => _iap.buyNonConsumable(
        purchaseParam: GooglePlayPurchaseParam(productDetails: offer.handle! as GooglePlayProductDetails, applicationUserName: accountHash),
      );

  @override
  Future<void> restore() => _iap.restorePurchases();

  @override
  Future<void> complete(BillingPurchase p) async {
    final d = p.handle;
    if (d is PurchaseDetails && d.pendingCompletePurchase) await _iap.completePurchase(d);
  }
}

/// Null without a server (purchases could not be verified) or off Android.
final billingGatewayProvider = Provider<BillingGateway?>((ref) {
  if (ref.watch(supabaseClientProvider) == null) return null;
  return PlayBillingGateway.platformSupported ? PlayBillingGateway(InAppPurchase.instance) : null;
});

enum PurchasePhase { idle, purchasing, verifying, pending, success, canceled, failed, restoring, restored, restoredNone }

class PurchaseFlow {
  const PurchaseFlow({this.phase = PurchasePhase.idle, this.error});
  final PurchasePhase phase;

  /// network, account_mismatch, invalid_token, play_unavailable,
  /// sign_in_required, store_unavailable, billing_<code>, …
  final String? error;
}

/// Drives purchase, verification and restore. Lives for the whole app so a
/// purchase that completes while no Pro screen is open (e.g. a pending
/// payment made in a shop) is still verified.
class PurchaseFlowController extends Notifier<PurchaseFlow> {
  StreamSubscription<List<BillingPurchase>>? _sub;
  final List<Future<void>> _inflight = [];
  bool _silent = false;
  int _restoredSeen = 0;
  bool _startupSynced = false;

  @override
  PurchaseFlow build() {
    final gateway = ref.watch(billingGatewayProvider);
    _sub?.cancel();
    _sub = gateway?.purchases.listen((list) {
      for (final p in list) {
        final f = _handle(gateway, p);
        _inflight.add(f);
        f.whenComplete(() => _inflight.remove(f));
      }
    });
    ref.onDispose(() => _sub?.cancel());
    return const PurchaseFlow();
  }

  void _set(PurchasePhase phase, [String? error]) {
    if (!_silent) state = PurchaseFlow(phase: phase, error: error);
  }

  Future<void> _handle(BillingGateway gateway, BillingPurchase p) async {
    if (p.productId != ProConfig.productId) return;
    switch (p.status) {
      case BillingStatus.pending:
        // Paid later (cash, bank transfer): no access until Google confirms.
        _set(PurchasePhase.pending);
      case BillingStatus.canceled:
        _set(PurchasePhase.canceled);
      case BillingStatus.error:
        _set(PurchasePhase.failed, 'billing_${p.errorCode ?? 'unknown'}');
      case BillingStatus.purchased:
      case BillingStatus.restored:
        if (p.status == BillingStatus.restored) _restoredSeen++;
        await _verify(gateway, p);
    }
  }

  Future<void> _verify(BillingGateway gateway, BillingPurchase p) async {
    final backend = ref.read(proBackendProvider);
    final status = ref.read(entitlementProvider);
    if (backend == null || status.userId == null || p.purchaseToken == null) {
      // Not completed: Google keeps the purchase unacknowledged and the app
      // verifies it after sign-in (startup sync / restore).
      _set(PurchasePhase.failed, 'sign_in_required');
      return;
    }
    if (p.status == BillingStatus.purchased) _set(PurchasePhase.verifying);
    final r = await backend.verify(p.purchaseToken!, p.productId);
    if (r.error != null) {
      _set(PurchasePhase.failed, r.error);
      return;
    }
    final applied = r.token != null && await ref.read(entitlementProvider.notifier).applyToken(r.token!);
    if (!applied) {
      _set(PurchasePhase.failed, 'invalid_signature');
      return;
    }
    // Server has checked the token with Google (and acknowledged it). Finish
    // the transaction on the device too; this also acknowledges if the
    // server's acknowledgement failed.
    if (p.needsCompletion && (r.state == 'SUBSCRIPTION_STATE_ACTIVE' || r.state == 'SUBSCRIPTION_STATE_IN_GRACE_PERIOD')) {
      try {
        await gateway.complete(p);
      } catch (_) {}
    }
    if (p.status == BillingStatus.purchased) {
      _set(ref.read(isProProvider) ? PurchasePhase.success : (r.state == 'SUBSCRIPTION_STATE_PENDING' ? PurchasePhase.pending : PurchasePhase.failed),
          ref.read(isProProvider) ? null : 'not_active');
    }
  }

  /// Opens Google Play's billing dialog for [offer].
  Future<void> buy(ProOffer offer) async {
    final gateway = ref.read(billingGatewayProvider);
    final uid = ref.read(authUserProvider).value?.id;
    if (gateway == null) return _set(PurchasePhase.failed, 'store_unavailable');
    if (uid == null || ref.read(entitlementProvider).userId != uid) return _set(PurchasePhase.failed, 'sign_in_required');
    _silent = false;
    _set(PurchasePhase.purchasing);
    try {
      final started = await gateway.buy(offer, accountHash: ProConfig.accountHash(uid));
      if (!started) _set(PurchasePhase.failed, 'store_unavailable');
    } on PlatformException catch (e) {
      _set(PurchasePhase.failed, 'billing_${e.code}');
    }
  }

  /// "Restore purchases": reports every subscription Google Play knows for
  /// this Google account to the server, then reloads the entitlement (which
  /// also covers purchases made on another device with the same SIRAJ account).
  Future<void> restore({bool silent = false}) async {
    final gateway = ref.read(billingGatewayProvider);
    _silent = silent;
    _set(PurchasePhase.restoring);
    _restoredSeen = 0;
    try {
      if (gateway != null && await gateway.isAvailable()) {
        await gateway.restore();
        // Purchases arrive on the stream; wait until they are verified.
        await Future<void>.delayed(Duration.zero);
        await Future<void>.delayed(Duration.zero);
        await Future.wait([..._inflight]);
      }
      await ref.read(entitlementProvider.notifier).refresh();
      final s = ref.read(entitlementProvider);
      if (s.error && !s.fromCache) {
        _set(PurchasePhase.failed, 'network');
      } else if (state.phase != PurchasePhase.failed || _restoredSeen == 0) {
        _set(ref.read(isProProvider) ? PurchasePhase.restored : PurchasePhase.restoredNone);
      }
    } on PlatformException catch (e) {
      _set(PurchasePhase.failed, 'billing_${e.code}');
    } finally {
      _silent = false;
    }
  }

  /// Once per app start after sign-in: picks up purchases that were paid
  /// but never verified (app closed, network error, pending payment done).
  Future<void> syncOnStartup() async {
    if (_startupSynced) return;
    _startupSynced = true;
    await restore(silent: true);
  }

  void dismiss() => state = const PurchaseFlow();
}

final purchaseFlowProvider = NotifierProvider<PurchaseFlowController, PurchaseFlow>(PurchaseFlowController.new);

/// Watched by the app root: keeps the purchase listener alive for the whole
/// session and verifies unfinished purchases once the user is signed in.
final proBootstrapProvider = Provider<void>((ref) {
  ref.listen(purchaseFlowProvider, (_, _) {});
  ref.listen(entitlementProvider, (_, s) {
    if (s.block == null && s.userId != null && !s.loading) {
      ref.read(purchaseFlowProvider.notifier).syncOnStartup();
    }
  }, fireImmediately: true);
});
