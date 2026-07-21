// core/config/app_config.dart
//
// Konfigurasi environment aplikasi — Project Bootstrap Specification v1.0
// bagian 12. Murni pembaca konfigurasi compile-time; TIDAK mengandung
// business logic.

enum Environment {
  dev,
  staging,
  prod;

  String get alias => switch (this) {
        Environment.dev => 'dev',
        Environment.staging => 'staging',
        Environment.prod => 'prod',
      };
}

final class AppConfig {
  const AppConfig._({
    required this.environment,
    required this.aiOrchestrationBaseUrl,
  });

  final String aiOrchestrationBaseUrl;
  final Environment environment;

  static AppConfig? _instance;

  static AppConfig get instance {
    final config = _instance;
    if (config == null) {
      throw StateError(
        'AppConfig belum diinisialisasi. Panggil AppConfig.initialize() '
        'di entrypoint flavor sebelum runApp().',
      );
    }
    return config;
  }

  static void initialize({
    required Environment environment,
    required String aiOrchestrationBaseUrl,
  }) {
    if (_instance != null) {
      throw StateError(
        'AppConfig sudah diinisialisasi sebelumnya. initialize() tidak '
        'boleh dipanggil lebih dari satu kali per sesi aplikasi.',
      );
    }
    _instance = AppConfig._(
      environment: environment,
      aiOrchestrationBaseUrl: aiOrchestrationBaseUrl,
    );
  }

  static void resetForTesting() {
    _instance = null;
  }
}