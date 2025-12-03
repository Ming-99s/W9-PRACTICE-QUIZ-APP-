import 'package:flutter/material.dart';
import 'package:w8_dart/ui/widgets/app_button.dart';

class WelcomeScreen extends StatefulWidget {
  final void Function(String name) callback;
  const WelcomeScreen({super.key, required this.callback});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  String name = '';
  @override
  Widget build(BuildContext context) {
  final screenWidth = MediaQuery.of(context).size.width;
    return 
    Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
              SizedBox(
                width: screenWidth * 0.5,
                child: Image.asset(
                  'assets/quiz-logo.png',
                
                          ),
              ),
          
          Container(
            width: 250,
            margin: EdgeInsets.symmetric(vertical: 10),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  name = value; // update state as user types
                });
              },
              decoration: InputDecoration(label : Text('Name'), fillColor: Colors.white ,filled: true),
              maxLength: 50,
            ),
          ),
          Visibility(
            visible: name.isNotEmpty ,
            child: AppButton('Start Game', onTap:()=> widget.callback(name), icon: Icons.play_arrow),
)
        ],
      ),
    );
  }
}
