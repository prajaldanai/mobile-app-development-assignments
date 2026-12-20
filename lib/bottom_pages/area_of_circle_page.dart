import 'package:classwork3/models/area_of_circle_model.dart';
import 'package:classwork3/widgets/my_button_widget.dart';
import 'package:classwork3/widgets/my_textfromfield_widget.dart';
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatefulWidget {
  const AreaOfCirclePage({super.key});

  @override
  State<AreaOfCirclePage> createState() => _AreaOfCirclePageState();
}

class _AreaOfCirclePageState extends State<AreaOfCirclePage> {
  // Controller
  final TextEditingController radiusController = TextEditingController();

  double result = 0;

  final _gap = SizedBox(height: 8);

  // Key
  final _globalKey = GlobalKey<FormState>();

  // Area of circle calculation
  void calculate() {
    if (!_globalKey.currentState!.validate()) return;

    final radius = double.tryParse(radiusController.text.trim());

    if (radius == null || !radius.isFinite || radius < 0) return;

    // Separating the business logic
    final AreaOfCircleModel areaOfCircleModel = AreaOfCircleModel(
      radius: radius,
    );

    final answer = areaOfCircleModel.calculate();

    setState(() {
      result = answer;
    });
  }

  // Controller
  @override
  void dispose() {
    radiusController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // No Scaffold here because the dashboard already has AppBar
    return Container(
      color: Colors.lightBlue[100],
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
                  controller: radiusController,
                  labelText: "Enter radius",
                  errorText: "Please enter radius",
                ),

                _gap,

                MyButtonWidget(
                  text: "Calculate Area",
                  onPressed: () => calculate(),
                ),

                _gap,

                Text(
                  "Area of Circle : $result",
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
