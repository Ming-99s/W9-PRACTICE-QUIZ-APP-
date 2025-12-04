import 'package:flutter/material.dart';
import '../../model/question.dart';
import 'app_button.dart';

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