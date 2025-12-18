import 'dart:async';
import 'package:flutter/material.dart';

class CountdownApp extends StatelessWidget {
  const CountdownApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bộ đếm thời gian',
      debugShowCheckedModeBanner: false,
      home: const CountdownTimerScreen(),
    );
  }
}

class CountdownTimerScreen extends StatefulWidget {
  const CountdownTimerScreen({super.key});

  @override
  State<CountdownTimerScreen> createState() => _CountdownTimerScreenState();
}

class _CountdownTimerScreenState extends State<CountdownTimerScreen> {
  TextEditingController timeController = TextEditingController();
  Timer? _timer;
  int remainingSeconds = 0;
  bool isRunning = false;

  @override
  void dispose() {
    _timer?.cancel(); // 🔸 tránh rò rỉ bộ nhớ
    timeController.dispose();
    super.dispose();
  }

  void startCountdown() {
    if (isRunning) return;
    final input = int.tryParse(timeController.text);
    if (input == null || input <= 0) return;

    setState(() {
      remainingSeconds = input;
      isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (remainingSeconds > 0) {
        setState(() {
          remainingSeconds--;
        });
      } else {
        timer.cancel();
        setState(() {
          isRunning = false;
        });
        _showEndDialog();
      }
    });
  }

  void stopCountdown() {
    _timer?.cancel();
    setState(() {
      isRunning = false;
    });
  }

  void _showEndDialog() {
  showDialog(
    context: context,
    barrierDismissible: false, // không bấm ra ngoài
    builder: (_) => AlertDialog(
      title: const Text('⏰ Hết thời gian!'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context); // đóng dialog
            setState(() {
              remainingSeconds = 0; // reset về 00:00
              isRunning = false;
              timeController.clear(); // xoá input (tuỳ thích)
            });
          },
          child: const Text('OK'),
        )
      ],
    ),
  );
}

  String formatTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bộ đếm thời gian'),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Nhập số giây cần đếm:', style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            TextField(
              controller: timeController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Ví dụ: 10',
              ),
            ),
            const SizedBox(height: 30),
            Text(
              formatTime(remainingSeconds),
              style: const TextStyle(
                fontSize: 60,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: startCountdown,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                  ),
                  child: const Text('Bắt đầu'),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: stopCountdown,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
                  ),
                  child: const Text('Dừng'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
