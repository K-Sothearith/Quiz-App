import 'package:flutter/material.dart';

import '../../model/player_answer.dart';
import '../theme/theme.dart';

class QuestionResultCard extends StatelessWidget {
  const QuestionResultCard({super.key, required this.answer});

  final PlayerAnswer answer;

  @override
  Widget build(BuildContext context) {
    final color = answer.isCorrect ? AppTheme.goodAnswer : AppTheme.badAnswer;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color,
              child: Icon(
                answer.isCorrect ? Icons.check : Icons.close,
                color: Colors.white
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    answer.question.title,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'Your answer: ${answer.selectedAnswer}',
                    style: TextStyle(color: color),
                  ),
                  Text('Right answer: ${answer.question.goodAnswer}'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
