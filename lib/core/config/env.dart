/// Environment configuration.
///
/// Simple configuration without code generation for now.
/// You can move to envied later when the app is running.
abstract class Env {
  /// Base URL for API requests.
  static const String apiBaseUrl = 'https://api.example.com';

  /// Application name.
  static const String appName = 'Pocket Tasks';

  /// Current environment (development, staging, production).
  static const String appEnv = 'development';

  /// Whether analytics is enabled.
  static const bool enableAnalytics = false;

  /// Whether crash reporting is enabled.
  static const bool enableCrashReporting = false;

  /// Helper to check if we're in development mode.
  static bool get isDevelopment => appEnv == 'development';

  /// Helper to check if we're in staging mode.
  static bool get isStaging => appEnv == 'staging';

  /// Helper to check if we're in production mode.
  static bool get isProduction => appEnv == 'production';
}
