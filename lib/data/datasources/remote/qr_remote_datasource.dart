import 'package:dio/dio.dart';
import '../../../core/network/api_service.dart';
import '../../../core/constants/api_constants.dart';
import '../../models/qr_code_model.dart';

class QrRemoteDataSource {
  final ApiService _apiService;
  
  QrRemoteDataSource(this._apiService);
  
  Future<List<QrCodeModel>> getQrCodes() async {
    try {
      final response = await _apiService.get(ApiConstants.qrCodes);
      final List<dynamic> qrCodesData = response.data['data'] ?? [];
      return qrCodesData.map((json) => QrCodeModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to get QR codes: $e');
    }
  }
  
  Future<QrCodeModel> getQrCodeById(String qrCodeId) async {
    try {
      final response = await _apiService.get('${ApiConstants.qrCodes}/$qrCodeId');
      return QrCodeModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to get QR code: $e');
    }
  }
  
  Future<QrCodeModel> createQrCode(Map<String, dynamic> qrCodeData) async {
    try {
      final response = await _apiService.post(
        ApiConstants.qrCodes,
        data: qrCodeData,
      );
      return QrCodeModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to create QR code: $e');
    }
  }
  
  Future<QrCodeModel> updateQrCode(String qrCodeId, Map<String, dynamic> qrCodeData) async {
    try {
      final response = await _apiService.put(
        '${ApiConstants.qrCodes}/$qrCodeId',
        data: qrCodeData,
      );
      return QrCodeModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to update QR code: $e');
    }
  }
  
  Future<void> deleteQrCode(String qrCodeId) async {
    try {
      await _apiService.delete('${ApiConstants.qrCodes}/$qrCodeId');
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to delete QR code: $e');
    }
  }
  
  Future<QrCodeModel> scanQrCode(String qrCodeData) async {
    try {
      final response = await _apiService.post(
        '${ApiConstants.qrCodes}/scan',
        data: {'qr_data': qrCodeData},
      );
      return QrCodeModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to scan QR code: $e');
    }
  }
  
  Future<List<QrCodeModel>> getScanHistory() async {
    try {
      final response = await _apiService.get('${ApiConstants.qrCodes}/history');
      final List<dynamic> historyData = response.data['data'] ?? [];
      return historyData.map((json) => QrCodeModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to get scan history: $e');
    }
  }
  
  Future<QrCodeModel> generateQrCodeForPet(String petId) async {
    try {
      final response = await _apiService.post(
        '${ApiConstants.qrCodes}/generate',
        data: {'pet_id': petId},
      );
      return QrCodeModel.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to generate QR code: $e');
    }
  }
  
  Future<List<QrCodeModel>> getQrCodesByPet(String petId) async {
    try {
      final response = await _apiService.get(
        '${ApiConstants.qrCodes}/pet/$petId',
      );
      final List<dynamic> qrCodesData = response.data['data'] ?? [];
      return qrCodesData.map((json) => QrCodeModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to get QR codes for pet: $e');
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
          return Exception('QR code not found: $message');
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
