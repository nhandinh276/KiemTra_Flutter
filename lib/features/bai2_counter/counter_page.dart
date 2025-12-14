// lib/features/bai2_counter/screens/bai2_counter_screen.dart
import 'package:flutter/material.dart';

class CounterScreen extends StatefulWidget {
  const CounterScreen({super.key});

  @override
  State<CounterScreen> createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {
  int _counter = 0;

  // MÀU HIỂN THỊ CHO SỐ
  //  > 0  -> XANH
  //  < 0  -> ĐỎ
  //  = 0  -> MÀU ĐEN ĐẬM
  Color get _counterColor {
    if (_counter > 0) return Colors.green;
    if (_counter < 0) return Colors.red;
    return Colors.black87;
  }

  void _increase() {
    setState(() {
      _counter++;
    });
  }

  void _decrease() {
    setState(() {
      _counter--;
    });
  }

  void _reset() {
    setState(() {
      _counter = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7EBFF),
      appBar: AppBar(
        title: const Text("Bộ đếm"),
        centerTitle: false,
        backgroundColor: const Color(0xFF3949AB),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Giá trị hiện tại:",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),

            // GIÁ TRỊ BỘ ĐẾM (Đổi màu theo âm / dương)
            Text(
              _counter.toString(),
              style: TextStyle(
                fontSize: 72,
                fontWeight: FontWeight.bold,
                color: _counterColor,
              ),
            ),

            const SizedBox(height: 32),

            // 3 NÚT: Giảm - Reset - Tăng
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Giảm
                ElevatedButton(
                  onPressed: _decrease,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFF5252),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text("Giảm", style: TextStyle(fontSize: 16)),
                ),

                const SizedBox(width: 16),

                // Reset
                ElevatedButton(
                  onPressed: _reset,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFB0BEC5),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text("Reset", style: TextStyle(fontSize: 16)),
                ),

                const SizedBox(width: 16),

                // Tăng
                ElevatedButton(
                  onPressed: _increase,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF00C853),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                  child: const Text("Tăng", style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
