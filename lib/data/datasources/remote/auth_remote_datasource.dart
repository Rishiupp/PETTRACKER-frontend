import 'dart:convert';
import 'package:dio/dio.dart';
import '../../../core/network/api_service.dart';
import '../../../core/constants/api_constants.dart';
import '../../models/auth_response_model.dart';
import '../../models/user_model.dart';

class AuthRemoteDataSource {
  final ApiService _apiService;
  
  AuthRemoteDataSource(this._apiService);
  
  Future<AuthResponseModel> login(String email, String password) async {
    try {
      final response = await _apiService.post(
        ApiConstants.login,
        data: {
          'email': email,
          'password': password,
        },
      );
      
      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }
  
  Future<AuthResponseModel> register({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    try {
      final response = await _apiService.post(
        ApiConstants.register,
        data: {
          'email': email,
          'password': password,
          'name': name,
          'phone': phone,
        },
      );
      
      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }
  
  Future<AuthResponseModel> verifyOtp(String email, String otp) async {
    try {
      final response = await _apiService.post(
        ApiConstants.verifyOtp,
        data: {
          'email': email,
          'otp': otp,
        },
      );
      
      return AuthResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('OTP verification failed: $e');
    }
  }
  
  Future<UserModel> getProfile() async {
    try {
      final response = await _apiService.get(ApiConstants.profile);
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to get profile: $e');
    }
  }
  
  Future<UserModel> updateProfile(Map<String, dynamic> data) async {
    try {
      final response = await _apiService.put(
        ApiConstants.profile,
        data: data,
      );
      return UserModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to update profile: $e');
    }
  }
  
  Future<void> logout() async {
    try {
      await _apiService.post(ApiConstants.logout);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Logout failed: $e');
    }
  }
  
  Exception _handleDioError(DioException e) {
    if (e.response != null) {
      final statusCode = e.response!.statusCode;
      final message = e.response!.data['message'] ?? 'Request failed';
      
      switch (statusCode) {
        case 400:
          return Exception('Bad request: $message');
        case 401:
          return Exception('Unauthorized: $message');
        case 403:
          return Exception('Forbidden: $message');
        case 404:
          return Exception('Not found: $message');
        case 422:
          return Exception('Validation error: $message');
        case 500:
          return Exception('Server error: $message');
        default:
          return Exception('Request failed: $message');
      }
    } else if (e.type == DioExceptionType.connectionTimeout) {
      return Exception('Connection timeout');
    } else if (e.type == DioExceptionType.receiveTimeout) {
      return Exception('Receive timeout');
    } else if (e.type == DioExceptionType.sendTimeout) {
      return Exception('Send timeout');
    } else {
      return Exception('Network error: ${e.message}');
    }
  }
}
