import '../../model/quiz.dart';

class QuizRepository {
  Future<Quiz> getQuiz() async {
    // Mock data - can be replaced with JSON file loading
    await Future.delayed(const Duration(milliseconds: 500));
    
    return Quiz(
      id: 1,
      questions: [
        Question(
          id: 1,
          question: 'What is the capital City Cambodia?',
          answerChoices: ['Phnom Penh', 'Siem Reap', 'Poi Pet', 'Takeo'],
          correctChoice: 'Phnom Penh',
        ),
        Question(
          id: 2,
          question: 'Who is Kwan?',
          answerChoices: ['Full Stack Developer', 'Actors', 'Docter', 'Artist'],
          correctChoice: 'Artist',
        ),
        Question(
          id: 3,
          question: 'What is 10 + 10?',
          answerChoices: ['19', '20', '21', '22'],
          correctChoice: '20',
        ),
      ],
    );
  }
}