import 'package:flutter/material.dart';
import 'package:w8_dart/model/player.dart';
import 'package:w8_dart/ui/widgets/app_button.dart';

class HistoryScreen extends StatelessWidget {
  final List<Player> players;
  final void Function() callback;
  const HistoryScreen({super.key,required this.players, required this.callback});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text('History Player',style:TextStyle(fontSize: 30,color: Colors.white,fontWeight: FontWeight.bold)),
          ...players.asMap().entries.map((p){
            int index = p.key;
            Player player = p.value;
      
            return Column(
              children: [
                Container(
                  margin: EdgeInsets.symmetric(vertical: 10),
                  padding: EdgeInsets.symmetric(vertical: 10 , horizontal: 30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.white,
                  ),
                  child: Text('${index+1} . ${player.name} : ${player.score}',style: TextStyle(fontSize: 20),),
                )
              ],
            );
          }),
          AppButton('Restart Quiz', onTap: callback)
        ],
      ),
    );
  }
}