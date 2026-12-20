import 'package:classwork3/models/simple_interest_model.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:classwork3/widgets/my_textfromfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatefulWidget {
  const SimpleInterestPage({super.key});

  @override
  State<SimpleInterestPage> createState() => _SimpleInterestPageState();
}

class _SimpleInterestPageState extends State<SimpleInterestPage> {
  // Controller
  final TextEditingController principalController = TextEditingController();
  final TextEditingController rateController = TextEditingController();
  final TextEditingController timeController = TextEditingController();

  double result = 0;

  final _gap = SizedBox(height: 8);

  // Key
  final _globalKey = GlobalKey<FormState>();

  // Simple interest calculation
  void calculate() {
    if (!_globalKey.currentState!.validate()) return;

    final principal = double.tryParse(principalController.text.trim());
    final rate = double.tryParse(rateController.text.trim());
    final time = double.tryParse(timeController.text.trim());

    if (principal == null || rate == null || time == null) return;

    // Separating the business logic
    final SimpleInterestModel simpleInterestModel = SimpleInterestModel(
      principal: principal,
      rate: rate,
      time: time,
    );

    final answer = simpleInterestModel.calculate();

    setState(() {
      result = answer;
    });
  }

  // Controller
  @override
  void dispose() {
    principalController.dispose();
    rateController.dispose();
    timeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // No Scaffold here because the dashboard already has AppBar
    return Container(
      color: Colors.green[100],
      child: Form(
        key: _globalKey,
        child: Padding(
          padding: EdgeInsets.all(8),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Designing the UI - component
                MyTextFormFieldWidget(
                  controller: principalController,
                  labelText: "Enter principal",
                  errorText: "Please enter principal",
                ),

                _gap,

                MyTextFormFieldWidget(
                  controller: rateController,
                  labelText: "Enter rate (%)",
                  errorText: "Please enter rate",
                ),

                _gap,

                MyTextFormFieldWidget(
                  controller: timeController,
                  labelText: "Enter time (years)",
                  errorText: "Please enter time",
                ),

                _gap,

                MyButtonWidget(
                  text: "Calculate Simple Interest",
                  onPressed: () => calculate(),
                ),

                _gap,

                Text(
                  "Simple Interest : $result",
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
