class Question {
  final String title;
  final List<String> possibleAnswers;
  final String goodAnswer;
  // add id 3.1
  final String id;

  const Question({
    required this.title,
    required this.possibleAnswers,
    required this.goodAnswer,
    required this.id,
  });
}
