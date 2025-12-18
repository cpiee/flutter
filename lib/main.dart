import 'package:flutter/material.dart';

import 'welcomescreen.dart';
import 'baitap.dart';
import 'baitapp.dart';
import 'classroom.dart';
import 'Formdangky.dart';
import 'Formdangnhap.dart';
import 'thuchanh0.dart';
import 'thuchanh1.dart';
import 'thuchanh2.dart';
import 'my_product.dart';
import 'routing/news_list_screen.dart';
import 'login_page.dart';
import 'booking.dart';
import 'menu_page.dart';
import 'random_background.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const MenuPage(),
      routes: {
        '/welcome': (_) =>  WelcomeScreen(),
        '/baitap': (_) => const Myhome(),
        '/baitapp': (_) => const Myplace(),
        '/classroom': (_) => const CourseListPage(),
        '/dangky': (_) => const Formdangky(),
        '/dangnhap': (_) => const Formdangnhap(),
        '/th0': (_) => const ChangeColor(),
        '/th1': (_) => const CounterApp(),
        '/th2': (_) => const CountdownApp(),
        '/product': (_) => const MyProduct(),
        '/news': (_) =>  NewsListScreen(),
        '/login': (_) => const LoginPage(),
        '/booking': (_) => BookingListScreen(),
        '/randombg': (_) => const RandomBackgroundScreen(),
      },
    );
  }
}
