/// Supabase connection, injected at build time:
///
///   flutter build apk --dart-define=SUPABASE_URL=https://xyz.supabase.co \
///                     --dart-define=SUPABASE_ANON_KEY=eyJ...
///
/// Without both values the app runs fully offline and the account screen says
/// so honestly — no fake sign-in.
abstract final class SupabaseConfig {
  static const url = String.fromEnvironment('SUPABASE_URL');
  static const anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static bool get isConfigured => isValid(url, anonKey);

  static bool isValid(String url, String key) {
    final u = Uri.tryParse(url);
    return u != null && u.scheme == 'https' && u.host.isNotEmpty && key.length > 20;
  }
}
