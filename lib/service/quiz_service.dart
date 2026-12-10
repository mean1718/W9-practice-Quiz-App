import '../model/question.dart';
import '../model/quiz.dart';
import '../model/answer.dart';// new 3.2

class QuizService {
  late Quiz quiz;

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: "q1",  //3.2
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: "q2", //3.2
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  //  save the player's answer 3.2
   void setPlayerAnswer(String questionId, String answer) {
    quiz.answers.removeWhere((a) => a.questionId == questionId);
    quiz.answers.add(Answer(questionId: questionId, answer: answer));
  }
  // got the answerr from player 3.2
  String? playerAnswerFor(String questionId) {
    for (final a in quiz.answers) {
      if (a.questionId == questionId) return a.answer;
    }
    return null;
  }
  // score = number of questions answered correctly 3.2

  int get score => quiz.questions.where((q)=> playerAnswerFor(q.id) == q.goodAnswer).length;

  // reset when the player restarts 3.2
  void resetAnswers() => quiz.answers.clear();
}
