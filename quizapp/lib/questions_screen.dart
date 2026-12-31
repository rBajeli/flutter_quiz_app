import 'package:material_ui/material_ui.dart';
import 'package:quizapp/answer_button.dart';
import 'package:quizapp/data/questions.dart';
import 'package:google_fonts/google_fonts.dart';

class QuestionScreen extends StatefulWidget {
  const QuestionScreen(this.setAnswer, {super.key});

  final void Function(String answer) setAnswer;

  @override
  State<QuestionScreen> createState() {
    return _QuestionScreenState();
  }

}

class _QuestionScreenState extends State<QuestionScreen> {

  var questionNumber = 0;
  void updateQuestion(String answer) {
    widget.setAnswer(answer);
    if (questionNumber == questions.length - 1) {
      return;
    }
    setState(() {
         questionNumber += 1;
       
    });
  }
  
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    final questionSet = questions[questionNumber];
    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(questionSet.question, textAlign: TextAlign.center,  style: GoogleFonts.lato(
              fontSize: 18,
              color: const Color.fromARGB(255, 142, 165, 236),
              fontWeight: FontWeight.bold,
            ),),
            SizedBox(height: 18,),
            ...questionSet.getShuffelData().map((item) {
              return  AnswerButton(answer: item, onTap: (){
              updateQuestion(item);
            });
            })
           
          //  AnswerButton(answer: questionSet.answers[1], onTap: (){
          //     answerSelected.insert(questionNumber,questionSet.answers[1]);
          //     updateQuestion();
          //   }),
          //   AnswerButton(answer: questionSet.answers[2], onTap: (){
          //    answerSelected.insert(questionNumber,questionSet.answers[2]);
          //     updateQuestion();
          //   }),
          //   AnswerButton(answer: questionSet.answers[3], onTap: (){
          //     answerSelected.insert(questionNumber,questionSet.answers[3]);
          //     updateQuestion();
          //   }),
          ],
        ),
      ),
    );
  }
}