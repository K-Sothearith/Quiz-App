import 'package:flutter/material.dart';

import '../../../model/player_answer.dart';
import '../../widgets/app_button.dart';
import '../../widgets/question_result_card.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.playerAnswers,
    required this.onReStartPressed,
  });

  final int score;
  final int totalQuestions;
  final List<PlayerAnswer> playerAnswers;
  final VoidCallback onReStartPressed;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(25),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'You got $score on $totalQuestions questions',
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 25, color: Colors.white),
            ),
            const SizedBox(height: 30),
            for (final answer in playerAnswers)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: QuestionResultCard(answer: answer),
              ),
            const SizedBox(height: 18),
            Align(
              child: AppButton(
                'Restart Quiz',
                onTap: onReStartPressed,
                icon: Icons.restart_alt,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
