/// Optional client configuration. Omit both values to use the in-memory demo.
class SupabaseConfig {
  static const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
  static const supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  static bool get isConfigured {
    if (supabaseUrl.isEmpty && supabaseAnonKey.isEmpty) return false;
    if (supabaseUrl.isEmpty || supabaseAnonKey.isEmpty) {
      throw StateError(
        'Set both SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY, or omit both for the demo.',
      );
    }
    return true;
  }
}
