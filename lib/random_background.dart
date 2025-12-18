import 'dart:math';
import 'package:flutter/material.dart';

class RandomBackgroundScreen extends StatefulWidget {
  const RandomBackgroundScreen({super.key});

  @override
  State<RandomBackgroundScreen> createState() =>
      _RandomBackgroundScreenState();
}

class _RandomBackgroundScreenState extends State<RandomBackgroundScreen> {
  Color backgroundColor = Colors.white;
  final Random random = Random();

  void changeColorRandom() {
    setState(() {
      backgroundColor = Color.fromARGB(
        255,
        random.nextInt(256),
        random.nextInt(256),
        random.nextInt(256),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      body: Center(
        child: ElevatedButton(
          onPressed: changeColorRandom,
          child: const Text(
            'Đổi màu',
            style: TextStyle(fontSize: 18),
          ),
        ),
      ),
    );
  }
}
