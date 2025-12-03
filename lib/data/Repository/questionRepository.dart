import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:w8_dart/model/question.dart';

// i ask chatGPT here

class QuestionRepository {
  final String filePath;

  QuestionRepository({required this.filePath});

  Future<List<Question>> readQuestions() async {
    try {
      final String content = await rootBundle.loadString(filePath);
      final Map<String, dynamic> data = jsonDecode(content);

      final List<dynamic> rawList = data['questions'];

      return rawList.map((item) => Question.fromJson(item)).toList();
    } catch (e) {
      throw Exception("Error loading questions: $e");
    }
  }

  void writeQuestions(List<Question> questions) {
    throw UnsupportedError(
      "Writing to files is not supported on Flutter Web.",
    );
  }
}
