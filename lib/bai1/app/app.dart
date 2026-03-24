import 'package:flutter/material.dart';
import '../views/register_screen.dart';

class Bai1 extends StatelessWidget {
  const Bai1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Đăng Ký Tài Khoản',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4CAF8C)),
        useMaterial3: true,
      ),
      home: const RegisterScreen(),
    );
  }
}