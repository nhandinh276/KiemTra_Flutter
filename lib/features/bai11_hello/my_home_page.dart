// lib/features/bai11_hello/my_home_page.dart
import 'package:flutter/material.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Center(
          child: Text(
            "Xin chào mọi người!",
            style: TextStyle(fontSize: 30, color: Colors.red),
          ),
        ),
        Icon(
          Icons.heart_broken,
          size: 40,
          color: const Color.fromARGB(255, 153, 71, 99),
        ),
        Text(
          "Moblie",
          style: TextStyle(
            color: const Color.fromARGB(255, 51, 113, 164),
            fontSize: 30,
          ),
        ),
      ],
    );
  }
}
