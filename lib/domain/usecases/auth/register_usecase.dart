import '../../repositories/auth_repository_interface.dart';

class RegisterUseCase {
  final AuthRepositoryInterface _authRepository;

  RegisterUseCase(this._authRepository);

  Future<Map<String, dynamic>> call({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    try {
      return await _authRepository.register(
        email: email,
        password: password,
        name: name,
        phone: phone,
      );
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }
}
