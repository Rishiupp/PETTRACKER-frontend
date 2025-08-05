import '../../repositories/auth_repository_interface.dart';

class VerifyOtpUseCase {
  final AuthRepositoryInterface _authRepository;

  VerifyOtpUseCase(this._authRepository);

  Future<Map<String, dynamic>> call(String email, String otp) async {
    try {
      return await _authRepository.verifyOtp(email, otp);
    } catch (e) {
      throw Exception('OTP verification failed: $e');
    }
  }
}
