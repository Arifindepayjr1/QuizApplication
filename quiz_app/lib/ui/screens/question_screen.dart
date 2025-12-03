import 'package:flutter/material.dart';
import "../../model/quiz.dart";
import "../widgets/choice_button.dart";
import "../widgets/progress_bar.dart";

class QuestionScreen extends StatelessWidget {
  final Question question;
  final int currentIndex;
  final int totalQuestions;
  final String? selectedAnswer;
  final ValueChanged<String> onAnswerSelected;

  const QuestionScreen({
    super.key,
    required this.question,
    required this.currentIndex,
    required this.totalQuestions,
    required this.selectedAnswer,
    required this.onAnswerSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Quiz',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),

      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProgressBar(current: currentIndex + 1, total: totalQuestions),
            const SizedBox(height: 20),

            Text(
              "Question ${currentIndex + 1} of $totalQuestions",
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey.shade600,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 12),

            // Question card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 18),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black,
                    blurRadius: 6,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                question.question,
                style: const TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Choices list
            Expanded(
              child: ListView.builder(
                itemCount: question.answerChoices.length,
                itemBuilder: (context, index) {
                  final choice = question.answerChoices[index];
                  final isSelected = selectedAnswer == choice;

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 14.0),
                    child: ChoiceButton(
                      choice: choice,
                      isSelected: isSelected,
                      onTap: () => onAnswerSelected(choice),
                    ),
                  );
                },
              ),
            ),

            // Footer message
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: selectedAnswer != null
                    ? Colors.green.shade100
                    : Colors.amber.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                selectedAnswer != null
                    ? "Great! Moving to the next question..."
                    : "Please choose an answer to continue",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: selectedAnswer != null
                      ? Colors.green.shade700
                      : Colors.amber.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
