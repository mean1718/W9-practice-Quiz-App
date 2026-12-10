import '../model/question.dart';
import '../model/quiz.dart';
import '../model/answer.dart';

class QuizService {
  late Quiz quiz;

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: "q1",
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: "q2",
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  //
   void setPlayerAnswer(String questionId, String answer) {
    quiz.answers.removeWhere((a) => a.questionId == questionId);
    quiz.answers.add(Answer(questionId: questionId, answer: answer));
  }

  String? playerAnswerFor(String questionId) {
    for (final a in quiz.answers) {
      if (a.questionId == questionId) return a.answer;
    }
    return null;
  }
  int get score => quiz.questions.where((q)=> playerAnswerFor(q.id) == q.goodAnswer).length;

  void resetAnswers() => quiz.answers.clear();
}
