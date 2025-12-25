/// Supabase Configuration
/// 
/// TO SET UP:
/// 1. Go to https://supabase.com/
/// 2. Create a new project (or use existing)
/// 3. Go to Settings → API
/// 4. Copy your Project URL and anon key
/// 5. Paste them below
class SupabaseConfig {
  // ═══════════════════════════════════════════════════════════════
  // PASTE YOUR SUPABASE CREDENTIALS HERE:
  // ═══════════════════════════════════════════════════════════════
  
  static const String supabaseUrl = 'https://aoagrxtfwwhacagtoehs.supabase.co';
  
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFvYWdyeHRmd3doYWNhZ3RvZWhzIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjY2NjkyMjQsImV4cCI6MjA4MjI0NTIyNH0._lDwlgPeRIuRsszfyfFkclxlCv5-DmahvNUBSRKrcb4';
  
  // ═══════════════════════════════════════════════════════════════
  
  /// Check if Supabase is configured
  static bool get isConfigured => 
      supabaseUrl != 'YOUR_SUPABASE_URL' && 
      supabaseAnonKey != 'YOUR_SUPABASE_ANON_KEY';
}
