// import 'package:dartz/dartz.dart';
// import '../../core/errors/exceptions.dart';
// import '../../core/errors/failures.dart';
// import '../../domain/repositories/auth_repository_interface.dart';
// import '../datasources/remote/auth_remote_datasource.dart';
// import '../datasources/local/local_storage.dart';
// import '../models/auth_response_model.dart';

// class AuthRepository implements AuthRepositoryInterface {
//   final AuthRemoteDataSource remoteDataSource;
//   final LocalStorage localStorage;

//   AuthRepository({
//     required this.remoteDataSource,
//     required this.localStorage,
//   });

//   @override
//   Future<Either<Failure, AuthResponseModel>> login(String phoneNumber) async {
//     try {
//       final response = await remoteDataSource.login(phoneNumber);
//       return Right(response);
//     } on ServerException catch (e) {
//       return Left(ServerFailure(message: e.message, error: e));
//     } on NetworkException catch (e) {
//       return Left(NetworkFailure(message: e.message, error: e));
//     } catch (e) {
//       return Left(UnknownFailure(message: e.toString(), error: e));
//     }
//   }

//   @override
//   Future<Either<Failure, AuthResponseModel>> verifyOtp(
//     String phoneNumber,
//     String otp,
//   ) async {
//     try {
//       final response = await remoteDataSource.verifyOtp(phoneNumber, otp);
      
//       // Save tokens and user data
//       await localStorage.saveToken(response.token);
//       if (response.refreshToken != null) {
//         await localStorage.saveRefreshToken(response.refreshToken!);
//       }
//       await localStorage.saveUser(response.user.toJson());
      
//       return Right(response);
//     } on ServerException catch (e) {
//       return Left(ServerFailure(message: e.message, error: e));
//     } on NetworkException catch (e) {
//       return Left(NetworkFailure(message: e.message, error: e));
//     } catch (e) {
//       return Left(UnknownFailure(message: e.toString(), error: e));
//     }
//   }

//   @override
//   Future<Either<Failure, void>> logout() async {
//     try {
//       await remoteDataSource.logout();
//       await localStorage.clearAuth();
//       return const Right(null);
//     } on ServerException catch (e) {
//       // Clear local data even if server call fails
//       await localStorage.clearAuth();
//       return Left(ServerFailure(message: e.message, error: e));
//     } catch (e) {
//       await localStorage.clearAuth();
//       return Left(UnknownFailure(message: e.toString(), error: e));
//     }
//   }

//   @override
//   Future<Either<Failure, bool>> isLoggedIn() async {
//     try {
//       final token = await localStorage.getToken();
//       return Right(token != null);
//     } catch (e) {
//       return const Right(false);
//     }
//   }

//   @override
//   Future<Either<Failure, AuthResponseModel>> refreshToken() async {
//     try {
//       final refreshToken = await localStorage.getRefreshToken();
//       if (refreshToken == null) {
//         return Left(UnauthorizedFailure(message: 'No refresh token found'));
//       }
      
//       final response = await remoteDataSource.refreshToken(refreshToken);
      
//       // Update stored token
//       await localStorage.saveToken(response.token);
      
//       return Right(response);
//     } on UnauthorizedException catch (e) {
//       await localStorage.clearAuth();
//       return Left(UnauthorizedFailure(message: e.message, error: e));
//     } catch (e) {
//       return Left(UnknownFailure(message: e.toString(), error: e));
//     }
//   }
// }
