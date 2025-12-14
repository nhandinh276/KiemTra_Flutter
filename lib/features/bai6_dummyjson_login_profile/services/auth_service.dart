// lib/features/bai6_dummyjson_login_profile/services/auth_service.dart
import 'dart:convert';
import 'package:http/http.dart' as http;

class AuthResult {
  final String token;
  final Map<String, dynamic> userData;

  AuthResult({required this.token, required this.userData});
}

class AuthService {
  static const String _baseUrl = 'https://dummyjson.com';

  Future<AuthResult> login({
    required String username,
    required String password,
  }) async {
    // 1. Gọi /auth/login
    final loginUri = Uri.parse('$_baseUrl/auth/login');

    final loginResponse = await http.post(
      loginUri,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'username': username.trim(),
        'password': password,
        'expiresInMins': "30", // CHUỖI theo thông tin mới
      }),
    );

    print('LOGIN STATUS: ${loginResponse.statusCode}');
    print('LOGIN BODY: ${loginResponse.body}');

    if (loginResponse.statusCode != 200) {
      throw Exception('Đăng nhập thất bại: ${loginResponse.body}');
    }

    final dynamic rawLogin = jsonDecode(loginResponse.body);
    if (rawLogin is! Map<String, dynamic>) {
      throw Exception('Phản hồi /auth/login không phải JSON object: $rawLogin');
    }

    final Map<String, dynamic> loginData = rawLogin;
    final dynamic tokenDynamic = loginData['token'];

    if (tokenDynamic == null ||
        tokenDynamic is! String ||
        tokenDynamic.isEmpty) {
      throw Exception('Không nhận được token từ server: $loginData');
    }

    final String token = tokenDynamic;

    // 2. Gọi /auth/me với header Authorization: <token>
    final meUri = Uri.parse('$_baseUrl/auth/me');
    final meResponse = await http.get(
      meUri,
      headers: {
        'Authorization': token, // KHÔNG dùng Bearer
        'Accept': 'application/json',
      },
    );

    print('ME STATUS: ${meResponse.statusCode}');
    print('ME BODY: ${meResponse.body}');

    if (meResponse.statusCode != 200) {
      throw Exception('Lấy thông tin người dùng thất bại: ${meResponse.body}');
    }

    final dynamic rawMe = jsonDecode(meResponse.body);
    if (rawMe is! Map<String, dynamic>) {
      throw Exception('Phản hồi /auth/me không phải JSON object: $rawMe');
    }

    final Map<String, dynamic> meData = rawMe;

    return AuthResult(token: token, userData: meData);
  }
}
