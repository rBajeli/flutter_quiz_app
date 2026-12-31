import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen(this.startQuiz, {super.key}); 

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    
    return Center(
        child: Column(
           mainAxisSize: MainAxisSize.min,
           children: [
            //  Opacity(opacity: 0.5, 
            //  child: 
            //    Image.asset('assets/images/quiz-logo.png', width: 200,)
            //  ),
             Image.asset('assets/images/quiz-logo.png', width: 200, color: const Color.fromARGB(105, 255, 255, 255),),
             SizedBox(height: 32),
             Text('Learn Flutter the fun way!', style: GoogleFonts.roboto(
              fontSize: 18,
              color: Colors.white,
              fontWeight: FontWeight.bold,
             )),
             SizedBox(height: 32),
             OutlinedButton.icon(
              onPressed: startQuiz, 
              style: OutlinedButton.styleFrom(foregroundColor: Colors.white ),
              icon: Icon(Icons.arrow_right_alt),
              label:  Text('Start Quiz', style: TextStyle(fontSize: 12,color: Colors.white)),),
           ],
        ),
      );
    
  }
}