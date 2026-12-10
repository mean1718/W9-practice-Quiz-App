import 'question.dart';
// import answer 3.1
import 'answer.dart';

class Quiz {
  final String title;
  final List<Question> questions;
  // add list answer 3.1
  final List<Answer> answers = [];

  Quiz({required this.title, required this.questions});
}
