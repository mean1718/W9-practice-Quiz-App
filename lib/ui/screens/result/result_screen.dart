import 'package:flutter/material.dart';
import '../../widgets/app_button.dart';
import '../../../model/quiz.dart';
import '../../widgets/question_result.dart';

 
class ResultScreen extends StatelessWidget {
  const ResultScreen(
      {super.key,
      required this.onReStartPressed,
      required this.quiz,
      required this.score, //
      required this.playerAnswerFor,
      });
 
  final VoidCallback onReStartPressed;
  final Quiz quiz;
  final int score; // new 3.4 (result screen)
  final String? Function(String questionId) playerAnswerFor;
  

  //int get score => 10;      // To be replaced with actual score logic
 
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("You got $score on ${quiz.questions.length} questions",
          style : const TextStyle(fontSize: 25, color: Colors.white)),
        
          const SizedBox(height: 30),
          Expanded(
            child: ListView(
              children: quiz.questions
                  .map((q) => QuestionResult(
                        question: q,
                        playerAnswer: playerAnswerFor(q.id),
                      ))
                  .toList(),
            ),
          ),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          ),
          const SizedBox(height: 20,)
        ],
      ),
    );
  }
} 