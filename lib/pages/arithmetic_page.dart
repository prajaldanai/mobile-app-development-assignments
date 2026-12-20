import 'package:classwork3/models/arithmetic_model.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:classwork3/widgets/my_textfromfield_widget.dart';
import 'package:material_ui/material_ui.dart';

// Josko state change huncha
class ArithmeticPage extends StatefulWidget {
  const ArithmeticPage({super.key});

  @override
  State<ArithmeticPage> createState() => _ArithmeticPageState();
}

class _ArithmeticPageState extends State<ArithmeticPage> {
  // Variables declare
  // Controller
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();

  String result = "";

  final _gap = SizedBox(height: 8);

  // Key
  final _globalKey = GlobalKey<FormState>();

  // Operation calculation
  void calculate(String operator) {
    // Button click garda k hune
    if (!_globalKey.currentState!.validate()) return;

    final first = double.tryParse(firstController.text.trim());
    final second = double.tryParse(secondController.text.trim());

    if (first == null || second == null) return;

    // Separating the business logic
    final ArithmeticModel arithmeticModel = ArithmeticModel(
      first: first,
      second: second,
    );
    final answer = arithmeticModel.calculate(operator);

    setState(() {
      if (answer == null) {
        result = operator == "/" ? "Cannot divide by zero" : "Unknown operator";
      } else {
        result = "Result : $answer";
      }
    });
  }

  // Controller
  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // No Scaffold here because the dashboard already has AppBar
    return Container(
      color: Colors.amber[100],
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              children: [
                // Designing the UI
                MyTextFormFieldWidget(
                  controller: firstController,
                  labelText: "Enter first no",
                  errorText: "Please enter first no",
                ),

                _gap,

                MyTextFormFieldWidget(
                  controller: secondController,
                  labelText: "Enter Second no",
                  errorText: "Please enter second no",
                ),

                _gap,

                MyButtonWidget(
                  text: "Add",
                  onPressed: () => calculate('+'),
                ),

                _gap,

                MyButtonWidget(
                  text: "Subtract",
                  onPressed: () => calculate('-'),
                ),

                _gap,

                MyButtonWidget(
                  text: "Multiply",
                  onPressed: () => calculate('*'),
                ),

                _gap,

                MyButtonWidget(
                  text: "Divide",
                  onPressed: () => calculate('/'),
                ),

                _gap,

                Text(
                  result,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
