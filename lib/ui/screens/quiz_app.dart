//import 'dart:developer';

import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'questions/question_screen.dart';
import 'welcome/welcome_screen.dart';
import 'result/result_screen.dart';
enum _Screen { welcome ,question ,result } // create enum 1.1

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {

  _Screen _currentScreen =_Screen.welcome;  // which screen to show 1.1

  int _currentQuestionIndex = 0; // which question to show 1.1

  void onStartPressed() {
    // todo: Navigate to the question screen  1.1
    setState(() {
      widget.quizService.resetAnswers(); // 3.3
      _currentQuestionIndex = 0;
      _currentScreen = _Screen.question;
    });
  }

    void onAnswerSelected(String answer) {
    // todo: Navigate to the next question  1.1
    final questions = widget.quizService.quiz.questions;
    setState(() {

      // record the answer through the service 3.3
      widget.quizService.setPlayerAnswer(questions[_currentQuestionIndex].id, answer);
      if(_currentQuestionIndex < questions.length -1){
      _currentQuestionIndex++;
      } else {
        _currentScreen = _Screen.result;
      }
    });
  }

    void onReStartPressed() {
    // todo: Navigate to the welcome screen  1.1
    setState(() {
      widget.quizService.resetAnswers(); // 3.3
      _currentQuestionIndex = 0;
      _currentScreen = _Screen.welcome;

     
    });
  }
  Widget _buildScreen(){

    final service = widget.quizService;
    final quiz = service.quiz;

    switch (_currentScreen){
      case _Screen.welcome:
      return WelcomeScreen(
        title :quiz.title, // 1.1
        onStartPresssed: onStartPressed,
      );
      case _Screen.question:
          return QuestionScreen(
            question: quiz.questions[_currentQuestionIndex], // pass the curr question 2.2
            onAnswerSelected: onAnswerSelected,);
      case _Screen.result:
        return ResultScreen(
          quiz: quiz,
          score: service.score, // 3.4 (pass the data)
          playerAnswerFor: service.playerAnswerFor,
          onReStartPressed: onReStartPressed,
        );

    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        // body: Center(
          // Temporary welcome screen !! To be updated
          // child: WelcomeScreen(
          //   title: widget.quizService.quiz.title,
          //   onStartPresssed: onStartPressed,

          // ),
          body: Center(child: _buildScreen(),), // 1.1
        ),
      );
  }
}
