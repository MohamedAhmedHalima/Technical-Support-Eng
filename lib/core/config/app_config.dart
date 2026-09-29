import 'package:flutter/services.dart' show appFlavor;

enum AppEnvironment { dev, staging, production }

class AppConfig {
  AppConfig._();

  // Change this once to update the name shown inside the Flutter UI.
  static const String projectName = 'My App';
  static const String developmentBaseUrl = 'http://10.4.245.141:5000/api';
  static const String stagingBaseUrl = 'https://staging.example.com/api';
  static const String productionBaseUrl = 'https://api.example.com/api';

  /// The native flavor takes precedence; APP_ENV is useful for non-flavor runs.
  static String get environmentName =>
      appFlavor ?? const String.fromEnvironment('APP_ENV', defaultValue: 'dev');

  static AppEnvironment get environment {
    switch (environmentName) {
      case 'staging':
        return AppEnvironment.staging;
      case 'production':
        return AppEnvironment.production;
      default:
        return AppEnvironment.dev;
    }
  }

  static String get appName {
    switch (environment) {
      case AppEnvironment.dev:
        return '$projectName Dev';
      case AppEnvironment.staging:
        return '$projectName Staging';
      case AppEnvironment.production:
        return projectName;
    }
  }

  static const String appVersion = '1.0.0';

  /// Keeps feature work independent from the backend while endpoints are built.
  static bool useMockData = true;

  static String get baseUrl {
    switch (environment) {
      case AppEnvironment.staging:
        return stagingBaseUrl;
      case AppEnvironment.production:
        return productionBaseUrl;
      case AppEnvironment.dev:
        return developmentBaseUrl;
    }
  }

  // Temporary development-only bypass. This is always disabled in staging/prod.
  static bool get bypassAuthForDevelopment =>
      environment == AppEnvironment.dev &&
      const bool.fromEnvironment('BYPASS_AUTH_FOR_DEVELOPMENT', defaultValue: true);

  static const String? supportEmail = null;
  static const String? supportUrl = null;

  static const AppFeatureFlags features = AppFeatureFlags();

  static String getAppBaseUrl() => baseUrl;
}

class AppFeatureFlags {
  const AppFeatureFlags({
    this.enableMaps = false,
    this.enableNotifications = false,
    this.enableAppUpdates = false,
  });

  final bool enableMaps;
  final bool enableNotifications;
  final bool enableAppUpdates;
}
