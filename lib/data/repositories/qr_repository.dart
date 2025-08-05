// import '../../domain/entities/qr_code.dart';
// import '../datasources/remote/qr_remote_datasource.dart';
// import '../datasources/local/local_storage.dart';
// import '../models/qr_code_model.dart';

// class QrRepository {
//   final QrRemoteDataSource _remoteDataSource;
//   final LocalStorage _localStorage;

//   QrRepository(this._remoteDataSource, this._localStorage);

//   Future<List<QrCode>> getQrCodes() async {
//     try {
//       final List<QrCodeModel> qrCodeModels = await _remoteDataSource.getQrCodes();
//       return qrCodeModels.map((model) => model.toEntity()).toList();
//     } catch (e) {
//       throw Exception('Failed to get QR codes: $e');
//     }
//   }

//   Future<QrCode> getQrCodeById(String qrCodeId) async {
//     try {
//       final QrCodeModel qrCodeModel = await _remoteDataSource.getQrCodeById(qrCodeId);
//       return qrCodeModel.toEntity();
//     } catch (e) {
//       throw Exception('Failed to get QR code: $e');
//     }
//   }

//   Future<QrCode> createQrCode(Map<String, dynamic> qrCodeData) async {
//     try {
//       final QrCodeModel qrCodeModel = await _remoteDataSource.createQrCode(qrCodeData);
//       return qrCodeModel.toEntity();
//     } catch (e) {
//       throw Exception('Failed to create QR code: $e');
//     }
//   }

//   Future<QrCode> updateQrCode(String qrCodeId, Map<String, dynamic> qrCodeData) async {
//     try {
//       final QrCodeModel qrCodeModel = await _remoteDataSource.updateQrCode(qrCodeId, qrCodeData);
//       return qrCodeModel.toEntity();
//     } catch (e) {
//       throw Exception('Failed to update QR code: $e');
//     }
//   }

//   Future<void> deleteQrCode(String qrCodeId) async {
//     try {
//       await _remoteDataSource.deleteQrCode(qrCodeId);
//     } catch (e) {
//       throw Exception('Failed to delete QR code: $e');
//     }
//   }

//   Future<QrCode> scanQrCode(String qrCodeData) async {
//     try {
//       final QrCodeModel qrCodeModel = await _remoteDataSource.scanQrCode(qrCodeData);
//       return qrCodeModel.toEntity();
//     } catch (e) {
//       throw Exception('Failed to scan QR code: $e');
//     }
//   }

//   Future<List<QrCode>> getScanHistory() async {
//     try {
//       final List<QrCodeModel> qrCodeModels = await _remoteDataSource.getScanHistory();
//       return qrCodeModels.map((model) => model.toEntity()).toList();
//     } catch (e) {
//       throw Exception('Failed to get scan history: $e');
//     }
//   }

//   Future<QrCode> generateQrCodeForPet(String petId) async {
//     try {
//       final QrCodeModel qrCodeModel = await _remoteDataSource.generateQrCodeForPet(petId);
//       return qrCodeModel.toEntity();
//     } catch (e) {
//       throw Exception('Failed to generate QR code: $e');
//     }
//   }

//   Future<List<QrCode>> getQrCodesByPet(String petId) async {
//     try {
//       final List<QrCodeModel> qrCodeModels = await _remoteDataSource.getQrCodesByPet(petId);
//       return qrCodeModels.map((model) => model.toEntity()).toList();
//     } catch (e) {
//       throw Exception('Failed to get QR codes for pet: $e');
//     }
//   }
// }
