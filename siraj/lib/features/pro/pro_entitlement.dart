import 'dart:convert';

import 'package:crypto/crypto.dart' as hash;
import 'package:cryptography/cryptography.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/clock.dart';
import '../../core/storage/prefs.dart';
import '../account/account_service.dart';

/// SIRAJ Pro – the one entitlement the app checks.
///
/// Pro is never decided on the device. The server (Supabase Edge Function
/// `play-entitlement` / `play-verify`, see supabase/functions) checks the
/// purchase with the Google Play Developer API and answers with a token
/// signed by an Ed25519 key that only the server holds. The app verifies the
/// signature with the public key passed at build time:
///
///   `--dart-define=ENTITLEMENT_PUBLIC_KEY=BASE64_OF_32_BYTES`
///
/// The signed token is cached so Pro keeps working offline, but only until
/// its "valid until" (at most 72 hours after the last check and never after
/// the paid period). Editing the cache invalidates the signature.
abstract final class ProConfig {
  static const productId = 'siraj_pro';
  static const packageName = 'app.siraaj.quran';
  static const publicKey = String.fromEnvironment('ENTITLEMENT_PUBLIC_KEY');

  /// obfuscatedAccountId given to Google Play: sha256 of the Supabase user
  /// id (no e-mail or name leaves the app). The server computes the same.
  static String accountHash(String userId) => hash.sha256.convert(utf8.encode(userId)).toString();

  static final manageUri = Uri.parse(
      'https://play.google.com/store/account/subscriptions?sku=$productId&package=$packageName');
}

final entitlementPublicKeyProvider = Provider<String>((ref) => ProConfig.publicKey);

String _b64norm(String s) => base64Url.normalize(s);

/// A server-signed statement about the user's Pro access.
class SignedEntitlement {
  const SignedEntitlement({
    required this.raw,
    required this.userId,
    required this.pro,
    required this.expiresAt,
    required this.state,
    required this.basePlanId,
    required this.autoRenewing,
    required this.testPurchase,
    required this.issuedAt,
    required this.validUntil,
  });

  final String raw;
  final String userId;
  final bool pro;
  final DateTime? expiresAt;

  /// Google Play subscription state, e.g. SUBSCRIPTION_STATE_ON_HOLD.
  final String? state;
  final String? basePlanId;
  final bool autoRenewing;
  final bool testPurchase;
  final DateTime issuedAt;
  final DateTime validUntil;

  /// Returns the entitlement only when the signature is valid for [publicKeyB64].
  static Future<SignedEntitlement?> verify(String token, String publicKeyB64) async {
    try {
      final parts = token.split('.');
      if (parts.length != 2) return null;
      final pk = base64.decode(publicKeyB64);
      if (pk.length != 32) return null;
      final ok = await Ed25519().verify(
        utf8.encode(parts[0]),
        signature: Signature(base64Url.decode(_b64norm(parts[1])), publicKey: SimplePublicKey(pk, type: KeyPairType.ed25519)),
      );
      if (!ok) return null;
      final p = jsonDecode(utf8.decode(base64Url.decode(_b64norm(parts[0])))) as Map<String, dynamic>;
      if (p['v'] != 1 || p['sub'] is! String || p['iat'] is! int || p['vu'] is! int) return null;
      DateTime? ms(Object? v) => v is int ? DateTime.fromMillisecondsSinceEpoch(v) : null;
      return SignedEntitlement(
        raw: token,
        userId: p['sub'] as String,
        pro: p['pro'] == true,
        expiresAt: ms(p['exp']),
        state: p['st'] as String?,
        basePlanId: p['bp'] as String?,
        autoRenewing: p['ar'] == true,
        testPurchase: p['tp'] == true,
        issuedAt: ms(p['iat'])!,
        validUntil: ms(p['vu'])!,
      );
    } catch (_) {
      return null;
    }
  }

  /// Usable for [uid] at [now]: right account, not stale, clock not set back
  /// before the issue time.
  bool usableFor(String uid, DateTime now) =>
      userId == uid && now.isBefore(validUntil) && now.isAfter(issuedAt.subtract(const Duration(minutes: 10)));

  bool proFor(String uid, DateTime now) =>
      usableFor(uid, now) && pro && expiresAt != null && now.isBefore(expiresAt!);

  bool get onHold => state == 'SUBSCRIPTION_STATE_ON_HOLD';
  bool get inGrace => state == 'SUBSCRIPTION_STATE_IN_GRACE_PERIOD';
  bool get pending => state == 'SUBSCRIPTION_STATE_PENDING';
  bool get canceled => state == 'SUBSCRIPTION_STATE_CANCELED' || (pro && !autoRenewing);
}

/// Why Pro can not be offered at all in this build / session.
enum ProBlock { noBackend, notConfigured, signedOut }

class ProStatus {
  const ProStatus({this.loading = false, this.block, this.entitlement, this.userId, this.fromCache = false, this.error = false});
  final bool loading;
  final ProBlock? block;
  final SignedEntitlement? entitlement;
  final String? userId;

  /// The server could not be reached; [entitlement] is the cached answer.
  final bool fromCache;
  final bool error;

  bool isProAt(DateTime now) => block == null && userId != null && (entitlement?.proFor(userId!, now) ?? false);
}

/// Result of reporting a Play purchase token to the server.
class VerifyResult {
  const VerifyResult({this.token, this.error, this.state});
  final String? token;

  /// account_mismatch, invalid_token, unknown_product, play_unavailable,
  /// not_authenticated or network.
  final String? error;
  final String? state;
}

/// Server API for Pro (Supabase Edge Functions).
abstract class ProBackend {
  Future<String> fetchToken();
  Future<VerifyResult> verify(String purchaseToken, String productId);
}

class SupabaseProBackend implements ProBackend {
  SupabaseProBackend(this.client);
  final SupabaseClient client;

  @override
  Future<String> fetchToken() async {
    final r = await client.functions.invoke('play-entitlement', method: HttpMethod.get);
    final t = (r.data as Map?)?['token'];
    if (t is! String) throw const FormatException('no token');
    return t;
  }

  @override
  Future<VerifyResult> verify(String purchaseToken, String productId) async {
    try {
      final r = await client.functions.invoke('play-verify', body: {'purchaseToken': purchaseToken, 'productId': productId});
      final d = r.data as Map;
      return VerifyResult(token: d['token'] as String?, state: d['state'] as String?);
    } on FunctionException catch (e) {
      final err = e.details is Map ? (e.details as Map)['error'] as String? : null;
      return VerifyResult(error: err ?? 'http_${e.status}');
    } catch (_) {
      return const VerifyResult(error: 'network');
    }
  }
}

final proBackendProvider = Provider<ProBackend?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  return client == null ? null : SupabaseProBackend(client);
});

class EntitlementController extends Notifier<ProStatus> {
  @override
  ProStatus build() {
    final backend = ref.watch(proBackendProvider);
    final key = ref.watch(entitlementPublicKeyProvider);
    if (backend == null) return const ProStatus(block: ProBlock.noBackend);
    if (key.isEmpty) return const ProStatus(block: ProBlock.notConfigured);
    final auth = ref.watch(authUserProvider.select((u) => (u.hasValue, u.value?.id)));
    // Session not restored yet: wait, do not mistake it for a sign-out.
    if (!auth.$1) return const ProStatus(loading: true);
    final uid = auth.$2;
    if (uid == null) {
      // Signed out: forget the answer of the previous account.
      ref.read(sharedPrefsProvider).remove(PrefKeys.proEntitlement);
      return const ProStatus(block: ProBlock.signedOut);
    }
    Future.microtask(() => _loadCacheThenRefresh(uid));
    return ProStatus(loading: true, userId: uid);
  }

  DateTime get _now => ref.read(clockProvider)();

  Future<void> _loadCacheThenRefresh(String uid) async {
    final cached = ref.read(sharedPrefsProvider).getString(PrefKeys.proEntitlement);
    if (cached != null) {
      final e = await SignedEntitlement.verify(cached, ref.read(entitlementPublicKeyProvider));
      if (e != null && e.usableFor(uid, _now) && state.userId == uid) {
        state = ProStatus(loading: true, userId: uid, entitlement: e, fromCache: true);
      }
    }
    await refresh();
  }

  /// Asks the server for the current entitlement.
  Future<void> refresh() async {
    final backend = ref.read(proBackendProvider);
    final uid = state.userId;
    if (backend == null || uid == null || state.block != null) return;
    try {
      await applyToken(await backend.fetchToken());
    } catch (_) {
      final cached = state.entitlement;
      final usable = cached != null && cached.usableFor(uid, _now);
      state = ProStatus(userId: uid, entitlement: usable ? cached : null, fromCache: usable, error: true);
    }
  }

  /// Takes a token from the server; ignored unless correctly signed for the
  /// signed-in user.
  Future<bool> applyToken(String token) async {
    final uid = state.userId;
    if (uid == null) return false;
    final e = await SignedEntitlement.verify(token, ref.read(entitlementPublicKeyProvider));
    if (e == null || !e.usableFor(uid, _now)) {
      state = ProStatus(userId: uid, entitlement: null, error: true);
      return false;
    }
    await ref.read(sharedPrefsProvider).setString(PrefKeys.proEntitlement, token);
    state = ProStatus(userId: uid, entitlement: e);
    return true;
  }
}

final entitlementProvider = NotifierProvider<EntitlementController, ProStatus>(EntitlementController.new);

/// Owner preview build only: `--dart-define=SIRAJ_PRO_PREVIEW=true` unlocks
/// Pro without a purchase so the Pro screens can be looked at. It is a
/// compile-time constant: normal and Play Store builds do not contain this
/// path and it can not be switched on at runtime.
const kProPreviewBuild = bool.fromEnvironment('SIRAJ_PRO_PREVIEW');

/// True only with a valid, server-signed Pro entitlement for the signed-in user
/// (or in the owner preview build above).
final isProProvider = Provider<bool>(
  (ref) => kProPreviewBuild || ref.watch(entitlementProvider).isProAt(ref.watch(minuteProvider)),
);
