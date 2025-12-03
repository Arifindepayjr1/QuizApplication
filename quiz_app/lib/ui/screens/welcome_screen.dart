import 'package:flutter/material.dart';
import "../widgets/app_button.dart";

class WelcomeScreen extends StatelessWidget {
  final VoidCallback onStartQuiz;

  const WelcomeScreen({super.key, required this.onStartQuiz});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xffd9e7ff),
              Color(0xfff3f7ff),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            /// BIG CLEAN TITLE
            const Text(
              'Quiz App',
              style: TextStyle(
                fontSize: 52,
                fontWeight: FontWeight.w800,
                color: Color(0xff1a73e8),
                letterSpacing: 1.2,
              ),
            ),

            const SizedBox(height: 60),

            /// MODERN BUTTON CONTAINER
            Container(
              padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 22),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.85),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: Colors.white.withOpacity(0.6),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 22,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AppButton(
                    text: 'Start',
                    onPressed: onStartQuiz,
                    width: 130,
                    color: Colors.blue.shade700,
                  ),

                  const SizedBox(width: 20),

                  AppButton(
                    text: 'History',
                    onPressed: () {},
                    width: 130,
                    color: Colors.grey.shade700,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
