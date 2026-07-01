import 'package:progressive_byte/features/auth/data/models/user_model.dart';

class AuthResponseModel {
  final String? accessToken;
  final String? refreshToken;
  final int? expiresIn;
  final UserModel? user;
  final ErrorModel? error;

  AuthResponseModel({
    this.accessToken,
    this.refreshToken,
    this.expiresIn,
    this.user,
    this.error,
  });

  factory AuthResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthResponseModel(
      accessToken: json['access_token'] as String?,
      refreshToken: json['refresh_token'] as String?,
      expiresIn: json['expires_in'] as int?,
      user: json['user'] != null
          ? UserModel.fromJson(json['user'] as Map<String, dynamic>)
          : null,
      error: json['error'] != null
          ? ErrorModel.fromJson(json['error'] as Map<String, dynamic>)
          : null,
    );
  }
}

class ErrorModel {
  final String code;
  final String message;

  ErrorModel({required this.code, required this.message});

  factory ErrorModel.fromJson(Map<String, dynamic> json) {
    return ErrorModel(
      code: json['code'] as String,
      message: json['message'] as String,
    );
  }
}
