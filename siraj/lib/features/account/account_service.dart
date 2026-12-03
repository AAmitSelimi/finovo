import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/backend/supabase_config.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/storage/prefs.dart';
import '../../core/theme/theme_controller.dart';
import '../calendar/hijri.dart';
import '../content/learn_state.dart';
import '../prayer/data/prayer_providers.dart';
import '../profile/profile_providers.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../tasbih/tasbih_controller.dart';
import 'sync_mapping.dart';

/// Initialises Supabase once, only when credentials were provided at build time.
Future<void> initBackend() async {
  if (!SupabaseConfig.isConfigured) return;
  await Supabase.initialize(url: SupabaseConfig.url, publishableKey: SupabaseConfig.anonKey);
}

/// Null when the app was built without Supabase credentials.
final supabaseClientProvider = Provider<SupabaseClient?>(
  (ref) => SupabaseConfig.isConfigured ? Supabase.instance.client : null,
);

final authUserProvider = StreamProvider<User?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  if (client == null) return Stream.value(null);
  return client.auth.onAuthStateChange.map((e) => e.session?.user).distinct((a, b) => a?.id == b?.id);
});

class SyncReport {
  const SyncReport({required this.bookmarks, required this.favorites, required this.tasbih});
  final int bookmarks;
  final int favorites;
  final int tasbih;
}

/// Account operations. Every call goes through RLS as the signed-in user.
class AccountService {
  AccountService(this.ref, this.client);
  final Ref ref;
  final SupabaseClient client;

  String get _uid => client.auth.currentUser!.id;

  Future<void> signIn(String email, String password) =>
      client.auth.signInWithPassword(email: email.trim(), password: password);

  /// Returns true when the project requires e-mail confirmation first.
  Future<bool> signUp(String email, String password) async {
    final res = await client.auth.signUp(email: email.trim(), password: password);
    return res.session == null;
  }

  Future<void> signOut() => client.auth.signOut();

  /// Two-way sync: pulls cloud rows, merges them into local state (union,
  /// nothing local is lost), then writes the merged state back.
  Future<SyncReport> syncNow() async {
    final uid = _uid;
    final prefs = ref.read(sharedPrefsProvider);
    final meta = await ref.read(quranRepositoryProvider).meta();

    // ---- pull
    final remoteBookmarks = await client.from('bookmarks').select('ayah_id, created_at');
    final remoteFavs = await client.from('favorites').select('kind, item_ref, created_at');
    final remoteTasbih = await client.from('tasbih_sessions').select('dhikr_id, count, target, ended_at');
    final remoteProgress = await client.from('reading_progress').select('last_ayah_id').maybeSingle();

    // ---- merge into local
    final quran = ref.read(quranUserProvider);
    final favs = favoritesFromRows(remoteFavs);
    var lastRead = quran.lastRead;
    if (lastRead == null && remoteProgress?['last_ayah_id'] is int) {
      lastRead = ayahFromDbId(meta, remoteProgress!['last_ayah_id'] as int);
    }
    final mergedQuran = quran.copyWith(
      bookmarks: mergeRefTimes(quran.bookmarks, bookmarksFromRows(meta, remoteBookmarks)),
      favorites: mergeRefTimes(quran.favorites, favs.ayahs),
      lastRead: lastRead,
    );
    await writeJson(prefs, PrefKeys.quranState, mergedQuran.toJson());

    final learn = ref.read(learnProvider);
    final mergedLearn = LearnState(
      favoriteDuas: {...learn.favoriteDuas, ...favs.duas},
      completed: learn.completed,
      beginner: learn.beginner,
    );
    await writeJson(prefs, PrefKeys.learn, mergedLearn.toJson());

    final tasbih = ref.read(tasbihProvider);
    final mergedTasbih = tasbih.copyWith(history: mergeTasbih(tasbih.history, remoteTasbih));
    await writeJson(prefs, PrefKeys.tasbih, mergedTasbih.toJson());

    ref
      ..invalidate(quranUserProvider)
      ..invalidate(learnProvider)
      ..invalidate(tasbihProvider);

    // ---- push
    await client.from('users').update({'display_name': userRow(uid, ref.read(profileNameProvider))['display_name']}).eq('id', uid);
    await client.from('user_preferences').upsert(preferencesRow(
      uid: uid,
      language: ref.read(localeProvider)?.languageCode,
      theme: ref.read(themeSettingsProvider),
      quran: mergedQuran,
      dashboardHidden: prefs.getStringList(PrefKeys.dashboard) ?? const [],
      hijriOffset: ref.read(hijriOffsetProvider),
    ));
    await client.from('prayer_settings').upsert(
        prayerSettingsRow(uid, ref.read(prayerSettingsProvider), ref.read(locationProvider)));
    await client.from('reading_progress').upsert(readingProgressRow(uid, meta, mergedQuran));
    final bRows = bookmarkRows(uid, meta, mergedQuran.bookmarks);
    if (bRows.isNotEmpty) await client.from('bookmarks').upsert(bRows, onConflict: 'user_id,ayah_id');
    final fRows = favoriteRows(uid, mergedQuran.favorites, mergedLearn.favoriteDuas);
    if (fRows.isNotEmpty) {
      await client.from('favorites').upsert(fRows, onConflict: 'user_id,kind,item_ref', ignoreDuplicates: true);
    }
    // Tasbih sessions have no natural key: replace the user's set with the merged one.
    await client.from('tasbih_sessions').delete().eq('user_id', uid);
    final tRows = tasbihRows(uid, mergedTasbih.history);
    if (tRows.isNotEmpty) await client.from('tasbih_sessions').insert(tRows);

    return SyncReport(bookmarks: bRows.length, favorites: fRows.length, tasbih: tRows.length);
  }

  /// GDPR Art. 20 – everything the server stores about the caller.
  Future<Object?> exportCloudData() => client.rpc('export_my_data');

  /// GDPR Art. 17 – deletes the auth user; all personal rows cascade.
  Future<void> deleteAccount() async {
    await client.rpc('delete_my_account');
    await client.auth.signOut();
  }
}

final accountServiceProvider = Provider<AccountService?>((ref) {
  final client = ref.watch(supabaseClientProvider);
  return client == null ? null : AccountService(ref, client);
});
