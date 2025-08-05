// lib/presentation/scan/providers/scan_provider.dart

import 'package:flutter/foundation.dart';
import '../../../core/network/api_service.dart';
import '../../../core/constants/api_constants.dart';

class ScanProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Map<String, dynamic>> _userPets = [];
  List<Map<String, dynamic>> _latestScans = [];
  List<Map<String, dynamic>> _scans = [];
  Map<String, dynamic>? _selectedScan;
  bool _isLoading = false;
  String? _error;

  List<Map<String, dynamic>> get userPets => _userPets;
  List<Map<String, dynamic>> get latestScans => _latestScans;
  List<Map<String, dynamic>> get scans => _scans;
  Map<String, dynamic>? get selectedScan => _selectedScan;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadUserPets() async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.get(ApiConstants.getUserPets);
      
      if (response.statusCode == 200) {
        _userPets = List<Map<String, dynamic>>.from(response.data['pets'] ?? []);
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to load pets');
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadLatestScans() async {
    try {
      _setLoading(true);
      _error = null;
      
      // Load latest scans across all user's pets
      _latestScans = [];
      
      for (final pet in _userPets) {
        final response = await _apiService.get(
          ApiConstants.getPetScans(pet['id']),
          queryParameters: {'limit': 5},
        );
        
        if (response.statusCode == 200) {
          final scans = List<Map<String, dynamic>>.from(response.data['scans'] ?? []);
          _latestScans.addAll(scans);
        }
      }
      
      // Sort by timestamp
      _latestScans.sort((a, b) {
        final timestampA = DateTime.tryParse(a['timestamp'] ?? '') ?? DateTime(2000);
        final timestampB = DateTime.tryParse(b['timestamp'] ?? '') ?? DateTime(2000);
        return timestampB.compareTo(timestampA);
      });
      
      // Keep only the latest 10
      if (_latestScans.length > 10) {
        _latestScans = _latestScans.sublist(0, 10);
      }
      
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadPetScans(String petId) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.get(ApiConstants.getPetScans(petId));
      
      if (response.statusCode == 200) {
        _scans = List<Map<String, dynamic>>.from(response.data['scans'] ?? []);
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to load scans');
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadAllScans() async {
    try {
      _setLoading(true);
      _error = null;
      
      _scans = [];
      
      // Load scans for all pets
      for (final pet in _userPets) {
        final response = await _apiService.get(ApiConstants.getPetScans(pet['id']));
        
        if (response.statusCode == 200) {
          final petScans = List<Map<String, dynamic>>.from(response.data['scans'] ?? []);
          // Add pet info to each scan
          for (final scan in petScans) {
            scan['pet'] = pet;
          }
          _scans.addAll(petScans);
        }
      }
      
      // Sort by timestamp
      _scans.sort((a, b) {
        final timestampA = DateTime.tryParse(a['timestamp'] ?? '') ?? DateTime(2000);
        final timestampB = DateTime.tryParse(b['timestamp'] ?? '') ?? DateTime(2000);
        return timestampB.compareTo(timestampA);
      });
      
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadScanDetails(String scanId) async {
    try {
      _setLoading(true);
      _error = null;
      
      // Find scan in existing data
      _selectedScan = _scans.firstWhere(
        (scan) => scan['id'] == scanId,
        orElse: () => _latestScans.firstWhere(
          (scan) => scan['id'] == scanId,
          orElse: () => {},
        ),
      );
      
      if (_selectedScan!.isEmpty) {
        throw Exception('Scan not found');
      }
      
      notifyListeners();
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  Future<Map<String, dynamic>> scanQRCode(String qrCodeString) async {
    try {
      final response = await _apiService.get(
        ApiConstants.scanQrCode(qrCodeString),
      );
      
      if (response.statusCode == 200) {
        return response.data;
      } else {
        throw Exception(response.data['message'] ?? 'Failed to scan QR code');
      }
    } catch (e) {
      throw e;
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}