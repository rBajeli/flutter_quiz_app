import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quizapp/data/questions.dart';
import 'package:quizapp/result_summary.dart';

class ResultScreen extends StatelessWidget {
 ResultScreen(this.chooseAnswer, this.restartQuiz, {super.key});
  
  void Function() restartQuiz;
  final List<String> chooseAnswer;

  List<Map<String,Object>> getSummaryresult() {
    final List<Map<String, Object>> summary = [];

    for (var i = 0; i < chooseAnswer.length; i++) {
      summary.add({
        'question_index':i,
        'question': questions[i].question,
        'correct_answer':questions[i].answers.first,
        'user_selected_answer':chooseAnswer[i]
      });

    }

    return summary;
  }
  @override
  Widget build(BuildContext context) {
    final summaryData = getSummaryresult();
    final totalQuestion = questions.length;
    final totalAnswerCorrect = summaryData.where((data) {
        return data['correct_answer'] == data['user_selected_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('You answer $totalAnswerCorrect out of $totalQuestion question correctly', style: GoogleFonts.lato(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),),
        const SizedBox(height: 30,),
        ResultSummary(summaryData),
        const SizedBox(height: 30,),
         TextButton(onPressed: restartQuiz, child: Text('Restart Quiz', style: GoogleFonts.roboto(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.white
         ),))
      ],
    )
      )
    );
  }
}