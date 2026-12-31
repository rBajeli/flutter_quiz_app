import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class ResultSummary extends StatelessWidget {
  const ResultSummary(this.summaryData, {super.key});

  final List<Map<String,Object>> summaryData;

  @override
  Widget build(BuildContext context) {

    

    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        child: Column(
          children: summaryData.map((data){
            return Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: (data['user_selected_answer'] == data['correct_answer']) ? Colors.green : Colors.yellow,
                    shape: BoxShape.circle
                  ),
                  child: Text(((data['question_index'] as int ) + 1).toString(), style: GoogleFonts.roboto(
                    fontSize: 14,
                    color: Colors.purple,
                    fontWeight: FontWeight.w500,
                    
                  ),),
                ),
                Expanded(
                  child: Container(
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                         Text(data['question'] as String, style: GoogleFonts.roboto(
                          fontSize: 12,
                          color: Colors.white,
                          fontWeight: FontWeight.normal,
                         )),
                         SizedBox(height: 5),
                         Text(data['user_selected_answer'] as String, style: GoogleFonts.roboto(
                          fontSize: 12,
                          color: Colors.yellow,
                          fontWeight: FontWeight.normal,
                         ), textAlign: TextAlign.left,),
                         Text(data['correct_answer'] as String, style: GoogleFonts.roboto(
                          fontSize: 12,
                          color: Colors.green,
                          fontWeight: FontWeight.normal,
                         ), textAlign: TextAlign.left,),
                      ],
                    ),
                  ),
                )
              ],
            );
          }).toList() ,
        ),
      ),
    );
  }
}