import 'package:classwork_three/models/airthmetic_model.dart';
import 'package:classwork_three/widgets/my_button_widget.dart';
import 'package:classwork_three/widgets/my_textformfield.dart';
import 'package:material_ui/material_ui.dart';

class AirthmeticPage extends StatefulWidget {
  const AirthmeticPage({super.key});

  @override
  State<AirthmeticPage> createState() => _AirthmeticPageState();
}

class _AirthmeticPageState extends State<AirthmeticPage> {
  //variable declare
  //controller
  final TextEditingController firstController = TextEditingController();
  final TextEditingController secondController = TextEditingController();
  String? result;

  final _gap = SizedBox(height: 8);

  // Validation

  //Operation or Calculation
  void calculate(String operator) {
    if (!_globalKey.currentState!.validate()) return;

    final first = double.tryParse(firstController.text.trim());
    final second = double.tryParse(secondController.text.trim());

    if (first == null || second == null) {
      setState(() {
        result = "Please enter valid numbers";
      });
      return;
    }

    final AirthmeticModel airthmeticModel = AirthmeticModel(
      first: first,
      second: second,
    );

    final answer = airthmeticModel.calculate(operator);

    setState(() {
      if (answer == null) {
        result = operator == '/' ? "Cannot divide by 0" : "Unknown operator";
      } else {
        result = "$answer";
      }
    });
  }

  //global key
  final _globalKey = GlobalKey<FormState>();

  //Controller
  @override
  void dispose() {
    firstController.dispose();
    secondController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Form(
        key: _globalKey,
        child: SingleChildScrollView(
          child: Column(
            children: [
              MyWidget(
                controller: firstController,
                labelText: "Enter First number",
                errorText: "First field cannot be empty",
              ),
              _gap,
              MyWidget(
                controller: secondController,
                labelText: "Enter Second number",
                errorText: "Second field cannot be empty",
              ),
              _gap,
              MyButtonWidget(text: "Add", onPressed: () => calculate('+')),
              _gap,
              MyButtonWidget(text: "Subtract", onPressed: () => calculate('-')),

              _gap,
              MyButtonWidget(text: "Multiply", onPressed: () => calculate('*')),
              _gap,
              MyButtonWidget(text: "Divide", onPressed: () => calculate('/')),
              _gap,
              Text(
                "Result: $result",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
