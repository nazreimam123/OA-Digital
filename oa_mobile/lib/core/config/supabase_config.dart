class SupabaseConfig {
  static const String url = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://vemdpsdhgisjgxkvjwmy.supabase.co',
  );
  static const String anonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InZlbWRwc2RoZ2lzamd4a3Zqd215Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODI5NDEyODAsImV4cCI6MjA5ODUxNzI4MH0.NAGiu30tLagF_2Fz4cQNQfYQaPdwzlkWMsw1-pUU038',
  );
}
