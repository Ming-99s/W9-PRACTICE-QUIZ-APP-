import 'package:flutter/material.dart';
import 'package:w8_dart/model/question.dart';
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

class QuestionCard extends StatelessWidget {
  final Question question;
  final void Function(String selectAnswer) callback;

  const QuestionCard({
    super.key,
    required this.question,
    required this.callback,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.all(12),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(question.text, style: const TextStyle(fontSize: 18)),
              ...question.answers.map((a) {
                return AppButton(a, onTap: () => callback(a));
              }),
            ],
          ),
        ),
      ),
    );
  }
}
