import 'question.dart';

class PlayerAnswer {
  const PlayerAnswer({required this.question, required this.selectedAnswer});

  final Question question;
  final String selectedAnswer;

  bool get isCorrect => selectedAnswer == question.goodAnswer;
}
