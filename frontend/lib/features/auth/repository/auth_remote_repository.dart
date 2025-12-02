import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:frontend/features/auth/data/token_storage.dart';
import 'package:frontend/models/user_model.dart';
import 'package:frontend/services/dio_client.dart';

class AuthRemoteRepository {
  final Dio dio;
  final TokenStorage storage;

  AuthRemoteRepository(this.dio, this.storage);

  Future<UserModel> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final response = await DioClient().dio.post(
        "/auth/register",
        data: jsonEncode({
          "username": name,
          "email": email,
          "password": password,
        }),
      );

      if (response.statusCode == 201) {
        print(response.data);
        //final token = response.data["token"];
        //await storage.saveToken(token);
        return UserModel.fromMap(response.data);
      }
    } on DioException catch (e) {
      if (e.response != null) {
        print("Error response: ${e.response?.data}");
        throw Exception(e.response?.data["message"] ?? "Unknown error");
      } else {
        print("Dio error: ${e.message}");
        throw Exception("Network error: ${e.message}");
      }
    } catch (e) {
      print("Unexpected error: $e");
      throw Exception("Unexpected error: $e");
    }
    throw Exception("Failed to sign up user");
  }

  Future<String> login(String email, String password) async {
    final response = await dio.post(
      "/auth/login",
      data: {"email": email, "password": password},
    );
    print(response.data);
    final token = response.data["access_token"] as String;
    await storage.saveToken(token);

    return token;
  }

  Future<String?> tryAutoLogin() async {
    return await storage.getToken();
  }

  Future<void> logout() async {
    await storage.clearToken();
  }

}
