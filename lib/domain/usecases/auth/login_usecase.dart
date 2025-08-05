import '../../repositories/auth_repository_interface.dart';

class LoginUseCase {
  final AuthRepositoryInterface _authRepository;

  LoginUseCase(this._authRepository);

  Future<Map<String, dynamic>> call(String email, String password) async {
    try {
      return await _authRepository.login(email, password);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }
}
