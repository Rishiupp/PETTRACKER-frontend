import '../entities/user.dart';

abstract class AuthRepositoryInterface {
  Future<Map<String, dynamic>> login(String email, String password);
  Future<Map<String, dynamic>> register({
    required String email,
    required String password,
    required String name,
    required String phone,
  });
  Future<Map<String, dynamic>> verifyOtp(String email, String otp);
  Future<User> getProfile();
  Future<User> updateProfile(Map<String, dynamic> data);
  Future<void> logout();
  Future<bool> isLoggedIn();
  Future<String?> getToken();
  Future<void> saveToken(String token);
  Future<void> clearToken();
}
