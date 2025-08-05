// lib/presentation/auth/providers/auth_provider.dart

import 'package:flutter/foundation.dart';
import '../../../core/network/api_service.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/utils/storage_service.dart';

class AuthProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();
  
  bool _isLoading = false;
  Map<String, dynamic>? _user;
  String? _error;

  bool get isLoading => _isLoading;
  Map<String, dynamic>? get user => _user;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  Future<void> requestOtp(String phoneNumber) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.post(
        ApiConstants.requestOtp,
        data: {
          'phoneNumber': '+91$phoneNumber',
        },
      );
      
      if (response.statusCode == 200) {
        // OTP sent successfully
      } else {
        throw Exception(response.data['message'] ?? 'Failed to send OTP');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<bool> verifyOtp(String phoneNumber, String otp) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.post(
        ApiConstants.verifyOtp,
        data: {
          'phoneNumber': '+91$phoneNumber',
          'otp': otp,
        },
      );
      
      if (response.statusCode == 200) {
        final data = response.data;
        
        // Save tokens
        await _storageService.saveToken(data['token']);
        if (data['refreshToken'] != null) {
          await _storageService.saveRefreshToken(data['refreshToken']);
        }
        
        // Save user data
        _user = data['user'];
        await _storageService.saveUser(_user!);
        
        notifyListeners();
        
        // Return whether this is a new user
        return data['isNewUser'] ?? false;
      } else {
        throw Exception(response.data['message'] ?? 'Failed to verify OTP');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> googleLogin() async {
    try {
      _setLoading(true);
      _error = null;
      
      // TODO: Implement Google Sign In
      // For now, this is a placeholder
      final response = await _apiService.post(
        ApiConstants.googleLogin,
        data: {
          'idToken': 'google_id_token',
        },
      );
      
      if (response.statusCode == 200) {
        final data = response.data;
        
        // Save tokens
        await _storageService.saveToken(data['token']);
        if (data['refreshToken'] != null) {
          await _storageService.saveRefreshToken(data['refreshToken']);
        }
        
        // Save user data
        _user = data['user'];
        await _storageService.saveUser(_user!);
        
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to login with Google');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> appleLogin() async {
    try {
      _setLoading(true);
      _error = null;
      
      // TODO: Implement Apple Sign In
      // For now, this is a placeholder
      final response = await _apiService.post(
        ApiConstants.appleLogin,
        data: {
          'authorizationCode': 'apple_auth_code',
        },
      );
      
      if (response.statusCode == 200) {
        final data = response.data;
        
        // Save tokens
        await _storageService.saveToken(data['token']);
        if (data['refreshToken'] != null) {
          await _storageService.saveRefreshToken(data['refreshToken']);
        }
        
        // Save user data
        _user = data['user'];
        await _storageService.saveUser(_user!);
        
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to login with Apple');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> logout() async {
    try {
      _setLoading(true);
      
      await _apiService.post(ApiConstants.logout);
      await _clearLocalData();
      
    } catch (e) {
      // Even if API call fails, clear local data
      await _clearLocalData();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadUser() async {
    try {
      final userData = await _storageService.getUser();
      if (userData != null) {
        _user = userData;
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
    }
  }

  Future<bool> validateToken() async {
    try {
      final token = await _storageService.getToken();
      if (token == null) return false;
      
      final response = await _apiService.get(ApiConstants.profile);
      
      if (response.statusCode == 200) {
        _user = response.data;
        await _storageService.saveUser(_user!);
        notifyListeners();
        return true;
      }
      
      return false;
    } catch (e) {
      return false;
    }
  }

  Future<void> _clearLocalData() async {
    await _storageService.clearAuth();
    _user = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}