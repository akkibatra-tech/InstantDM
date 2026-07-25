enum Environment { dev, staging, prod }

class EnvConfig {
  final Environment environment;
  final String apiBaseUrl;
  final String wsBaseUrl;
  final String appName;
  final bool enableLogging;

  const EnvConfig({
    required this.environment,
    required this.apiBaseUrl,
    required this.wsBaseUrl,
    required this.appName,
    required this.enableLogging,
  });

  static late EnvConfig _instance;

  static void initialize(EnvConfig config) {
    _instance = config;
  }

  static EnvConfig get instance => _instance;

  static EnvConfig get dev => const EnvConfig(
        environment: Environment.dev,
        apiBaseUrl: 'http://localhost:8000/api/v1',
        wsBaseUrl: 'ws://localhost:8000/ws/v1',
        appName: 'InstantDM (Dev)',
        enableLogging: true,
      );

  static EnvConfig get prod => const EnvConfig(
        environment: Environment.prod,
        apiBaseUrl: 'https://api.instantdm.io/api/v1',
        wsBaseUrl: 'wss://api.instantdm.io/ws/v1',
        appName: 'InstantDM',
        enableLogging: false,
      );
}
