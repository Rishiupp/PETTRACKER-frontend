// lib/presentation/profile/providers/profile_provider.dart

import 'package:flutter/foundation.dart';
import '../../../core/network/api_service.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/utils/storage_service.dart';

class ProfileProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  final StorageService _storageService = StorageService();
  
  Map<String, dynamic>? _user;
  List<Map<String, dynamic>> _notifications = [];
  List<Map<String, dynamic>> _orders = [];
  Map<String, dynamic>? _notificationPreferences;
  bool _isLoading = false;
  String? _error;

  Map<String, dynamic>? get user => _user;
  List<Map<String, dynamic>> get notifications => _notifications;
  List<Map<String, dynamic>> get orders => _orders;
  Map<String, dynamic>? get notificationPreferences => _notificationPreferences;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadProfile() async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.get(ApiConstants.profile);
      
      if (response.statusCode == 200) {
        _user = response.data;
        await _storageService.saveUser(_user!);
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to load profile');
      }
    } catch (e) {
      _error = e.toString();
      // Try to load from local storage
      _user = await _storageService.getUser();
      notifyListeners();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateProfile(Map<String, dynamic> profileData) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.patch(
        ApiConstants.profile,
        data: profileData,
      );
      
      if (response.statusCode == 200) {
        _user = response.data;
        await _storageService.saveUser(_user!);
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to update profile');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadNotifications() async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.get(ApiConstants.getNotifications);
      
      if (response.statusCode == 200) {
        _notifications = List<Map<String, dynamic>>.from(response.data['notifications'] ?? []);
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to load notifications');
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> markNotificationAsRead(String notificationId) async {
    try {
      final response = await _apiService.patch(
        ApiConstants.markAsRead(notificationId),
      );
      
      if (response.statusCode == 200) {
        final index = _notifications.indexWhere((n) => n['id'] == notificationId);
        if (index != -1) {
          _notifications[index]['isRead'] = true;
          notifyListeners();
        }
      }
    } catch (e) {
      // Silent fail
    }
  }

  Future<void> markAllNotificationsAsRead() async {
    try {
      final response = await _apiService.patch(ApiConstants.markAllAsRead);
      
      if (response.statusCode == 200) {
        for (final notification in _notifications) {
          notification['isRead'] = true;
        }
        notifyListeners();
      }
    } catch (e) {
      // Silent fail
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    try {
      final response = await _apiService.delete(
        ApiConstants.deleteNotification(notificationId),
      );
      
      if (response.statusCode == 200) {
        _notifications.removeWhere((n) => n['id'] == notificationId);
        notifyListeners();
      }
    } catch (e) {
      throw e;
    }
  }

  Future<void> loadNotificationPreferences() async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.get(ApiConstants.notificationPreferences);
      
      if (response.statusCode == 200) {
        _notificationPreferences = response.data;
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to load preferences');
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updateNotificationPreferences(Map<String, dynamic> preferences) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.patch(
        ApiConstants.updatePreferences,
        data: preferences,
      );
      
      if (response.statusCode == 200) {
        _notificationPreferences = response.data;
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to update preferences');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadOrders() async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.get(ApiConstants.paymentHistory);
      
      if (response.statusCode == 200) {
        _orders = List<Map<String, dynamic>>.from(response.data['payments'] ?? []);
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to load orders');
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  int get unreadNotificationCount {
    return _notifications.where((n) => n['isRead'] != true).length;
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}