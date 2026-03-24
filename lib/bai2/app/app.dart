import 'package:flutter/material.dart';
import '../views/profile_screen.dart';

class Bai2 extends StatelessWidget {
  const Bai2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Thông Tin Cá Nhân',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.grey),
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}