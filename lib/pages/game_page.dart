
import 'dart:math';
import 'package:material_ui/material_ui.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {

  // Random number generator
  final Random random = Random();

  // Game numbers
  int firstNumber = 0;
  int secondNumber = 0;

  // Score variables
  int correctAnswers = 0;
  int incorrectAnswers = 0;

  // Round variables
  int roundsPlayed = 0;
  final int totalRounds = 10;

  // Game status
  bool gameFinished = false;

  // Generate two different random numbers
  void generateNumbers() {

    firstNumber = random.nextInt(100) + 1;
    secondNumber = random.nextInt(100) + 1;

    // Make sure both numbers are different
    while (firstNumber == secondNumber) {
      secondNumber = random.nextInt(100) + 1;
    }
  }

  // Play one round
  void playRound() {

    if (gameFinished) {
      return;
    }

    setState(() {

      roundsPlayed++;

      // Left number smaller than right number = Correct
      if (firstNumber < secondNumber) {
        correctAnswers++;
      } else {
        incorrectAnswers++;
      }

      // Finish the game after 10 rounds
      if (roundsPlayed >= totalRounds) {

        gameFinished = true;

      } else {

        // Generate new numbers for the next round
        generateNumbers();

      }
    });
  }

  // Reset the game
  void resetGame() {

    setState(() {

      correctAnswers = 0;
      incorrectAnswers = 0;
      roundsPlayed = 0;
      gameFinished = false;

      generateNumbers();
    });
  }

  @override
  void initState() {
    super.initState();

    // Generate the first numbers
    generateNumbers();
  }

  // Build a number box
  Widget buildNumberBox(int number, String label) {

    return Expanded(
      child: GestureDetector(

        onTap: gameFinished ? null : playRound,

        child: Container(

          height: 140,
          margin: const EdgeInsets.all(8),

          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(
              color: Colors.deepPurple,
              width: 2,
            ),
            borderRadius: BorderRadius.circular(10),
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                number.toString(),
                style: const TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                'Tap to select',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: SafeArea(

        child: Padding(

          padding: const EdgeInsets.all(20),

          child: Column(

            mainAxisAlignment: MainAxisAlignment.center,

            children: [

              const Text(
                'Choose the Greater Number!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              const Text(
                'Tap either box to play a round.',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),

              // Round counter
              Text(
                gameFinished
                    ? 'Game Completed'
                    : 'Round ${roundsPlayed + 1} / $totalRounds',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              // Two number boxes
              Row(
                children: [

                  buildNumberBox(
                    firstNumber,
                    'LEFT BOX',
                  ),

                  buildNumberBox(
                    secondNumber,
                    'RIGHT BOX',
                  ),

                ],
              ),

              const SizedBox(height: 35),

              // Result section
              const Text(
                'RESULT',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              // Correct score
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  const Text(
                    'Correct: ',
                    style: TextStyle(fontSize: 18),
                  ),

                  Text(
                    correctAnswers.toString(),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Incorrect score
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [

                  const Text(
                    'Incorrect: ',
                    style: TextStyle(fontSize: 18),
                  ),

                  Text(
                    incorrectAnswers.toString(),
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Final result
              if (gameFinished)

                Text(
                  correctAnswers > incorrectAnswers
                      ? 'YOU WIN!'
                      : 'YOU LOSE!',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: correctAnswers > incorrectAnswers
                        ? Colors.green
                        : Colors.red,
                  ),
                ),

              const SizedBox(height: 20),

              // Reset button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(

                  onPressed: resetGame,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(15),
                  ),

                  child: const Text(
                    'Reset Game',
                    style: TextStyle(fontSize: 17),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}