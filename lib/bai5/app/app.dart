import 'package:flutter/material.dart';
import '../views/upload_screen.dart';

class Bai5 extends StatelessWidget {
  const Bai5({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Upload Hồ Sơ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF00695C)),
        useMaterial3: true,
      ),
      home: const UploadScreen(),
    );
  }
}