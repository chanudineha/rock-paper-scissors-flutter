import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(RockPaperScissorsApp());
}

class RockPaperScissorsApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: GameScreen(),
    );
  }
}

class GameScreen extends StatefulWidget {
  @override
  _GameScreenState createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  final List<String> choices = ["Rock", "Paper", "Scissors"];
  String userChoice = "";
  String computerChoice = "";
  String result = "Make your move!";

  int userScore = 0;
  int computerScore = 0;

  void playGame(String choice) {
    final random = Random();
    String compChoice = choices[random.nextInt(3)];

    String gameResult;

    if (choice == compChoice) {
      gameResult = "It's a Draw!";
    } else if (
        (choice == "Rock" && compChoice == "Scissors") ||
        (choice == "Paper" && compChoice == "Rock") ||
        (choice == "Scissors" && compChoice == "Paper")) {
      gameResult = "You Win!";
      userScore++;
    } else {
      gameResult = "Computer Wins!";
      computerScore++;
    }

    setState(() {
      userChoice = choice;
      computerChoice = compChoice;
      result = gameResult;
    });
  }

  void resetGame() {
    setState(() {
      userScore = 0;
      computerScore = 0;
      userChoice = "";
      computerChoice = "";
      result = "Game Reset. Make your move!";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Rock Paper Scissors",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Color(0xFF2196F3), 
        elevation: 4,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            Text(
              "Score",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text("You: $userScore"),
            Text("Computer: $computerScore"),

            SizedBox(height: 20),

            Text("Your Choice: $userChoice"),
            Text("Computer Choice: $computerChoice"),

            SizedBox(height: 20),

            Text(
              result,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 30),

          
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: choices.map((choice) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: ElevatedButton(
                    onPressed: () => playGame(choice),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFF2196F3), 
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                          horizontal: 18, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(choice),
                  ),
                );
              }).toList(),
            ),

            SizedBox(height: 30),

        
            ElevatedButton(
              onPressed: resetGame,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding:
                    EdgeInsets.symmetric(horizontal: 25, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text("Reset Game"),
            ),
          ],
        ),
      ),
    );
  }
}