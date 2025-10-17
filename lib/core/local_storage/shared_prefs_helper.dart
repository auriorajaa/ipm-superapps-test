// Utility untuk menyimpan token

import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  static const String _tokenKey = 'auth_token';

  // Save auth token
  static Future<bool> saveToken(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      return await prefs.setString(_tokenKey, token);
    } catch (e) {
      throw Exception("Failed to save token: $e");
    }
  }

  // Get auth token
  static Future<String?> getToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      return prefs.getString(_tokenKey);
    } catch (e) {
      throw Exception("Failed to get token: $e");
    }
  }

  // Remove auth token
  static Future<bool> removeToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      return await prefs.remove(_tokenKey);
    } catch (e) {
      throw Exception("Failed to remove token: $e");
    }
  }

  // Check if token exists
  static Future<bool> hasToken() async {
    try {
      final token = await getToken();

      return token != null && token.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
