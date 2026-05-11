/// Environment configuration for the Biomass Marketplace.
///
/// Usage:
/// - Set environment via --dart-define=ENV=production
/// - Access config via EnvConfig.instance
///
/// For production builds:
///   flutter build apk --dart-define=ENV=production \
///     --dart-define=SUPABASE_URL=https://your-project.supabase.co \
///     --dart-define=SUPABASE_ANON_KEY=your-key

class EnvConfig {
  static final EnvConfig _instance = EnvConfig._internal();
  static EnvConfig get instance => _instance;

  EnvConfig._internal();

  /// Current environment: 'development', 'staging', 'production'
  String get environment =>
      const String.fromEnvironment('ENV', defaultValue: 'development');

  bool get isDevelopment => environment == 'development';
  bool get isStaging => environment == 'staging';
  bool get isProduction => environment == 'production';

  /// Supabase
  String get supabaseUrl => const String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://your-project.supabase.co',
  );

  String get supabaseAnonKey => const String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'your-anon-key',
  );

  /// Google Maps
  String get googleMapsApiKey => const String.fromEnvironment(
    'GOOGLE_MAPS_API_KEY',
    defaultValue: '',
  );

  /// Feature flags
  bool get enableDevTools => !isProduction;
  bool get enableSimulator => !isProduction;
  bool get enableDetailedErrors => !isProduction;

  /// Performance
  int get defaultPageSize => 20;
  int get maxRetries => 3;
  Duration get retryDelay => const Duration(seconds: 2);
  Duration get cacheExpiry => const Duration(minutes: 15);
  Duration get debounceDuration => const Duration(milliseconds: 400);

  @override
  String toString() => 'EnvConfig(env: $environment, url: $supabaseUrl)';
}
