//import 'dart:developer';

import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'questions/question_screen.dart';
import 'welcome/welcome_screen.dart';
import 'result/result_screen.dart';
enum _Screen { welcome ,question ,result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {

  _Screen _currentScreen =_Screen.welcome;

  int _currentQuestionIndex = 0;

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      widget.quizService.resetAnswers();
      _currentQuestionIndex = 0;
      _currentScreen = _Screen.question;
    });
  }

    void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    final questions = widget.quizService.quiz.questions;
    setState(() {
      widget.quizService.setPlayerAnswer(questions[_currentQuestionIndex].id, answer);
      if(_currentQuestionIndex < questions.length -1){
      _currentQuestionIndex++;
      } else {
        _currentScreen = _Screen.result;
      }
    });
  }

    void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      widget.quizService.resetAnswers();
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
        title :quiz.title,
        onStartPresssed: onStartPressed,
      );
      case _Screen.question:
          return QuestionScreen(
            question: quiz.questions[_currentQuestionIndex],
            onAnswerSelected: onAnswerSelected,);
      case _Screen.result:
        return ResultScreen(
          quiz: quiz,
          score: service.score,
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
          body: Center(child: _buildScreen(),),
        ),
      );
  }
}
