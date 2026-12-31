
import 'package:material_ui/material_ui.dart';
import 'package:quizapp/data/questions.dart';
import 'package:quizapp/home.dart';
import 'package:quizapp/questions_screen.dart';
import 'package:quizapp/result.dart';

class Quiz extends StatefulWidget {
  const Quiz({super.key});

  @override
  State<Quiz> createState() {
    return _QuizState();
  }

}

class _QuizState extends State<Quiz> {
  List<String> answers = [];
  var currentScreenIdentifier = 'homeID';
  // @override
  // void initState() {
  //   // TODO: implement initState
  //   currentScreen = HomeScreen(updateScreen);
  //   super.initState();
  // }
  void updateScreen() {
    setState(() {
      answers = [];
      currentScreenIdentifier = 'questionID';
    });
  }

  void setAnswer(String answer) {
    answers.add(answer);
    if (answers.length == questions.length) {
      setState(() {
         currentScreenIdentifier = 'resultID';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Widget? currentScreen = HomeScreen(updateScreen);

    if (currentScreenIdentifier == 'questionID') {
        currentScreen = QuestionScreen(setAnswer);
    }else if (currentScreenIdentifier == 'resultID') {
        currentScreen = ResultScreen(answers,updateScreen);
    }else {
        currentScreen = HomeScreen(updateScreen);

    }
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Colors.purple,
        body: Container(
          decoration:const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.deepPurple, Color.fromARGB(255, 55, 28, 100)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight
            ),      
          ),
          child: currentScreen,
        ),
      ),
    );
  }
}