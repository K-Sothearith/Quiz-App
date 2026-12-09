import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';

import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

enum QuizScreen { welcome, question, result }

class _QuizAppState extends State<QuizApp> {
  QuizScreen screen = QuizScreen.welcome;
  int currentQuestionIndex = 0;

  void onStartPressed() {
    setState(() {
      currentQuestionIndex = 0;
      screen = widget.quizService.quiz.questions.isEmpty ? QuizScreen.result : QuizScreen.question;
    });
  }

  void onAnswerSelected(String answer) {
    final service = widget.quizService;
    final question = service.quiz.questions[currentQuestionIndex];
    service.setPlayerAnswer(question.id, answer);

    setState(() {
      if (currentQuestionIndex + 1 < service.quiz.questions.length) {
        currentQuestionIndex++;
      } else {
        screen = QuizScreen.result;
      }
    });
  }

  void onReStartPressed() {
    widget.quizService.resetAnswers();
    setState(() {
      currentQuestionIndex = 0;
      screen = QuizScreen.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          child: switch (screen) {
            QuizScreen.welcome => WelcomeScreen(
              title: widget.quizService.quiz.title,
              onStartPresssed: onStartPressed,
            ),
            QuizScreen.question => QuestionScreen(
              question: widget.quizService.quiz.questions[currentQuestionIndex],
              onAnswerSelected: onAnswerSelected,
            ),
            QuizScreen.result => ResultScreen(
              score: widget.quizService.score,
              totalQuestions: widget.quizService.quiz.questions.length,
              playerAnswers: widget.quizService.playerAnswers,
              onReStartPressed: onReStartPressed,
            ),
          },
        ),
      ),
    );
  }
}
