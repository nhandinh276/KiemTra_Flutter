import 'dart:math';
import 'package:flutter/material.dart';

class ChangeColorPage extends StatefulWidget {
  const ChangeColorPage({super.key});

  @override
  State<ChangeColorPage> createState() => _ChangeColorPageState();
}

class _ChangeColorPageState extends State<ChangeColorPage> {
  final _random = Random();
  Color _bgColor = const Color(0xFFE91E63);
  String _colorName = 'Hồng';

  final List<(Color, String)> _colors = const [
    (Color(0xFFE91E63), 'Hồng'),
    (Colors.blue, 'Xanh dương'),
    (Colors.green, 'Xanh lá'),
    (Colors.orange, 'Cam'),
    (Colors.deepPurple, 'Tím'),
    (Colors.teal, 'Xanh ngọc'),
  ];

  void _changeColor() {
    final picked = _colors[_random.nextInt(_colors.length)];
    setState(() {
      _bgColor = picked.$1;
      _colorName = picked.$2;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.yellow[700],
        title: const Text(
          'Change Color App',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        color: _bgColor,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Align(
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blueGrey,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 10,
                    ),
                    shape: const StadiumBorder(),
                    elevation: 3,
                  ),
                  onPressed: _changeColor,
                  child: const Text('Change Color'),
                ),
                const SizedBox(height: 8),
                Text(
                  _colorName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    shadows: [
                      Shadow(
                        color: Colors.black54,
                        blurRadius: 4,
                        offset: Offset(0, 1),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
