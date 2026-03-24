import 'package:flutter/material.dart';
import '../views/appointment_screen.dart';

class Bai4 extends StatelessWidget {
  const Bai4({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Đặt Lịch Hẹn',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF37474F)),
        useMaterial3: true,
      ),
      home: const AppointmentScreen(),
    );
  }
}