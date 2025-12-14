// lib/features/bai6_dummyjson_login_profile/screens/profile_page.dart
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ProfilePage extends StatefulWidget {
  final String token; // token dạng raw như bạn gửi

  const ProfilePage({super.key, required this.token});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  Map<String, dynamic>? user;
  String? error;

  Future<void> loadProfile() async {
    final uri = Uri.parse("https://dummyjson.com/auth/me");

    final response = await http.get(
      uri,
      headers: {
        // THEO THÔNG TIN MỚI: chỉ gửi token trực tiếp
        "Authorization": widget.token,
      },
    );

    if (response.statusCode == 200) {
      setState(() {
        user = jsonDecode(response.body) as Map<String, dynamic>;
        error = null;
      });
    } else {
      setState(() {
        error = "Lấy thông tin profile thất bại: ${response.statusCode}";
      });
    }
  }

  @override
  void initState() {
    super.initState();
    loadProfile();
  }

  @override
  Widget build(BuildContext context) {
    if (error != null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Profile")),
        body: Center(child: Text(error!)),
      );
    }

    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    // LẤY image an toàn
    final String? imageUrl = user!["image"] as String?;
    final String firstName = (user!["firstName"] ?? "") as String;
    final String lastName = (user!["lastName"] ?? "") as String;
    final String email = (user!["email"] ?? "") as String;
    final String gender = (user!["gender"] ?? "") as String;

    return Scaffold(
      appBar: AppBar(title: const Text("Profile")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            if (imageUrl != null && imageUrl.isNotEmpty)
              CircleAvatar(radius: 50, backgroundImage: NetworkImage(imageUrl))
            else
              const CircleAvatar(radius: 50, child: Icon(Icons.person)),
            const SizedBox(height: 20),
            Text("Name: $firstName $lastName"),
            Text("Email: $email"),
            Text("Gender: $gender"),
          ],
        ),
      ),
    );
  }
}
