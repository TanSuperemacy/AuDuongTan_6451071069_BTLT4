import 'package:flutter/material.dart';
import '../views/survey_screen.dart';

class Bai3 extends StatelessWidget {
  const Bai3({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Survey',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF2196F3)),
        useMaterial3: true,
      ),
      home: const SurveyScreen(),
    );
  }
}