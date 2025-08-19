class QuizQuestion {
  final String text;
  final List<String> answers;

  const QuizQuestion(this.text, this.answers);

  List<String> getShuffledAnswer() {
    final copiedList = List.of(answers);
    copiedList.shuffle();
    return copiedList;
  }
}
