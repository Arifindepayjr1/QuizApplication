import 'package:flutter/material.dart';
import "../../model/quiz.dart";
import "../../model/submission.dart";
import "../widgets/app_button.dart";
import "../widgets/score_display.dart";

class ResultScreen extends StatelessWidget {
  final Submission submission;
  final Quiz quiz;
  final VoidCallback onRestart;

  const ResultScreen({
    super.key,
    required this.submission,
    required this.quiz,
    required this.onRestart,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f7fb),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        centerTitle: true,
        automaticallyImplyLeading: false,
        title: const Text(
          "Quiz Results",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 22,
            letterSpacing: 0.4,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// SCORE DISPLAY
            const SizedBox(height: 10),
            Center(
              child: ScoreDisplay(
                score: submission.score,
                total: submission.totalQuestions,
                percentage: submission.percentage,
              ),
            ),

            const SizedBox(height: 24),
            const SizedBox(height: 26),

            Text(
              "Detailed Breakdown",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: Colors.grey.shade900,
              ),
            ),

            const SizedBox(height: 14),

            /// RESULT LIST
            Expanded(
              child: ListView.builder(
                itemCount: quiz.questions.length,
                itemBuilder: (context, index) {
                  final question = quiz.questions[index];
                  final answer = submission.answers.firstWhere(
                    (a) => a.questionId == question.id,
                    orElse: () => Answer(
                      id: -1,
                      questionId: question.id,
                      playerId: submission.playerId,
                      answer: "",
                      isCorrect: false,
                    ),
                  );

                  return _buildResultItem(
                    question: question,
                    userAnswer: answer.answer,
                    isCorrect: answer.isCorrect,
                    index: index,
                  );
                },
              ),
            ),

            const SizedBox(height: 20),

            /// BUTTONS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                AppButton(
                  text: "Restart",
                  onPressed: onRestart,
                  width: 145,
                  color: Colors.green.shade700,
                ),
                AppButton(
                  text: "History",
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Coming soon!")),
                    );
                  },
                  width: 145,
                  color: Colors.blueGrey.shade600,
                ),
              ],
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // --------------------------------------------------------------------------
  // MODERN SCORE MESSAGE — Enhanced Glass + Gradient
  // --------------------------------------------------------------------------

  Widget _buildScoreMessage(BuildContext context) {
    final percentage = submission.percentage;

    String message;
    Color themeColor;

    if (percentage >= 80) {
      message = "Excellent! 🎉";
      themeColor = Colors.greenAccent.shade700;
    } else if (percentage >= 60) {
      message = "Good Job! 👍";
      themeColor = Colors.lightGreen.shade700;
    } else if (percentage >= 40) {
      message = "Keep Going! 💡";
      themeColor = Colors.orange.shade700;
    } else {
      message = "Don't Give Up! 📘";
      themeColor = Colors.red.shade600;
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 350),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 26),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            themeColor.withOpacity(0.16),
            themeColor.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: themeColor.withOpacity(0.25)),
        boxShadow: [
          BoxShadow(
            color: themeColor.withOpacity(0.12),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),

      child: Column(
        children: [
          Text(
            message,
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: themeColor,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 12),

          Text(
            "You answered ${submission.score} out of ${submission.totalQuestions} correctly.",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade800,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------------------------------
  // MODERN RESULT ITEM — Premium Card Look
  // --------------------------------------------------------------------------

  Widget _buildResultItem({
    required Question question,
    required String userAnswer,
    required bool isCorrect,
    required int index,
  }) {
    final successColor = Colors.green.shade700;
    final failColor = Colors.red.shade600;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: (isCorrect ? successColor : failColor).withOpacity(0.25),
          width: 1.3,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// QUESTION
          Text(
            "${index + 1}. ${question.question}",
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Colors.grey.shade900,
              height: 1.4,
            ),
          ),

          const SizedBox(height: 14),

          /// CORRECT ANSWER
          Row(
            children: [
              Icon(Icons.check_circle, color: successColor, size: 20),
              const SizedBox(width: 8),
              Text(
                "Correct: ",
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: successColor,
                ),
              ),
              Expanded(
                child: Text(
                  question.correctChoice,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: successColor,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          /// USER ANSWER
          Row(
            children: [
              Icon(
                isCorrect ? Icons.check_circle : Icons.close_rounded,
                color: isCorrect ? successColor : failColor,
                size: 20,
              ),
              const SizedBox(width: 8),
              const Text(
                "Your Answer: ",
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
              Expanded(
                child: Text(
                  userAnswer.isEmpty ? "Not answered" : userAnswer,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: isCorrect ? successColor : failColor,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
