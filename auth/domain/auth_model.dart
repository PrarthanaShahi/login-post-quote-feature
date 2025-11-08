import 'package:flutter/foundation.dart';
import 'dart:convert';

@immutable
class AuthModel {
  // CRITICAL: Maps the 'token' field received from the API response
  final String accessToken; 
  final String refreshToken;
  final int id;
  final String username;
  final String email;
  final String firstName;
  final String lastName;
  final String gender;
  final String image;

  const AuthModel({
    required this.accessToken,
    required this.refreshToken,
    required this.id,
    required this.username,
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.gender,
    required this.image,
  });

  // Factory to create AuthModel from raw JSON string (used by Loader)
  factory AuthModel.fromRawJson(String str) =>
      AuthModel.fromJson(json.decode(str) as Map<String, dynamic>);

  // Serialization to raw JSON string (used for secure storage)
  String toRawJson() => json.encode(toJson());

  // Factory to create AuthModel from JSON map (Handles API response)
  factory AuthModel.fromJson(Map<String, dynamic> json) => AuthModel(
    // Mapping API 'token' to model 'accessToken'
    accessToken: json["token"] ?? json["accessToken"] ?? "", 
    refreshToken: json["refreshToken"] ?? "",
    id: json["id"] as int,
    username: json["username"] as String,
    email: json["email"] as String,
    firstName: json["firstName"] as String,
    lastName: json["lastName"] as String,
    gender: json["gender"] as String,
    image: json["image"] as String,
  );

  // Serialization to JSON map (used for secure storage)
  Map<String, dynamic> toJson() => {
    "accessToken": accessToken,
    "refreshToken": refreshToken,
    "id": id,
    "username": username,
    "email": email,
    "firstName": firstName,
    "lastName": lastName,
    "gender": gender,
    "image": image,
  };
}
