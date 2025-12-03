import 'package:flutter/material.dart';
import 'package:w8_dart/data/Repository/questionRepository.dart';
import 'package:w8_dart/model/quiz.dart';
import 'ui/quiz_app.dart';
import 'model/question.dart';
import 'data/Repository/playerRepository.dart';
import 'model/player.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized(); 
  // 1 - Load the quiz data
  QuestionRepository questionRepo = QuestionRepository(filePath: 'assets/data/question.json');
  PlayerRepository playerRepo = PlayerRepository();

  final List<Question> quesitonData = await questionRepo.readQuestions();
  final List<Player> playerData = await playerRepo.loadPlayerHistory();
  Quiz quiz = Quiz(question: quesitonData,player: playerData);

  // 2 - Display the quiz
  runApp(QuizApp(quiz: quiz,playerRepo: playerRepo,));
}

