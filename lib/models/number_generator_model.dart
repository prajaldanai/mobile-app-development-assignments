import 'dart:math';

class NumberGeneratorModel {
  int number1 = 0;
  int number2 = 0;
  int correct = 0;
  int incorrect = 0;
  int attempts = 0;

  String message = '';
  String result = '';

  final Random random = Random();

  // Generate random numbers from 1 to 100
  void generateNumbers() {
    number1 = random.nextInt(100) + 1;
    number2 = random.nextInt(100) + 1;

    // Make sure both numbers are different
    while (number1 == number2) {
      number2 = random.nextInt(100) + 1;
    }
  }

  // Check which button is selected
  void checkNumber(bool isFirst) {
    generateNumbers();

    int selected;
    int other;

    if (isFirst) {
      selected = number1;
      other = number2;
    } else {
      selected = number2;
      other = number1;
    }

    // Compare both numbers
    if (selected > other) {
      correct++;
      message = 'Correct!';
    } else {
      incorrect++;
      message = 'Incorrect!';
    }

    attempts++;

    // Check the final result after 10 attempts
    if (attempts == 10) {
      if (correct > 5) {
        result = 'You Win!';
      } else {
        result = 'You Lose!';
      }
    }
  }

  // Reset all values
  void resetGame() {
    number1 = 0;
    number2 = 0;
    correct = 0;
    incorrect = 0;
    attempts = 0;
    message = '';
    result = '';
  }
}
