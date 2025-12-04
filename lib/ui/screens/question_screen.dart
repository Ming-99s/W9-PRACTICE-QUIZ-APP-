import 'package:flutter/material.dart';
import 'package:w8_dart/model/question.dart';
import '../widgets/questionCard.dart';
import 'package:w8_dart/ui/widgets/app_button.dart';

class QuestionScreen extends StatefulWidget {
  final List<Question> questions;
  final void Function(List<String> selectAnswer) callback;
  const QuestionScreen({
    super.key,
    required this.questions,
    required this.callback,
  });

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}

class _QuestionScreenState extends State<QuestionScreen> {
  int currentIndexQuestion = 0;
  List<String> selectAnswers = [];

  void nextQuestion(String selectAnswer) {
    setState(() {
      selectAnswers.add(selectAnswer);
      if (currentIndexQuestion < widget.questions.length - 1) {
        currentIndexQuestion++;
      } else {
        widget.callback(selectAnswers);
      }
      print(selectAnswers);
    });
  }

  @override
  Widget build(BuildContext context) {
    return QuestionCard(
      question: widget.questions[currentIndexQuestion],
      callback: nextQuestion,
    );
  }
}


