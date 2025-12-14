import 'dart:async';
import 'package:flutter/material.dart';

class CountdownTimerPage extends StatefulWidget {
  const CountdownTimerPage({super.key});

  @override
  State<CountdownTimerPage> createState() => _CountdownTimerPageState();
}

class _CountdownTimerPageState extends State<CountdownTimerPage> {
  final TextEditingController _controller = TextEditingController(text: '10');
  Timer? _timer;
  int _remaining = 0;

  String get _formatted {
    final m = _remaining ~/ 60;
    final s = _remaining % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  void _start() {
    final input = int.tryParse(_controller.text) ?? 0;
    if (input <= 0) return;
    _timer?.cancel();
    setState(() => _remaining = input);

    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_remaining <= 1) {
        t.cancel();
        setState(() => _remaining = 0);
      } else {
        setState(() => _remaining--);
      }
    });
  }

  void _pause() {
    _timer?.cancel();
  }

  void _reset() {
    _timer?.cancel();
    setState(() => _remaining = 0);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isRunning = _timer?.isActive ?? false;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF3F51B5),
        title: const Text('Bộ đếm thời gian (Countdown Timer)'),
      ),
      body: Container(
        width: double.infinity,
        color: const Color(0xFFFEEFFF),
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 12),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Nhập số giây (ví dụ: 10)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildButton('Bắt đầu', enabled: !isRunning, onTap: _start),
                const SizedBox(width: 12),
                _buildButton('Tạm dừng', enabled: isRunning, onTap: _pause),
                const SizedBox(width: 12),
                _buildButton(
                  'Reset',
                  enabled: true,
                  onTap: _reset,
                  isGrey: true,
                ),
              ],
            ),
            const SizedBox(height: 40),
            Text(
              _formatted,
              style: TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
                color: _remaining == 0 ? Colors.redAccent : Colors.blueAccent,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildButton(
    String label, {
    required VoidCallback onTap,
    bool enabled = true,
    bool isGrey = false,
  }) {
    return SizedBox(
      width: 110,
      height: 40,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: !enabled
              ? Colors.grey.shade300
              : (isGrey ? Colors.grey.shade500 : Colors.white),
          foregroundColor: !enabled ? Colors.grey.shade500 : Colors.blueAccent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 1,
        ),
        onPressed: enabled ? onTap : null,
        child: Text(label),
      ),
    );
  }
}
