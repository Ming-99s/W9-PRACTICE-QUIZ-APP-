import 'package:uuid/uuid.dart';

class Question {
  final String text;
  final List<String> answers;
  final String id;
  final String goodChoices;

  Question({
    required this.text,
    required this.answers,
    required this.goodChoices,
    String? id,
  }) : id = id ?? Uuid().v4();

  bool isCorrect(String answers){
    if(answers == goodChoices){
      return true;
    }
    else{
      return false;
    }
  }

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      id: json['id'],
      text: json['text'],
      answers: List<String>.from(json['answers']),
      goodChoices: json['goodChoice'],
    );
  }
}
