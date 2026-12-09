import '../model/player_answer.dart';
import '../model/question.dart';
import '../model/quiz.dart';

class QuizService {
  late final Quiz quiz;
  final Map<String, PlayerAnswer> _playerAnswers = {};

  List<PlayerAnswer> get playerAnswers => List.unmodifiable(
    quiz.questions.map((question) => _playerAnswers[question.id]).nonNulls,
  );

  int get score => _playerAnswers.values.where((answer) => answer.isCorrect).length;

  void setPlayerAnswer(String questionId, String selectedAnswer) {
    final question = quiz.questions.firstWhere((item) => item.id == questionId);

    _playerAnswers[questionId] = PlayerAnswer(
      question: question,
      selectedAnswer: selectedAnswer,
    );
  }

  void resetAnswers() => _playerAnswers.clear();

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: "best-teacher",
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: "best-color",
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }
}
