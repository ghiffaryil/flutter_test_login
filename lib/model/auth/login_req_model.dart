// To parse this JSON data, do
//
//     final loginReqModel = loginReqModelFromJson(jsonString);

import 'dart:convert';

LoginReqModel loginReqModelFromJson(String str) =>
    LoginReqModel.fromJson(json.decode(str));

String loginReqModelToJson(LoginReqModel data) => json.encode(data.toJson());

class LoginReqModel {
  String username;
  String password;
  int expiresInMins;

  LoginReqModel({
    required this.username,
    required this.password,
    required this.expiresInMins,
  });

  factory LoginReqModel.fromJson(Map<String, dynamic> json) => LoginReqModel(
    username: json["username"],
    password: json["password"],
    expiresInMins: json["expiresInMins"],
  );

  Map<String, dynamic> toJson() => {
    "username": username,
    "password": password,
    "expiresInMins": expiresInMins,
  };
}
