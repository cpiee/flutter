import 'dart:math';
import 'package:flutter/material.dart';


class ChangeColor extends StatefulWidget {
  const ChangeColor({super.key});

  @override
  State<ChangeColor> createState() => _ChangeColorState();
}

class _ChangeColorState extends State<ChangeColor> {
  Color bgColor = Colors.black;

  final List<Color> colors = [
    Colors.red,
    Colors.green,
    Colors.blue,
    Colors.yellow,
    Colors.orange,
    Colors.purple,
    Colors.brown,
    Colors.cyan,
    Colors.amber,
    Colors.indigo,
  ];

  @override
  void initState() {
    super.initState();
    bgColor = Colors.pink;
  }

  void changeRandomColor() {
    setState(() {
      final random = Random();
      bgColor = colors[random.nextInt(colors.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(title: const Text("Đổi màu ngẫu nhiên")),
      body: Center(
        child: ElevatedButton(
          onPressed: changeRandomColor,

          child: const Text("Đổi màu", style: TextStyle(fontSize: 20)),
        ),
      ),
    );
  }
}