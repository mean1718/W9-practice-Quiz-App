import 'package:flutter/material.dart';

import '../../model/question.dart';
import '../theme/theme.dart';
// BONUS Detailed results
class QuestionResult extends StatelessWidget {
  const QuestionResult({
    super.key,
    required this.question,
    required this.playerAnswer,
  });

  final Question question;
  final String? playerAnswer;

  bool get isCorrect => playerAnswer == question.goodAnswer;

  @override
  Widget build(BuildContext context) {
    final Color color = isCorrect ? AppTheme.goodAnswer : AppTheme.badAnswer;

    return Container(
      margin: const EdgeInsets.all (20),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFF5F0FA),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // Round icon: check if y right, x if wrong
          CircleAvatar(
            radius: 16,
            backgroundColor: color,
            child: Icon(
              isCorrect ? Icons.check : Icons.close,
              color: Colors.white,
              size: 18,
            ),
          ),
          const SizedBox(width: 12),

          // Texts
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Your answer: ${playerAnswer ?? "-"}',
                  style: TextStyle(color: color, fontSize: 12),
                ),
                // Show the right answer only when the player was wrong
                if (!isCorrect)
                  Text(
                    'Right answer: ${question.goodAnswer}',
                    style: const TextStyle(color: Colors.black54, fontSize: 12),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}