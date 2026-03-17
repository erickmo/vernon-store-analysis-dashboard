/// Konstanta aplikasi yang digunakan di seluruh project.
class AppConstants {
  AppConstants._();

  // App Info
  static const String appName = 'Vernon Store Analysis';
  static const String appVersion = '1.0.0';

  // API (Dev Mode - Dummy)
  static const String baseUrl = 'https://api.vernon.local/api/v1';
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userDataKey = 'user_data';
  static const String userPreferencesKey = 'user_preferences';

  // Dummy Credentials (Dev Mode)
  static const String dummyUsername = 'admin@vernon.local';
  static const String dummyPassword = 'vernon123';

  // CCTV
  static const int defaultStreamTimeout = 30; // seconds
  static const int maxCCTVDevices = 16;
  static const int behaviourDetectionThreshold = 80; // 0-100 confidence

  // Pagination
  static const int defaultPageSize = 20;
}
