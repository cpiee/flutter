import 'package:flutter/material.dart';

class Myplace extends StatelessWidget {
  const Myplace({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody(),
    );
  }

  Widget myBody() {
    return SingleChildScrollView( 
      child: Column(
        children: [
          block1(),
          block2(),
          block3(),
          block4(),
        ],
      ),
    );
  }

  Widget block1() {
    return Image.network(
      "https://images.unsplash.com/photo-1694003260394-f83cf50c93a3?q=80&w=870",
      height: 250, // ✅ GIỚI HẠN CHIỀU CAO
      width: double.infinity,
      fit: BoxFit.cover,
    );
  }

  Widget block2() {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "ahhahaahah",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text("anh jack 5 trieu"),
            ],
          ),
          Row(
            children: const [
              Icon(Icons.star, color: Colors.red),
              Text("41"),
            ],
          ),
        ],
      ),
    );
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: const [
          Column(
            children: [
              Icon(Icons.call, color: Colors.blue),
              Text("CALL", style: TextStyle(color: Colors.blue)),
            ],
          ),
          Column(
            children: [
              Icon(Icons.near_me, color: Colors.blue),
              Text("ROUTE", style: TextStyle(color: Colors.blue)),
            ],
          ),
          Column(
            children: [
              Icon(Icons.share, color: Colors.blue),
              Text("SHARE", style: TextStyle(color: Colors.blue)),
            ],
          ),
        ],
      ),
    );
  }

  Widget block4() {
    return const Padding(
      padding: EdgeInsets.all(32),
      child: Text(
        "anh jack la mot ca si vo cung noi tieng tren the gioi, anh co giong hat rat hay va luon chinh phuc duoc cac fan ham mo cua minh. nhung khong phai ai cung biet ve cuoc doi cua anh, nhung nhung ai da tung nghe anh hat thi deu phai me",
        style: TextStyle(fontSize: 16),
      ),
    );
  }
}
