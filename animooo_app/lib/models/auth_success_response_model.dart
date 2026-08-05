import 'package:animooo_app/models/user_model.dart';

class AuthSuccessResponseModel {
  final num statusCode;
  final String message;
  final String? alert;
  final String? accessToken;
  final String? refreshToken;
  final UserModel user;

  AuthSuccessResponseModel({
    required this.statusCode,
    required this.message,
    this.alert,
    this.accessToken,
    this.refreshToken,
    required this.user,
  });

  factory AuthSuccessResponseModel.fromJson(Map<String, dynamic> json) {
    return AuthSuccessResponseModel(
      statusCode: json['statusCode'],
      message: json['message'],
      alert: json['alert'],
      accessToken: json['access_token'],
      refreshToken: json['refresh_token'],
      user: UserModel.fromJson(json['user']),
    );
  }
}
