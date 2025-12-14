// lib/features/bai6_dummyjson_login_profile/screens/profile_screen.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services/api_service.dart';
import 'login_screen.dart';

class ProfileScreen extends StatefulWidget {
  final String token;
  const ProfileScreen({super.key, required this.token});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _loading = true;
  String? _error;
  Map<String, dynamic>? _user;

  @override
  void initState() {
    super.initState();
    _fetchMe();
  }

  Future<void> _fetchMe() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    try {
      final me = await ApiService.getMe(widget.token);
      setState(() => _user = me);
    } catch (e) {
      setState(() => _error = e.toString().replaceFirst("Exception: ", ""));
    } finally {
      setState(() => _loading = false);
    }
  }

  Future<void> _logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("accessToken");

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  /// 🔹 NÚT TRỞ VỀ TRANG CHỦ:
  /// Xóa toàn bộ stack và quay về route '/'
  void _goHome() {
    Navigator.of(context).pushNamedAndRemoveUntil('/', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("PROFILE"),
        actions: [
          IconButton(
            onPressed: _logout,
            icon: const Icon(Icons.logout),
            tooltip: "Logout",
          ),
        ],
      ),
      body: Center(
        child: _loading
            ? const CircularProgressIndicator()
            : _error != null
            ? Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _error!,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _fetchMe,
                      child: const Text("Thử lại"),
                    ),
                    const SizedBox(height: 12),
                    TextButton.icon(
                      onPressed: _goHome,
                      icon: const Icon(Icons.home),
                      label: const Text("Về trang chủ"),
                    ),
                  ],
                ),
              )
            : _buildProfile(),
      ),
    );
  }

  Widget _buildProfile() {
    final u = _user!;
    final imageUrl = u["image"] as String?;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Column(
          children: [
            if (imageUrl != null)
              CircleAvatar(radius: 52, backgroundImage: NetworkImage(imageUrl))
            else
              const CircleAvatar(
                radius: 52,
                child: Icon(Icons.person, size: 48),
              ),
            const SizedBox(height: 16),

            Text(
              "${u["firstName"] ?? ""} ${u["lastName"] ?? ""}".trim(),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),

            Text(
              "@${u["username"]}",
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 16),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  children: [
                    _row("Email", u["email"]),
                    _row("Gender", u["gender"]),
                    _row("Phone", u["phone"]),
                    _row("Age", u["age"]?.toString()),
                    _row("Birth Date", u["birthDate"]),
                    _row("University", u["university"]),
                    _row("Address", _formatAddress(u["address"])),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            // NÚT VỀ TRANG CHỦ
            ElevatedButton.icon(
              onPressed: _goHome,
              icon: const Icon(Icons.home),
              label: const Text("Về trang chủ"),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(String label, dynamic value) {
    if (value == null || value.toString().trim().isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(child: Text(value.toString())),
        ],
      ),
    );
  }

  String? _formatAddress(dynamic address) {
    if (address is Map<String, dynamic>) {
      final a = address;
      final parts = [
        a["address"],
        a["city"],
        a["state"],
        a["postalCode"],
      ].where((e) => e != null && e.toString().isNotEmpty).toList();
      return parts.join(", ");
    }
    return null;
  }
}
