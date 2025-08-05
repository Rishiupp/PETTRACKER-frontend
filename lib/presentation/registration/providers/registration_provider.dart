// lib/presentation/registration/providers/registration_provider.dart

import 'package:flutter/foundation.dart';
import '../../../core/network/api_service.dart';
import '../../../core/constants/api_constants.dart';

class RegistrationProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  Map<String, dynamic>? _registrationData;
  Map<String, dynamic>? _applicantData;
  Map<String, dynamic>? _petData;
  Map<String, dynamic>? _checkoutData;
  bool _isLoading = false;
  String? _error;

  Map<String, dynamic>? get registrationData => _registrationData;
  Map<String, dynamic>? get applicantData => _applicantData;
  Map<String, dynamic>? get petData => _petData;
  Map<String, dynamic>? get checkoutData => _checkoutData;
  bool get isLoading => _isLoading;
  String? get error => _error;

  void setRegistrationData(Map<String, dynamic> data) {
    _registrationData = data;
    notifyListeners();
  }

  void setApplicantData(Map<String, dynamic> data) {
    _applicantData = data;
    notifyListeners();
  }

  void setPetData(Map<String, dynamic> data) {
    _petData = data;
    notifyListeners();
  }

  void setCheckoutData(Map<String, dynamic> data) {
    _checkoutData = data;
    notifyListeners();
  }

  Future<void> registerPet() async {
    try {
      _setLoading(true);
      _error = null;
      
      // Combine all data
      final petRegistrationData = {
        ..._registrationData ?? {},
        ..._applicantData ?? {},
        ..._petData ?? {},
      };
      
      final response = await _apiService.post(
        ApiConstants.createPet,
        data: petRegistrationData,
      );
      
      if (response.statusCode == 201) {
        // Pet registered successfully
        clearData();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to register pet');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<Map<String, dynamic>> createPaymentOrder() async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.post(
        ApiConstants.createOrder,
        data: {
          'amount': _checkoutData?['total'] ?? 0,
          'items': _checkoutData?['items'] ?? [],
        },
      );
      
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception(response.data['message'] ?? 'Failed to create payment order');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> verifyPayment(String paymentEventId, Map<String, dynamic> paymentData) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.post(
        ApiConstants.verifyPayment(paymentEventId),
        data: paymentData,
      );
      
      if (response.statusCode == 200) {
        // Payment verified successfully
        await registerPet();
      } else {
        throw Exception(response.data['message'] ?? 'Payment verification failed');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  void clearData() {
    _registrationData = null;
    _applicantData = null;
    _petData = null;
    _checkoutData = null;
    notifyListeners();
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}