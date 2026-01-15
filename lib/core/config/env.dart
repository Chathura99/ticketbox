class Env {
  // Prevent instantiation
  Env._();

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://api.example.com/v1',
  );

  static const String apiTimeout = String.fromEnvironment(
    'API_TIMEOUT',
    defaultValue: '30',
  );

  static const String appName = String.fromEnvironment(
    'APP_NAME',
    defaultValue: 'TicketBox',
  );

  static const String appVersion = String.fromEnvironment(
    'APP_VERSION',
    defaultValue: '1.0.0',
  );

  static const String environment = String.fromEnvironment(
    'ENVIRONMENT',
    defaultValue: 'development',
  );

  static const String enableLogging = String.fromEnvironment(
    'ENABLE_LOGGING',
    defaultValue: 'true',
  );

  static const String enableAnalytics = String.fromEnvironment(
    'ENABLE_ANALYTICS',
    defaultValue: 'false',
  );

  static bool get isDevelopment => environment == 'development';

  static bool get isProduction => environment == 'production';

  static bool get isStaging => environment == 'staging';
}
