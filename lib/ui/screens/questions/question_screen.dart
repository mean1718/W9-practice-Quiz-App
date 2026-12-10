import 'package:flutter/material.dart';
import '../../../model/question.dart';
 
class QuestionScreen extends StatelessWidget {
  const QuestionScreen({super.key, required this.onAnswerSelected ,required this.question});


  final Question question; //2.1

  final ValueChanged<String> onAnswerSelected;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Question title
          Align(
            child: Text(
             // "Fake Question",
              question.title,  // real title
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 25, color: Colors.white),
            ),
          ),
          const SizedBox(height: 30),

          // THIS NEEDS TO BE CHANGED WITH THE REAL ANSWERS
          // QuestionButton("Fake Answer 1", onTap: () => onAnswerSelected("Fake Answer 1")),
          // QuestionButton("Fake Answer 2", onTap: () => onAnswerSelected("Fake Answer 2")),
          // QuestionButton("Fake Answer 3", onTap: () => onAnswerSelected("Fake Answer 3")  ),

          // one button per possible answer 2.1
         for (String answer in question.possibleAnswers)
          QuestionButton(
          answer,
           onTap: () => onAnswerSelected(answer),
         ),
        ],
      ),
    );
  }
}

class QuestionButton extends StatelessWidget {
  const QuestionButton(this.title, {super.key, required this.onTap});

  final String title;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 40),
          backgroundColor: Colors.blue[300],
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(40),
          ),
        ),
        child: Text(title, textAlign: TextAlign.center),
      ),
    );
  }
}
