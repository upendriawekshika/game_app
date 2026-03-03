import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RockPaperScissors(),
    );
  }
}

class RockPaperScissors extends StatefulWidget {
  const RockPaperScissors({super.key});

  @override
  State<RockPaperScissors> createState() => _RockPaperScissorsState();
}

class _RockPaperScissorsState extends State<RockPaperScissors> {

  final List<String> choices = ["Rock", "Paper", "Scissors"];

  String userChoice = "";
  String computerChoice = "";
  String result = "Game Reset. Make your move!";

  int userScore = 0;
  int computerScore = 0;

  void playGame(String choice) {

    int randomIndex = DateTime.now().millisecondsSinceEpoch % 3;

    setState(() {
      userChoice = choice;
      computerChoice = choices[randomIndex];

      if (userChoice == computerChoice) {
        result = "It's a Draw!";
      } 
      else if (
          (userChoice == "Rock" && computerChoice == "Scissors") ||
          (userChoice == "Paper" && computerChoice == "Rock") ||
          (userChoice == "Scissors" && computerChoice == "Paper")) {
        result = "You Win!";
        userScore++;
      } 
      else {
        result = "Computer Wins!";
        computerScore++;
      }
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
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          "Rock Paper Scissors",
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // Score Title
            const Text(
              "Score",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "You: $userScore\nComputer: $computerScore",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            Text(
              "Your Choice: $userChoice",
              style: const TextStyle(fontSize: 16),
            ),

            Text(
              "Computer Choice: $computerChoice",
              style: const TextStyle(fontSize: 16),
            ),

            const SizedBox(height: 30),

            Text(
              result,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            // Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildGameButton("Rock"),
                const SizedBox(width: 15),
                buildGameButton("Paper"),
                const SizedBox(width: 15),
                buildGameButton("Scissors"),
              ],
            ),

            const SizedBox(height: 40),

            // Reset Button
            ElevatedButton(
              onPressed: resetGame,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: const EdgeInsets.symmetric(
                    horizontal: 25, vertical: 12),
              ),
              child: const Text(
                "Reset Game",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildGameButton(String text) {
    return ElevatedButton(
      onPressed: () => playGame(text),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        padding: const EdgeInsets.symmetric(
            horizontal: 18, vertical: 10),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          color: Colors.white,
        ),
      ),
    );
  }
}