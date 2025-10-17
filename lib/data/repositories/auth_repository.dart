// Service Layer (Login logic)

import 'package:testing_project/core/local_storage/shared_prefs_helper.dart';
import 'package:testing_project/data/models/auth_models.dart';
import 'package:testing_project/data/models/user_model.dart';
import 'package:testing_project/data/providers/api_client.dart';

class AuthRepository {
  final ApiClient apiClient;

  AuthRepository({required this.apiClient});

  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      // Call API
      final response = await apiClient.postLogin(
          email: email,
          password: password
      );

      // Parse response
      final loginResponse = LoginResponseModel.fromJson(response);

      // Check status
      if (loginResponse.status != "success") {
        throw Exception("Login failed: ${loginResponse.message}");
      }

      // Save token to local storage
      final token = loginResponse.data.token;
      await SharedPrefsHelper.saveToken(token);

      // Set token in API client for request
      apiClient.setAuthToken(token);

      // Return user
      return loginResponse.data.user;
    } catch (e) {
      throw Exception("Authentication failed: $e");
    }
  }

  Future<void> logout() async {
    try {
      // Remove token from local storage
      await SharedPrefsHelper.removeToken();

      // Remove token from API client
      apiClient.removeAuthToken();
    } catch (e) {
      throw Exception("Logout failed: $e");
    }
  }

  Future<bool> isAuthenticated() async {
    try {
      return await SharedPrefsHelper.hasToken();
    } catch (e) {
      return false;
    }
  }
}