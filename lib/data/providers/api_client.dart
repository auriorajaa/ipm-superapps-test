// Kelas untuk HTTP calls (Dio/http)

import 'package:dio/dio.dart';
import 'package:testing_project/core/constants/api_constants.dart';

class ApiClient {
  late final Dio _dio;

  ApiClient() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectionTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
      ),
    );

    // Interceptors for logging
    _dio.interceptors.add(
      LogInterceptor(
        requestBody: true,
        responseBody: true,
        error: true,
        requestHeader: true,
        responseHeader: false,
      ),
    );
  }

  // POST Login
  Future<Map<String, dynamic>> postLogin({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.loginEndpoint,
        data: {
          "email": email,
          "password": password,
        },
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        return response.data as Map<String, dynamic>;
      } else {
        throw Exception("Login failed with status: ${response.statusCode}");
      }
    } on DioException catch (e) {
      if (e.type == DioExceptionType.connectionTimeout) {
        throw Exception("Connection timeout. Please check your internet connection.");
      } else if (e.type == DioExceptionType.receiveTimeout) {
        throw Exception("Server took long to respond.");
      } else if (e.response != null) {
        // Server respond with error
        final statusCode = e.response?.statusCode;

        if (statusCode == 401) {
          throw Exception("Invalid username or password.");
        } else if (statusCode == 404) {
          throw Exception("Server endpoint not found.");
        } else {
          throw Exception("Server error: ${e.response?.data ?? "Unknown error"}");
        }
      } else {
        throw Exception("Network error. Please check your connection.");
      }
    } catch (e) {
      throw Exception("Unexpected error: $e");
    }
  }

  // Set auth token for requests
  void setAuthToken(String token) {
    _dio.options.headers["Authorization"] = "Bearer $token";
  }

  // Remove auth
  void removeAuthToken() {
    _dio.options.headers.remove("Authorization");
  }
}
