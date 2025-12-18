import 'package:flutter/material.dart';

class Myhome extends StatelessWidget {
  const Myhome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: myBody());
  }

  Widget myBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,

      children: [
        Center(
          child: Text(
            'Nhân yêu tất cả các em',
            style: TextStyle(
              fontSize: 30,
              color: const Color.fromARGB(255, 210, 31, 162),
            ),
            textAlign: TextAlign.center,
          ),
        ),
        Center(
          child: Icon(
            Icons.heart_broken,
            size: 200,
            color: const Color.fromARGB(255, 220, 36, 12),
          ),
        ),
        Center(child: Text("xin chào tất cả bé yêu")),
      ],
    );
  }
}