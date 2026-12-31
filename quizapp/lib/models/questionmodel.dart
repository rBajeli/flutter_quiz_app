class QuestionModel {
  const QuestionModel(this.question, this.answers, this.answer);
  final String question;
  final List<String> answers;
  final String answer;

  List<String> getShuffelData() {
    final shuffelList = List.of(answers);
    shuffelList.shuffle();
    return shuffelList;
  }
}