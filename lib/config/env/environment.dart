class Environment {
  static const String apiBaseUrl = 'https://api.pettrack.com/v1';
  static const String apiKey = 'your_api_key_here';
  static const String appName = 'PetTrack';
  static const String appVersion = '1.0.0';
  
  // API Endpoints
  static const String loginEndpoint = '/auth/login';
  static const String registerEndpoint = '/auth/register';
  static const String verifyOtpEndpoint = '/auth/verify-otp';
  static const String petsEndpoint = '/pets';
  static const String qrCodesEndpoint = '/qr-codes';
  static const String profileEndpoint = '/profile';
  static const String notificationsEndpoint = '/notifications';
  static const String paymentsEndpoint = '/payments';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';
  static const String themeKey = 'app_theme';
  static const String languageKey = 'app_language';
  
  // App Settings
  static const bool isDebug = true;
  static const int apiTimeout = 30000; // 30 seconds
  static const int maxRetries = 3;
}
