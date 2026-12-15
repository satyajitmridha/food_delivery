/// Change [apiBase] to your site, or pass it at build time:
///   flutter run --dart-define=API_BASE=https://yourdomain.com/api/v1/index.php
class AppConfig {
  static const String apiBase = String.fromEnvironment(
    'API_BASE',
    defaultValue: 'https://satyajitmridha.com/food-production/api/v1/index.php',
  );
  static const String appName = 'Foodie';

  /// The WEB application OAuth client id from Google Cloud Console. The server must have the same id in
  /// GOOGLE_CLIENT_ID (config.php). Or pass: --dart-define=GOOGLE_WEB_CLIENT_ID=...
  static const String googleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue: 'YOUR-WEB-CLIENT-ID.apps.googleusercontent.com',
  );
  static bool get googleEnabled => !googleWebClientId.startsWith('YOUR-');

  /// Free OpenStreetMap tiles are fine for testing. Use a paid tile provider for real traffic.
  static const String tileUrl = 'https://tile.openstreetmap.org/{z}/{x}/{y}.png';

  /// Must match your Android applicationId / iOS bundle id (OpenStreetMap asks apps to identify themselves).
  static const String userAgentPackage = 'com.example.food_customer';
}
