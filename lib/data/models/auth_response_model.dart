// // lib/data/models/auth_response_model.dart

// import 'package:pettrack_frontend/data/models/user_model.dart';

// class AuthResponseModel {
//   final String token;
//   final String? refreshToken;
//   final UserModel user;
//   final bool isNewUser;

//   AuthResponseModel({
//     required this.token,
//     this.refreshToken,
//     required this.user,
//     required this.isNewUser,
//   });

//   factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
//     return AuthResponseModel(
//       token: json['token'] ?? '',
//       refreshToken: json['refreshToken'],
//       user: UserModel.fromJson(json['user'] ?? {}),
//       isNewUser: json['isNewUser'] ?? false,
//     );
//   }

//   Map<String, dynamic> toJson() {
//     return {
//       'token': token,
//       'refreshToken': refreshToken,
//       'user': user.toJson(),
//       'isNewUser': isNewUser,
//     };
//   }
// }
// lib/data/models/auth_response_model.dart

import 'package:pettrack_frontend/data/models/user_model.dart';

class AuthResponseModel {
  /// Your API’s access token (was `token`)
  final String accessToken;

  /// Optional refresh token
  final String? refreshToken;

  /// The authenticated user
  final UserModel user;

  /// Whether this is a first-time signup
  final bool isNewUser;

  AuthResponseModel({
    required this.accessToken,
    this.refreshToken,
    required this.user,
    required this.isNewUser,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    // If your HTTP library wraps the actual payload under a "data" key:
    final Map<String, dynamic> data = (json['data'] as Map<String, dynamic>?) ?? json;

    // Pull out the fields, throwing if the required ones are missing
    if (data['token'] == null && data['accessToken'] == null) {
      throw FormatException('Missing access token in AuthResponseModel');
    }
    final tokenValue = (data['token'] ?? data['accessToken']) as String;

    final refreshValue = (data['refreshToken'] ?? data['refresh_token']) as String?;

    final userJson = data['user'] as Map<String, dynamic>?;
    if (userJson == null) {
      throw FormatException('Missing user object in AuthResponseModel');
    }

    final isNew = (data['isNewUser'] ?? data['is_new_user']) as bool? ?? false;

    return AuthResponseModel(
      accessToken: tokenValue,
      refreshToken: refreshValue,
      user: UserModel.fromJson(userJson),
      isNewUser: isNew,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'token': accessToken,
      'refreshToken': refreshToken,
      'user': user.toJson(),
      'isNewUser': isNewUser,
    };
  }
}
