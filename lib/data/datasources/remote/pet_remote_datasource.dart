import 'package:dio/dio.dart';
import '../../../core/network/api_service.dart';
import '../../../core/constants/api_constants.dart';
import '../../models/pet_model.dart';

class PetRemoteDataSource {
  final ApiService _apiService;
  
  PetRemoteDataSource(this._apiService);
  
  Future<List<PetModel>> getPets() async {
    try {
      final response = await _apiService.get(ApiConstants.petsBase);
      final List<dynamic> petsData = response.data['data'] ?? [];
      return petsData.map((json) => PetModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to get pets: $e');
    }
  }
  
  Future<PetModel> getPetById(String petId) async {
    try {
      final response = await _apiService.get('${ApiConstants.petsBase}/$petId');
      return PetModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to get pet: $e');
    }
  }
  
  Future<PetModel> createPet(Map<String, dynamic> petData) async {
    try {
      final response = await _apiService.post(
        ApiConstants.petsBase,
        data: petData,
      );
      return PetModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to create pet: $e');
    }
  }
  
  Future<PetModel> updatePet(String petId, Map<String, dynamic> petData) async {
    try {
      final response = await _apiService.put(
        '${ApiConstants.petsBase}/$petId',
        data: petData,
      );
      return PetModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to update pet: $e');
    }
  }
  
  Future<void> deletePet(String petId) async {
    try {
      await _apiService.delete('${ApiConstants.petsBase}/$petId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to delete pet: $e');
    }
  }
  
  Future<PetModel> uploadPetImage(String petId, String imagePath) async {
    try {
      final formData = FormData.fromMap({
        'image': await MultipartFile.fromFile(imagePath),
      });
      
      final response = await _apiService.post(
        '${ApiConstants.petsBase}/$petId/image',
        data: formData,
      );
      return PetModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to upload pet image: $e');
    }
  }
  
  Future<List<PetModel>> searchPets(String query) async {
    try {
      final response = await _apiService.get(
        '${ApiConstants.petsBase}/search',
        queryParameters: {'q': query},
      );
      final List<dynamic> petsData = response.data['data'] ?? [];
      return petsData.map((json) => PetModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to search pets: $e');
    }
  }
  
  Future<List<PetModel>> getPetsByCategory(String category) async {
    try {
      final response = await _apiService.get(
        '${ApiConstants.petsBase}/category/$category',
      );
      final List<dynamic> petsData = response.data['data'] ?? [];
      return petsData.map((json) => PetModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to get pets by category: $e');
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
          return Exception('Pet not found: $message');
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
