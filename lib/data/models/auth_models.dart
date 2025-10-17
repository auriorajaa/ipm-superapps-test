// Model untuk Login Request/Response

import 'package:testing_project/data/models/user_model.dart';

class LoginDataModel {
  final UserModel user;
  final String token;

  LoginDataModel({
    required this.user,
    required this.token,
  });

  factory LoginDataModel.fromJson(Map<String, dynamic> json) {
    return LoginDataModel(
      user: UserModel.fromJson(json["user"] as Map<String, dynamic>),
      token: json["token"] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "user": user.toJson(),
      "token": token,
    };
  }
}

class LoginResponseModel {
  final String status;
  final String message;
  final LoginDataModel data;

  LoginResponseModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      status: json["status"] as String,
      message: json["message"] as String,
      data: LoginDataModel.fromJson(json["data"] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "status": status,
      "message": message,
      "data": data.toJson(),
    };
  }
}