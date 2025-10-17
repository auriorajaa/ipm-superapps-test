// URL untuk Endpoint API

class ApiConstants {
  // Base url
  static const String baseUrl = "http://localhost:3000";

  // API version
  static const String apiVersion = "/api/v1";

  // Endpoints
  static const String loginEndpoint = "$apiVersion/auth/login";

  // Full url
  static String get loginUrl => "$baseUrl$loginEndpoint";

  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 60);
  static const Duration receiveTimeout = Duration(seconds: 60);
}