import 'question.dart';
// import answer
import 'answer.dart';

class Quiz {
  final String title;
  final List<Question> questions;
  // add list answer
  final List<Answer> answers = [];

  Quiz({required this.title, required this.questions});
}
