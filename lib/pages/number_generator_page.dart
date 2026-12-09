import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:number_generator/models/number_generator_model.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() =>
      _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
  final NumberGeneratorModel model = NumberGeneratorModel();

  void checkNumber(bool isFirst) {
    setState(() => model.checkNumber(isFirst));
  }

  void resetGame() {
    setState(model.resetGame);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('Guess the bigger number'),

            const SizedBox(height: 10),

            Text('Attempts: ${model.attempts} / 10'),

            const SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: model.attempts == 10
                      ? null
                      : () => checkNumber(true),
                  child: Text(
                    model.attempts == 0 ? '?' : '${model.number1}',
                  ),
                ),

                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: model.attempts == 10
                      ? null
                      : () => checkNumber(false),
                  child: Text(
                    model.attempts == 0 ? '?' : '${model.number2}',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            Text(model.message),

            const SizedBox(height: 30),

            const Text(
              'Result',
              style: TextStyle(fontSize: 20),
            ),

            const SizedBox(height: 10),

            Text('Correct: ${model.correct}'),

            const SizedBox(height: 10),

            Text('Incorrect: ${model.incorrect}'),

            const SizedBox(height: 20),

            Text(
              model.result,
              style: const TextStyle(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
              onPressed: resetGame,
              child: const Text('Reset'),
            ),
          ],
        ),
      ),
    );
  }
}