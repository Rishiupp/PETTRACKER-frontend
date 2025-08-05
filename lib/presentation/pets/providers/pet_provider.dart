// lib/presentation/pets/providers/pet_provider.dart

import 'package:flutter/foundation.dart';
import '../../../core/network/api_service.dart';
import '../../../core/constants/api_constants.dart';

class PetProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  List<Map<String, dynamic>> _pets = [];
  Map<String, dynamic>? _selectedPet;
  List<Map<String, dynamic>> _speciesBreeds = [];
  List<Map<String, dynamic>> _vaccineTypes = [];
  bool _isLoading = false;
  String? _error;

  List<Map<String, dynamic>> get pets => _pets;
  Map<String, dynamic>? get selectedPet => _selectedPet;
  List<Map<String, dynamic>> get speciesBreeds => _speciesBreeds;
  List<Map<String, dynamic>> get vaccineTypes => _vaccineTypes;
  bool get isLoading => _isLoading;
  String? get error => _error;


  /// Clears any stored error message and notifies listeners.
  void clearError() {
    _error = null;
    notifyListeners();
  }





  Future<void> loadPets() async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.get(ApiConstants.getUserPets);
      
      if (response.statusCode == 200) {
        _pets = List<Map<String, dynamic>>.from(response.data['pets'] ?? []);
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

  Future<void> loadPetById(String petId) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.get(ApiConstants.getPetById(petId));
      
      if (response.statusCode == 200) {
        _selectedPet = response.data;
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to load pet details');
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }
  
  Future<void> createPet(Map<String, dynamic> petData) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.post(
        ApiConstants.createPet,
        data: petData,
      );
      
      if (response.statusCode == 201) {
        await loadPets(); // Reload pets list
      } else {
        throw Exception(response.data['message'] ?? 'Failed to create pet');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> updatePet(String petId, Map<String, dynamic> petData) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.patch(
        ApiConstants.updatePet(petId),
        data: petData,
      );
      
      if (response.statusCode == 200) {
        await loadPets(); // Reload pets list
        if (_selectedPet?['id'] == petId) {
          _selectedPet = response.data;
        }
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to update pet');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> deletePet(String petId) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.delete(ApiConstants.deletePet(petId));
      
      if (response.statusCode == 200) {
        _pets.removeWhere((pet) => pet['id'] == petId);
        if (_selectedPet?['id'] == petId) {
          _selectedPet = null;
        }
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to delete pet');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  Future<void> loadSpeciesAndBreeds() async {
    try {
      _error = null;
      
      final response = await _apiService.get(ApiConstants.speciesBreeds);
      
      if (response.statusCode == 200) {
        _speciesBreeds = List<Map<String, dynamic>>.from(response.data);
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to load species and breeds');
      }
    } catch (e) {
      _error = e.toString();
    }
  }

  Future<void> loadVaccineTypes() async {
    try {
      _error = null;
      
      final response = await _apiService.get(ApiConstants.vaccineTypes);
      
      if (response.statusCode == 200) {
        _vaccineTypes = List<Map<String, dynamic>>.from(response.data);
        notifyListeners();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to load vaccine types');
      }
    } catch (e) {
      _error = e.toString();
    }
  }

  Future<void> addVaccination(String petId, Map<String, dynamic> vaccinationData) async {
    try {
      _setLoading(true);
      _error = null;
      
      final response = await _apiService.post(
        ApiConstants.addVaccinations(petId),
        data: vaccinationData,
      );
      
      if (response.statusCode == 201) {
        // Reload pet details to get updated vaccination info
        await loadPetById(petId);
      } else {
        throw Exception(response.data['message'] ?? 'Failed to add vaccination');
      }
    } catch (e) {
      _error = e.toString();
      throw e;
    } finally {
      _setLoading(false);
    }
  }

  List<String> getBreedsBySpecies(String species) {
    final speciesData = _speciesBreeds.firstWhere(
      (item) => item['species'] == species,
      orElse: () => {},
    );
    return List<String>.from(speciesData['breeds'] ?? []);
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}