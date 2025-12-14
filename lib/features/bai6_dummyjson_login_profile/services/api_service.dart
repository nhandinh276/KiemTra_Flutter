// lib/features/bai6_dummyjson_login_profile/services/api_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = "https://dummyjson.com";

  /// Login -> trả về accessToken
  static Future<String> login({
    required String username,
    required String password,
    int expiresInMins = 30,
  }) async {
    final url = Uri.parse("$baseUrl/auth/login");

    final res = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": username,
        "password": password,
        "expiresInMins": expiresInMins, // để int cho chuẩn
      }),
    );

    if (res.statusCode == 200) {
      final data = jsonDecode(res.body);
      // DummyJSON trả accessToken (và refreshToken)
      return data["accessToken"] as String;
    } else {
      // Parse message cho dễ hiểu
      try {
        final data = jsonDecode(res.body);
        throw Exception(data["message"] ?? "Login failed");
      } catch (_) {
        throw Exception("Login failed (${res.statusCode})");
      }
    }
  }

  /// Lấy user profile theo token
  static Future<Map<String, dynamic>> getMe(String token) async {
    final url = Uri.parse("$baseUrl/auth/me");

    final res = await http.get(
      url,
      headers: {
        "Content-Type": "application/json",
        // Theo chuẩn DummyJSON: Bearer token
        "Authorization": "Bearer $token",
      },
    );

    if (res.statusCode == 200) {
      return jsonDecode(res.body) as Map<String, dynamic>;
    } else {
      try {
        final data = jsonDecode(res.body);
        throw Exception(data["message"] ?? "Get profile failed");
      } catch (_) {
        throw Exception("Get profile failed (${res.statusCode})");
      }
    }
  }
}
