class AppConstants {
  static const String appName = 'Hoomans';
  static const String appVersion = '1.0.0';
  static const int otpLength = 4;
  static const Duration otpResendDuration = Duration(seconds: 30);
  static const Duration sessionTimeout = Duration(hours: 24);
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user_data';
  static const String onboardingKey = 'onboarding_completed';
  
  // Razorpay Keys (to be configured)
  static const String razorpayKeyId = 'YOUR_RAZORPAY_KEY_ID';
  
  // Map Configuration
  static const double defaultLat = 28.6139; // Delhi
  static const double defaultLng = 77.2090;
  static const double defaultZoom = 15.0;
}
