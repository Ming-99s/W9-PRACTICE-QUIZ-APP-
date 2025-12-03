import 'package:flutter/material.dart';
import 'package:w8_dart/model/quiz.dart';
import 'package:w8_dart/ui/screens/history_screen.dart';
import 'screens/welcome_screen.dart';
import 'screens/question_screen.dart';
import 'screens/result_screen.dart';
import '../model/player.dart';
import '../data/Repository/playerRepository.dart';
enum PageScreen {welcomeScreen, resultScreen,questionScreen,historyScreen}

class QuizApp extends StatefulWidget {
  final Quiz quiz;
  final PlayerRepository playerRepo;

  const QuizApp( {super.key ,required this.quiz ,required this.playerRepo});


  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {

  PageScreen pageScreenRN = PageScreen.welcomeScreen;
  List<String> selectedAnswers = [];
  int score = 0;
  String namePlayer = '';

  
  void newPlayer(String name){
    setState(() {
      namePlayer = name;
      switchPage(PageScreen.questionScreen);
    });
  }
    
  void restartQuiz(){
    setState(() {
      score = 0;
      switchPage(PageScreen.welcomeScreen);
    });
  }

  void switchPage(PageScreen page){
    setState(() {
      pageScreenRN = page;
    });
  }

  void finishQuiz(List<String> answers) async{
    int newScore = 0;
    selectedAnswers = answers;
    for(int i=0;i<widget.quiz.question.length;i++){
      if(selectedAnswers[i] == widget.quiz.question[i].goodChoices){
        newScore ++;
      }
    }
    Player newPlayer = Player(name: namePlayer, score: newScore);
    await widget.playerRepo.addPlayerToHistory(newPlayer);
    setState(() {
      score = newScore;
      widget.quiz.player.add(newPlayer);
      switchPage(PageScreen.resultScreen);
      
    });  
    print('nice bro i got it : $selectedAnswers');

  }

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.blue,
        body: getScreen(pageScreenRN)
            
          
        
      ),
    );
  }

  Widget getScreen(PageScreen page){
    switch(page){
      case PageScreen.welcomeScreen:
        return WelcomeScreen(callback: newPlayer);
      case PageScreen.questionScreen:
        return QuestionScreen(questions: widget.quiz.question,callback:finishQuiz);
      case PageScreen.resultScreen:
        return ResultScreen(resultAnswer: selectedAnswers,quesions: widget.quiz.question,score: score,callback: ()=>switchPage(PageScreen.historyScreen),callback2: restartQuiz,);
      case PageScreen.historyScreen:
        return HistoryScreen(players: widget.quiz.player,callback: restartQuiz,);
    }
  }
}
