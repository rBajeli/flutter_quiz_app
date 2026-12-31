import 'package:material_ui/material_ui.dart';

class AnswerButton extends StatelessWidget {
  const AnswerButton({super.key, required this.answer,required this.onTap});

  final String answer;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return  ElevatedButton(
      onPressed: onTap, 
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 12),
        backgroundColor: Colors.purple,
        foregroundColor: Colors.white,
      ),
      child: Text(answer)
    );
  }
}