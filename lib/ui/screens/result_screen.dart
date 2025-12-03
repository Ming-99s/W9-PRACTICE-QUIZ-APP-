import 'package:flutter/material.dart';
import 'package:w8_dart/model/question.dart';
import 'package:w8_dart/ui/widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  final List<String> resultAnswer;
  final List<Question> quesions;
  final int score;
  final void Function() callback;
  final void Function() callback2;
  const ResultScreen({
    super.key,
    required this.resultAnswer,
    required this.quesions,
    required this.score,
    required this.callback,
    required this.callback2,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Text(
              'Your answerd $score on ${quesions.length}',
              style: TextStyle(
                color: Colors.white,
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: quesions.length,
                itemBuilder: (context, index) {
                  final Question q = quesions[index];
              
                  return ResultCard(
                    quesion: q,
                    myChoice: resultAnswer[index],
                    qNumber: index + 1,
                  );
                },
              ),
            ),
        
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                AppButton('Restart Quiz', onTap: callback2),
                AppButton('View History', onTap: callback),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ResultCard extends StatelessWidget {
  final Question quesion;
  final String myChoice;
  final int qNumber;

  Color getTextColor(String answer) {
    if (myChoice == quesion.goodChoices && answer == myChoice) {
      return Color.fromARGB(255, 0, 255, 4);
    } else if (myChoice == answer) {
      return Colors.red;
    } else {
      return Colors.black;
    }
  }

  Color getCircleColor() {
    if (myChoice == quesion.goodChoices) {
      return const Color.fromARGB(255, 0, 255, 8);
    } else {
      return Colors.red;
    }
  }

  const ResultCard({
    super.key,
    required this.myChoice,
    required this.quesion,
    required this.qNumber,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: getCircleColor(),
                child: Text(
                  qNumber.toString(),
                  style: TextStyle(color: Colors.white, fontSize: 25),
                ),
              ),
              Container(
                margin: EdgeInsets.fromLTRB(30, 0, 0, 0),
                child: Text(quesion.text, style: TextStyle(fontSize: 20)),
              ),
            ],
          ),

          ...quesion.answers.map((a) {
            return Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Opacity(
                  opacity: a == quesion.goodChoices ? 1.0 : 0.0,
                  child: Icon(Icons.check),
                ),

                Text(a, style: TextStyle(fontSize: 20, color: getTextColor(a))),
              ],
            );
          }),
        ],
      ),
    );
  }
}
