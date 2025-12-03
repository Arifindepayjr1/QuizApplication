import 'package:flutter/material.dart';
import './ui/quiz_app.dart';

void main() {
  runApp(QuizApp());
}

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: const QuizHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}