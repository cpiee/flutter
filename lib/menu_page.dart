import 'package:flutter/material.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('MENU BÀI TẬP')),
      body: ListView(
        children: [
          _item(context, 'Welcome Screen', '/welcome'),
          _item(context, 'Bài tập 1', '/baitap'),
          _item(context, 'Bài tập 2', '/baitapp'),
          _item(context, 'Classroom', '/classroom'),
          _item(context, 'Form đăng ký', '/dangky'),
          _item(context, 'Form đăng nhập', '/dangnhap'),
          _item(context, 'Thực hành 0', '/th0'),
          _item(context, 'Thực hành 1', '/th1'),
          _item(context, 'Thực hành 2', '/th2'),
          _item(context, 'Product', '/product'),
          _item(context, 'Routing', '/news'),
          _item(context, 'Login', '/login'),
          _item(context, 'Booking', '/booking'),
          _item(context, 'Random Background', '/randombg'),
        ],
      ),
    );
  }

  Widget _item(BuildContext context, String title, String route) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.play_arrow),
        onTap: () => Navigator.pushNamed(context, route),
      ),
    );
  }
}
